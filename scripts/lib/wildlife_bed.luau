-- Local vehicle coordinates in metres. Probe once while loading the pose.
return function(A,get,call,dimensions,worldPoint,localPoint,vehicleBone,boneIndex,boneWorld,slow,transportLog,pose)
 local Bed={}
 function Bed.prepare(car,model,petModel,calibration)
  local left,rear,bottom,right,front,top=dimensions(model)
  local xl,yl,zl,xh,yh,zh=dimensions(petModel)
  if not left or not xl then return end
  local _,_,seat=vehicleBone(car,"seat_pside_r")
  local _,_,axle=vehicleBone(car,"wheel_lr")
  local back=rear+.28
  local forward=seat and seat-.39 or axle and axle+.87 or rear+(front-rear)*.39
  forward=math.clamp(forward,back+1.12,back+2.55)
  local width=math.min(-left,right)-.23
  if width<.42 then return end
  local y=(back+forward)/2
  local z=bottom+(top-bottom)*.47
  if calibration then y,z=calibration.y,calibration.z end
  return {x=0,y=y,z=z,low=bottom,high=top,left=-width,right=width,back=back,front=forward,
   offset=math.clamp(-zl,0,1.3),span=yh-yl,breadth=xh-xl,manual=calibration~=nil}
 end

 local function sample(a,r,b)
  local car=r.parent
  if b.manual or not slow(car,.45) then return true end
  if not b.rays then
   b.rays={}
   b.untilTime=A.elapsed+.45
   b.hits={}
   for row=1,5 do
    local y=b.back+(row-.5)*(b.front-b.back)/5
    for col=-1,1 do
     local x=col*b.right*.76
     local sx,sy,sz=worldPoint(car,x,y,b.high+.25)
     local ex,ey,ez=worldPoint(car,x,y,b.low+.16)
     if sx and ex then
      local id=get("SHAPETEST::START_SHAPE_TEST_LOS_PROBE","v3,v3,i32,h,i32->i32",sx,sy,sz,ex,ey,ez,-1,a.h,4)
      if type(id)=="number" and id>0 then b.rays[id]={row=row,x=x,y=y,col=col} end
     end
    end
   end
   return false
  end
  for id,q in pairs(b.rays) do
   local hit,pos,norm,entity=buffer.create(16),buffer.create(32),buffer.create(32),buffer.create(16)
   local status=get("SHAPETEST::GET_SHAPE_TEST_RESULT","i32,buf,buf,buf,buf,b->i32",id,hit,pos,norm,entity,false)
   if status~=1 or A.elapsed>b.untilTime then
    b.rays[id]=nil
    if status==2 and buffer.readi32(hit,0)~=0 and buffer.readstring(entity,0,16)==car and buffer.readf32(norm,8)>.68 then
     local x,y,z=localPoint(car,buffer.readf32(pos,0),buffer.readf32(pos,4),buffer.readf32(pos,8))
     if x and math.abs(x-q.x)<.09 and math.abs(y-q.y)<.1 and z>b.low+.32 and z<b.high-.28 then
      q.z=z
      table.insert(b.hits,q)
     end
    end
   end
  end
  if next(b.rays) then return false end
  local votes,floor=0,nil
  for _,q in ipairs(b.hits) do
   if q.col==0 then
    local count=0
    for _,other in ipairs(b.hits) do
     if math.abs(other.z-q.z)<.075 then count+=1 end
    end
    if count>votes then votes,floor=count,q.z end
   end
  end
  if votes>=3 then
   b.z=floor
   local first,last=6,0
   for _,q in ipairs(b.hits) do
    if q.col==0 and math.abs(q.z-floor)<.075 then
     first=math.min(first,q.row)
     last=math.max(last,q.row)
    end
   end
   if last-first>=2 then
    local step=(b.front-b.back)/5
    b.front=b.back+step*last
    b.back+=step*(first-1)
    b.y=(b.front+b.back)/2
   end
   b.measured=true
  end
  return true
 end

 -- A snake's head and neck can be over a metre from the root. Measure
 -- the animated chain, including the tail, instead of fitting three joints.
 -- Measure a contiguous run of vertebrae before attempting additive FK.
 local function chain(pts)
  local longest,run={},{}
  for _,v in ipairs(pts) do
   local p=run[#run]
   if p then
    local dx,dy,dz=v[1]-p[1],v[2]-p[2],v[3]-p[3]
    local len=math.sqrt(dx*dx+dy*dy)
    local ux,uy=dx/math.max(len,.001),dy/math.max(len,.001)
    if len<.012 or len>.34 or math.abs(dz)>len or v.i~=p.i+1 or p.ux and p.ux*ux+p.uy*uy<.55 then
     run={}
    else
     v.ux,v.uy,v.len=ux,uy,len
    end
   end
   table.insert(run,v)
   if #run>#longest then longest=run end
  end
  return longest
 end
 local function row(i,axis,theta)
  local q={x=0,y=0,z=0,w=math.cos(theta/2)}
  q[axis]=math.sin(theta/2)
  return {bone=i,rot=q}
 end
 function Bed.clearSnake(r)
  if not r.snakeRows then return end
  for _,v in ipairs(r.snakeRows) do pcall(pose.clear,r.stock.h,v.bone) end
  r.snakeRows=nil
 end
 local function apply(r,rows)
  local ok,sent=pcall(pose.set_many,r.stock.h,rows,{additive=true,weight=1,ttl_ms=650})
  if not ok or sent~=true then return false end
  r.snakeRows=rows
  r.nextPose=A.elapsed+.18
  return true
 end
 -- Burmese python has two branches sharing a root. Curl in opposite
 -- directions, tightening both arcs towards their tips.
 local function spiral(b,tailSign)
  local rows={}
  for k,run in ipairs(b.branches) do
   local span,dist,carry=0,0,0
   for i=2,#run do span+=run[i].len end
   local outer=math.clamp(math.min(b.right-b.left,b.front-b.back)*.33,.32,.43)
   for i=2,#run-1 do
    local u,v=run[i],run[i+1]
    dist+=u.len
    local radius=outer*(1-.46*dist/span)
    local turn=math.atan2(u.ux*v.uy-u.uy*v.ux,u.ux*v.ux+u.uy*v.uy)
    carry+=(k==1 and 1 or -1)*(u.len+v.len)*.5/radius-turn
    if i%2==0 or i==#run-1 then
     local angle=math.clamp(carry,-1.15,1.15)
     carry-=angle
     table.insert(rows,row(u.i,b.chosen,angle*.12/b.response*(k==2 and tailSign or 1)))
    end
   end
  end
  return rows
 end
 local function curl(r,b,pts,score,low,high)
  if b.finished then return false end
  if not b.run then
   if b.pythonRig then
    local head,tail={},{}
    for _,v in ipairs(pts) do
     if v.i>=5 and v.i<=35 then table.insert(head,v)
     elseif v.i>=37 and v.i<=61 then table.insert(tail,v) end
    end
    head,tail=chain(head),chain(tail)
    if #head>=27 and #tail>=22 then
     b.branches={head,tail}
     b.run=head
     transportLog(r,"snake branches","head="..#head.." tail="..#tail)
    end
   end
   if not b.run then b.run=chain(pts) end
   b.base=score
   local ids={}
   for _,v in ipairs(pts) do
    ids[#ids+1]=string.format("%d:%.2f,%.2f,%.2f",v.i,v[1],v[2],v[3])
    if #ids==8 then transportLog(r,"snake skeleton",table.concat(ids," "));ids={} end
   end
   if #ids>0 then transportLog(r,"snake skeleton",table.concat(ids," ")) end
   transportLog(r,"snake chain","joints="..#b.run)
   if #b.run<8 or not pose or not pose.set_many or not pose.clear then b.finished=true;return false end
   b.pivot=math.floor(#b.run*.4)
   b.axis=0
  end
  local run=b.run
  if b.bending then
   if b.branches and not b.tested and score>=1 then
    b.tested=true
    b.firstScore=high-low<=.62 and score or math.huge
    b.firstRows=r.snakeRows
    Bed.clearSnake(r)
    if apply(r,spiral(b,-1)) then b.settle=A.elapsed+.45;return true end
    score=math.huge
   end
   if b.firstRows and b.firstScore<b.base*.96 and (score>b.firstScore or high-low>.62) then
    Bed.clearSnake(r)
    b.finished=true
    apply(r,b.firstRows)
    b.settle=A.elapsed+.45
    return true
   end
   b.finished=true
   if score>=b.base*.96 or high-low>.62 then
    Bed.clearSnake(r)
    transportLog(r,"snake bend","reverted: no improvement or vertical twist")
    b.settle=A.elapsed+.4
    return true
   end
   transportLog(r,"snake bend","verified smaller footprint")
   return false
  end
  local p=run[b.pivot]
  if b.axis>0 then
   Bed.clearSnake(r)
   local map={}
   for _,v in ipairs(pts) do map[v.i]=v end
   local v=map[p.i]
   local sum,count,vertical=0,0,0
   if v then
    for i=b.pivot+1,#run do
     local ref=run[i]
     local now=map[ref.i]
     local dx,dy=ref[1]-p[1],ref[2]-p[2]
     if now and dx*dx+dy*dy>.04 then
      local x,y=now[1]-v[1],now[2]-v[2]
      sum+=math.atan2(dx*y-dy*x,dx*x+dy*y)
      vertical+=math.abs(now[3]-v[3]-ref[3]+p[3])/math.sqrt(dx*dx+dy*dy)
      count+=1
     end
    end
   end
   local angle=sum/math.max(1,count)
   local tilt=vertical/math.max(1,count)
   transportLog(r,"snake probe",string.format("bone=%d axis=%s angle=%.4f tilt=%.4f samples=%d",p.i,b.axisName,angle,tilt,count))
   if count>=3 and math.abs(angle)>.065 and math.abs(angle)<.17 and tilt<.045 and math.abs(angle)>math.abs(b.response or 0) then
    b.response=angle;b.chosen=b.axisName
   end
  end
  if b.axis<3 then
   b.axis+=1
   b.axisName=({"z","y","x"})[b.axis]
   if apply(r,{row(p.i,b.axisName,.12)}) then b.settle=A.elapsed+.32;return true end
   transportLog(r,"snake probe","pose rejected")
  elseif b.chosen then
   local span=0
   for i=2,#run do span+=run[i].len end
   local radius=math.clamp(span/5.6,.33,math.clamp((math.min(b.right-b.left,b.front-b.back)-.24)/2,.33,.62))
   local rows={}
   local stride=math.ceil((#run-2)/30)
   for i=2,#run-1,stride do
    local correction=0
    for j=i,math.min(i+stride-1,#run-1) do
     local u,v=run[j],run[j+1]
     local turn=math.atan2(u.ux*v.uy-u.uy*v.ux,u.ux*v.ux+u.uy*v.uy)
     correction+=v.len/radius-turn
    end
    table.insert(rows,row(run[i].i,b.chosen,math.clamp(correction*.12/b.response,-.42,.42)))
   end
   if b.branches then rows=spiral(b,1) end
   if apply(r,rows) then
    transportLog(r,"snake bend","axis="..b.chosen.." joints="..#rows)
    b.bending=true;b.settle=A.elapsed+.45;return true
   end
  end
  b.finished=true;b.settle=A.elapsed+.38
  transportLog(r,"snake bend","no reliable horizontal response; retaining visible pose")
  return true
 end

 local function fitSnake(a,r,b)
  local n=r.stock
  local total=get("VISE::_PED_BONE_COUNT","h->i32",a.h)
  b.pythonRig=total==88 and string.find(a.model,"_pythonburmese_",1,true)~=nil
  local pts={}
  local low,high=math.huge,-math.huge
  if type(total)=="number" and total>1 and total<=1024 then
   local samples=math.min(total-1,96)
   for k=0,samples-1 do
    local i=1+math.floor(k*(total-2)/math.max(1,samples-1))
    local x,y,z=localPoint(a.h,boneWorld(a.h,i))
    if not (b.pythonRig and i>=62 and i<=80) and x and math.abs(x)<6 and math.abs(y)<6 and math.abs(z)<3 and x*x+y*y+z*z>.00001 then
     pts[#pts+1]={x,y,z,i=i}
     high=math.max(high,z)
     low=math.min(low,z)
    end
   end
  end
  local python=string.find(a.model,"_python",1,true)
  local radius=python and .095 or .04
  local w,d=b.right-b.left,b.front-b.back
  local best
  if #pts>=6 then
   for k=-9,8 do
    local yaw=k*math.pi/18
    local c,s=math.cos(yaw),math.sin(yaw)
    local l,h,rear,front=10,-10,10,-10
    for _,v in ipairs(pts) do
     local x,y=c*v[1]-s*v[2],s*v[1]+c*v[2]
     l,h=math.min(l,x),math.max(h,x)
     rear,front=math.min(rear,y),math.max(front,y)
    end
    local width,depth=h-l+2*radius,front-rear+2*radius
    local score=math.max(width/w,depth/d)+.001*math.abs(k)
    if width<=w and depth<=d then score-=1 end
    if b.yaw==yaw then score-=.05 end
    if not best or score<best.score then
     best={score=score,yaw=yaw,w=width,d=depth,mx=(h+l)/2,my=(front+rear)/2}
    end
   end
  end
  local fits=best and best.w<=w and best.d<=d and best.w+best.d>5*radius and math.abs(low)<1.5
  transportLog(r,"snake fit",string.format("phase=%.2f samples=%d pose=%.2fx%.2f bed=%.2fx%.2f fits=%s",n.phase or .5,#pts,best and best.w or 0,best and best.d or 0,w,d,tostring(fits==true)))
  if not best or math.abs(low)>1.5 then b.settle=A.elapsed+2;return end
  if (not fits or b.run) and curl(r,b,pts,best.score,low,high) then return end
  local x=b.x-best.mx
  local y=math.min(b.y,b.front-best.d/2)-best.my
  local z=b.z+radius-low
  if b.aligned and b.yaw==best.yaw and math.abs(b.x0-x)+math.abs(b.y0-y)+math.abs(b.z0-z)<.065 then
   b.settle=A.elapsed+4
   return
  end
  b.yaw=best.yaw
  local ok=call("ENTITY::ATTACH_ENTITY_TO_ENTITY","h,h,i32,v3,v3,b,b,b,b,i32->",a.h,r.parent,r.bone,
   x-b.cx,y-b.cy,z-b.cz,0,0,best.yaw,false,false,false,true,0)
  if not ok then r.exiting="native_error";return end
  r.target={x,y,z}
  transportLog(r,"snake aligned",string.format("yaw=%.2f root=%.2f,%.2f,%.2f",best.yaw,x,y,z))
  -- Recheck after blending and periodically while the stock clip moves.
  b.settle=A.elapsed+(b.aligned and 3 or .85)
  b.aligned=true;b.x0=x;b.y0=y;b.z0=z
 end

 function Bed.update(a,r)
  local b=r.bed
  if not b or not r.confirmed or r.missedAt then return end
  if r.snakeRows and A.elapsed>=r.nextPose and not apply(r,r.snakeRows) then
   Bed.clearSnake(r);b.finished=true
   transportLog(r,"snake bend","renewal failed")
  end
  if not b.done then b.done=sample(a,r,b) end
  if not b.done or not r.stock or not (r.stock.live or r.stock.neutral) then return end
  b.settle=b.settle or A.elapsed+.55
  if A.elapsed<b.settle then return end
  if b.snake then
   fitSnake(a,r,b)
   return
  end
  r.bed=nil
  local minX,maxX,minY,maxY,lowest=10,-10,10,-10,10
  local count=0
  for _,name in ipairs({"Pelvis","Spine2","Neck_1","Head","L_Hand","R_Hand","L_Foot","R_Foot","L_Toe0","R_Toe0","L_Finger10","R_Finger10"}) do
   local i=boneIndex(a.h,"SKEL_"..name)
   if type(i)=="number" and i>0 then
    local x,y,z=localPoint(a.h,boneWorld(a.h,i))
    if x and math.abs(x)<4 and math.abs(y)<5 and math.abs(z)<3 then
     minX,maxX=math.min(minX,x),math.max(maxX,x)
     minY,maxY=math.min(minY,y),math.max(maxY,y)
     lowest=math.min(lowest,z)
     count+=1
    end
   end
  end
  -- Centre the supporting body. A hanging tail does not need floor space.
  local x,y,lift=b.x,b.y,b.offset
  local length,width=b.span,b.breadth
  if count>=3 and maxY-minY>.15 then
   length,width=maxY-minY+.12,maxX-minX+.14

   lift=math.clamp(.055-lowest,b.offset-.42,b.offset+.24)
  end
  transportLog(r,"bed fit",string.format("grid=%s manual=%s bones=%d pet=%.2fx%.2f bed=%.2fx%.2f",tostring(b.measured),tostring(b.manual),count,width,length,b.right-b.left,b.front-b.back))
  local yaw=0
  local depth=b.front-b.back
  local breadth=b.right-b.left
  if count>=3 and maxY-minY>.15 then
   local midX,midY=(maxX+minX)/2,(maxY+minY)/2
   -- Use the wider axis for long resting poses. Rotate the root offset too.
   if length>depth+.08 and breadth>depth and width<=depth+.12 then
    yaw=math.pi/2
    x+=midY
    y-=midX
   else
    x-=midX
    y-=midY
    -- Allow overhang at the tailgate while keeping the head clear of the cab.
    y-=math.clamp((length-depth)/2,0,.32)
   end
  end
  transportLog(r,"bed alignment",string.format("yaw=%.2f center=%.2f,%.2f",yaw,x,y))
  local z=b.z+lift
  local ok=call("ENTITY::ATTACH_ENTITY_TO_ENTITY","h,h,i32,v3,v3,b,b,b,b,i32->",a.h,r.parent,r.bone,
   x-b.cx,y-b.cy,z-b.cz,0,0,yaw,false,false,false,true,0)
  if ok then r.target={x,y,z} else r.exiting="native_error" end
 end
 return Bed
end
