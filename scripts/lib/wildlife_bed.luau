-- Local vehicle coordinates in metres. Probe once while loading the pose.
return function(A,get,call,dimensions,worldPoint,localPoint,vehicleBone,boneIndex,boneWorld,slow,transportLog)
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
 local function fitSnake(a,r,b)
  local n=r.stock
  local total=get("VISE::_PED_BONE_COUNT","h->i32",a.h)
  local pts={}
  local low=math.huge
  if type(total)=="number" and total>1 and total<=1024 then
   local samples=math.min(total-1,96)
   for k=0,samples-1 do
    local i=1+math.floor(k*(total-2)/math.max(1,samples-1))
    local x,y,z=localPoint(a.h,boneWorld(a.h,i))
    if x and math.abs(x)<6 and math.abs(y)<6 and math.abs(z)<3 and x*x+y*y+z*z>.00001 then
     pts[#pts+1]={x,y}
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
  if not fits then
   if n.live and not n.phase then n.phase=.12
   elseif n.live and n.phase==.12 then n.phase=.82
   else
    r.bed=nil
    r.snakeMasked=true
    call("ENTITY::SET_ENTITY_VISIBLE","h,b->",a.h,false)
    transportLog(r,"snake hidden","no compact pose fits the bed")
    return
   end
   n.refit=true
   b.settle=nil
   return
  end
  local x=b.x-best.mx
  local y=math.clamp(b.y,b.back+best.d/2,b.front-best.d/2)-best.my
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
  if not b.done then b.done=sample(a,r,b) end
  if not b.done or not r.stock or not (r.stock.live or r.stock.neutral) then return end
  b.settle=b.settle or A.elapsed+.55
  if A.elapsed<b.settle then return end
  if b.snake then
   if not r.stock.refit then fitSnake(a,r,b) end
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
