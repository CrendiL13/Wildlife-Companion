-- Run via python3 tests/test_seat.py. No GTA or native handles needed.
-- All rig points below are synthetic and use metres.
local math = setmetatable({atan2=math.atan2 or math.atan,
 clamp=math.clamp or function(v,a,b) return math.max(a,math.min(b,v)) end},{__index=math})
local ids,points={},{}
local count=0
local function bone(name,x,y,z)
 local tag="SKEL_"..name
 if not ids[tag] then count=count+1;ids[tag]=count end
 points[ids[tag]]={x,y,z}
end
local function skeleton(scale,toes,stride)
 points={}
 local function add(name,x,y,z) bone(name,x*scale,y*scale,z*scale) end
 add("Pelvis",0,-.24,.32)
 add("Neck_1",0,.24,.42)
 add("Head",0,.43,.54)
 for _,side in ipairs({-1,1}) do
  local p=side<0 and "L_" or "R_"
  local shift=stride*side
  add(p.."UpperArm",side*.1,.18+shift,.36)
  add(p.."Forearm",side*.1,.15+shift,.19)
  add(p.."Hand",side*.1,.22+shift,.065)
  add(p.."Thigh",side*.1,-.23,.32)
  add(p.."Calf",side*.1,-.15,.21)
  add(p.."Foot",side*.1,-.29,.115)
  if toes then
   add(p.."Finger10",side*.1,.26+shift,.015)
   add(p.."Toe0",side*.1,-.21,.015)
  end
 end
end
local A={elapsed=0,portable=function(p) return p.species=="rabbit" end}
local batch,clears,fail,observed=nil,{},0,{}
local V={joaat=function(n) return ids[n] or 123456 end,anim={pose={
 is_available=function()return true end,
 set_many=function(h,rows,opts)
  assert(h=="pet" and opts.ttl_ms==650 and opts.additive)
  if fail>0 then fail=fail-1;return false end
  batch={}
  for _,row in ipairs(rows) do
   local r=row.rot
   assert(not batch[row.bone] and points[row.bone])
   assert(math.abs(r.x^2+r.y^2+r.z^2+r.w^2-1)<.00001)
   -- The stub joint frames below are rotated +90 degrees about Z.
   batch[row.bone]={-r.y,r.x,r.z,r.w}
  end
  return true
 end,
 clear=function(h,i)assert(h=="pet");clears[i]=(clears[i] or 0)+1 end
}}}
local function boneIndex(h,name)return ids[name] or -1 end
local function boneValid(i)return i and i>=0 end
local function boneWorld(h,i)
 local pos=observed[i] or points[i]
 if pos then return table.unpack(pos) end
end
local function localPoint(h,...)return ... end
local function vector(_,__,h,tag,x,y,z)
 local pos=points[tag]
 if pos then return pos[1]-y,pos[2]+x,pos[3]+z end
end
local function get()return -1 end
local function optional(f,...)if f then return f(...) end end
local function same()return true end
local function attachedToParent()return true end
local function parentMatches()return true end
local function transportLog()end

-- INSERT_POSTURE

-- Independent forward kinematics from the actual batch sent to the pose API.
local function plus(u,v)return {u[1]+v[1],u[2]+v[2],u[3]+v[3]} end
local function diff(u,v)return {u[1]-v[1],u[2]-v[2],u[3]-v[3]} end
local function turn(q,v)
 if not q then return v end
 local x,y,z,w=table.unpack(q)
 local a,b,c=table.unpack(v)
 local l,m,n=2*(y*c-z*b),2*(z*a-x*c),2*(x*b-y*a)
 return {a+w*l+y*n-z*m,b+w*m+z*l-x*n,c+w*n+x*m-y*l}
end
local function fk(ride,names)
 local last=ids["SKEL_"..names[#names]]
 local result=points[last]
 for i=#names-1,1,-1 do
  local id=ids["SKEL_"..names[i]]
  local pivot=points[id]
  result=plus(pivot,turn(batch[id],diff(result,pivot)))
 end
 return plus(ride.target,result)
end
local pet={h="pet",model="dog"}
local function seat(room,species)
 local ride={method="seat",parent="car",confirmed=true,target={.5,.3,.4},room=room}
 pet.ride=ride
 observed={};clears={}
 assert(Posture.seat(pet,{species=species or "dog"},ride),ride.poseIssue)
 Posture.update(pet)
 assert(ride.rig.live)
 return ride
end
local function release(ride)
 Posture.clear(ride)
 assert(not ride.rig)
 for id in pairs(batch) do assert(clears[id]==1) end
end
local function evaluate(ride)
 local head=fk(ride,{"Pelvis","Neck_1","Head"})
 local maxError=0
 local fronts={}
 for i,leg in ipairs(ride.rig.contacts) do
  local p=leg.side<0 and "L_" or "R_"
  local chain=leg.rear and {"Pelvis",p.."Thigh",p.."Calf",p.."Foot"}
   or {"Pelvis",p.."UpperArm",p.."Forearm",p.."Hand"}
  if leg.footRot then chain[5]=p..(leg.rear and "Toe0" or "Finger10") end
  local pos=fk(ride,chain)
  observed[leg.contact.index]=pos
  if not leg.rear then fronts[#fronts+1]=pos[2] end
  maxError=math.max(maxError,math.abs(pos[3]-.4-leg.pad))
 end
 observed[ids.SKEL_Head]=head
 return head[3]-.4,maxError,math.abs(fronts[1]-fronts[2])
end
local n=0
for _,size in ipairs({.55,1,1.22}) do
 for _,room in ipairs({.53,.66,.85}) do
  for _,toes in ipairs({true,false}) do
   skeleton(size,toes,.012)
   local ride=seat(room)
   local head,err,spread=evaluate(ride)
   assert(head<=ride.headLimit+.001,"head clearance")
   assert(err<.003,"pad error "..err)
   assert(spread<.04,"staggered stance "..spread)
   for _,leg in ipairs(ride.rig.contacts) do assert((leg.contact~=leg.tip)==toes) end
   release(ride)
   n=n+1
  end
 end
end
print("PASS",n,"seat fits, FK contact and clearance")

-- Broken and aliased landmarks must not disable the other three feet.
skeleton(1,true,0)
points[ids.SKEL_L_Toe0]=points[ids.SKEL_L_Foot]
local ride=seat(.66)
assert(not ride.rig.contacts[2].footRot and ride.rig.contacts[4].footRot)
release(ride)
skeleton(1,true,0)
local old=points[ids.SKEL_R_Calf]
points[ids.SKEL_R_Calf]=nil
local missing={target={.5,.3,.4}}
assert(not Posture.seat(pet,{species="dog"},missing) and not missing.rig)
points[ids.SKEL_R_Calf]=old
ride=seat(.66,"rabbit")
assert(not ride.rig.adjust and not ride.rig.contacts)
release(ride)
print("PASS optional and missing bones, non-dog path")

-- Feed the forward result back as if the next pose pass had run.
local function tick()
 A.elapsed=A.elapsed+.55
 Posture.update(pet)
end
ride=seat(.85)
local top=evaluate(ride)
local foot=ride.rig.contacts[1]
local start=ride.rig.rows
local function sample(headDrift,pawDrift)
 evaluate(ride)
 observed[ids.SKEL_Head][3]=observed[ids.SKEL_Head][3]+headDrift
 observed[foot.contact.index][3]=observed[foot.contact.index][3]+pawDrift
 tick()
end
sample(.15,.03)
assert(ride.rig.rows==start)
sample(0,0)
assert(ride.rig.rows==start)
for _=1,12 do sample(.15,.03) end
local lowered=evaluate(ride)
assert(lowered<top-.04 and math.abs(foot.trim+.03)<.014)
assert(not ride.rig.contacts[3].trim)
for _=1,20 do sample(0,0) end
assert(math.abs(evaluate(ride)-top)<.002)
assert(math.abs(foot.trim)<.015)
fail=2
tick();tick()
assert(ride.rig and ride.rig.live)
tick()
assert(not ride.rig.refused)
release(ride)
print("PASS sustained drift, recovery, transient refusal and cleanup")

-- A sideways idle shift must not offset the pelvis from the seat center.
skeleton(1,true,0)
for _,pos in pairs(points) do pos[1]=pos[1]+.045 end
ride=seat(.85)
assert(math.abs(ride.target[1]+.045-.5)<.0001)
local paw=ride.rig.contacts[1]
evaluate(ride)
local initial=observed[paw.contact.index][2]
local function slide(dy)
 evaluate(ride)
 local point=observed[paw.contact.index]
 point[2]=point[2]+dy
 tick()
end
slide(.03)
assert(not paw.foreTrim)
for i=1,10 do slide(.03) end
evaluate(ride)
assert(math.abs(observed[paw.contact.index][2]+.03-initial)<.019)
for i=1,12 do slide(0) end
assert(math.abs(paw.foreTrim)<.019)
release(ride)
skeleton(1,true,0)
print("PASS hip centering and forepaw slide recovery")

skeleton(1.35,true,.03)
ride=seat(.794)
local high,padError=evaluate(ride)
for _,id in ipairs({ids.SKEL_L_UpperArm,ids.SKEL_R_UpperArm}) do
 assert(math.abs(batch[id][4])>=math.cos(math.rad(52)/2)-.0001)
end
assert(batch[ids.SKEL_Head] and math.abs(batch[ids.SKEL_Head][4])<1)
assert(high<=ride.headLimit+.001 and padError<.003)
assert(math.abs(batch[ids.SKEL_Neck_1][4])>=math.cos(math.rad(27)/2)-.0001)
release(ride)
skeleton(1,true,0)
-- Reproduce the two measured back pitches in the passenger seat.
skeleton(1,true,0)
bone("Spine0",0,-.18,.34)
ride=seat(.794)
assert(ride.rig.stabilize)
local function feedback(deg)
 observed[ids.SKEL_Pelvis]={0,0,.5}
 observed[ids.SKEL_Neck_1]={0,.42,.5+.42*math.tan(math.rad(deg))}
 tick()
 return batch[ids.SKEL_Spine0][1]
end
assert(feedback(-.9)>0)
for i=1,5 do feedback(41.8) end
assert(batch[ids.SKEL_Spine0][1]<0)
release(ride)
skeleton(1,true,0)
print("PASS bidirectional seat stabilization")

-- Drive the real seat target, attach and release entry points. Stubs model
-- ownership and native state only. The production code owns all transitions.
local attached,solid,shown,placed=false,true,true,false
local buffer={create=function()return {} end,readf32=function(t,i)return t[i] end}
local function exists()return true end
local function knownDifferent()return false end
local function all()return true end
local function coords()return 1,2,3 end
local function exitPoint()return {4,5,6} end
local function slow()return true end
local function movePet(h,x,y,z)
 placed=h=="pet" and x==4 and y==5 and z==6
 return placed
end
local function vehicleBone(car,name)
 if name=="chassis" then return 1,0,0,.03 end
 if name=="seat_dside_r" then return 4,-.5,-.4,.31 end
 return 2,.5,.4,.31
end
local function unattached()return not attached end
local function visibleAndSolid()return solid and shown end
local idle,baseIdle=true,true
local function call(name,sig,h,a,b,x,y,z)
 if name=="PED::SET_PED_CAN_PLAY_AMBIENT_ANIMS" then idle=a end
 if name=="PED::SET_PED_CAN_PLAY_AMBIENT_BASE_ANIMS" then baseIdle=a end
 if name=="MISC::GET_MODEL_DIMENSIONS" then
  a[0],a[4],a[8]=-1,-2,-.4
  b[0],b[4],b[8]=1,2,1.02
 elseif name=="ENTITY::ATTACH_ENTITY_TO_ENTITY" then
  assert(not attached and not solid and shown and a=="car" and b==1)
  assert(x and y and z)
  attached=true
 elseif name=="ENTITY::DETACH_ENTITY" then attached=false
 elseif name=="ENTITY::SET_ENTITY_COLLISION" then solid=a
 elseif name=="ENTITY::SET_ENTITY_VISIBLE" then shown=a end
 return true
end
attachedToParent=function()return attached end
get=function(name)
 if name=="ENTITY::GET_ENTITY_COLLISION_DISABLED" then return not solid end
 return -1
end

local function worldPoint(h,...)return ... end
-- INSERT_TRANSPORT

local dog={species="dog",id=17}
for _,index in ipairs({0,1,2}) do
 local name=seatBones[index]
 local x,y,z=seatTarget(dog,"car",name,index)
 assert(x and (index==1)==(x<0))
 observed={};clears={}
 assert(requestAttachedRide(pet,dog,"car","model","seat",index,name,x,y,z))
 assert(attached and shown and not solid and pet.ride.rig and not idle and not baseIdle)
 tick()
 assert(math.abs(pet.ride.room-.695)<.001 and pet.ride.rig.live)
 placed=false
 assert(A.releaseAttachedRide(pet,false,"exit"))
 assert(not attached and shown and solid and placed and not pet.ride and idle and baseIdle)
 for id in pairs(batch) do assert(clears[id]==1) end
end
print("PASS three seats, attach, visible ride and exit")

-- Simulate a dispatched but missing base clip, followed by a confirmed idle.
local plays,stops,loads,releases=0,0,0,0
V.mm3_64=function(v)return v end
V.anim.request_dict=function(d) loads=loads+1;return true end
V.anim.has_dict_loaded=function()return true end
V.anim.release_dict=function() releases=releases+1 end
V.anim.stop=function()stops=stops+1 end
V.anim.play=function(h,d,c,opts)
 assert(h=="pet" and opts.loop and opts.rate==.05 and opts.auto_request==false)
 plays=plays+1
 return {status="playing"}
end
V.anim.is_playing=function(h,d,c)return c=="idle" end
dog.model="crm_dog_rottweiler_f_00"
assert(requestAttachedRide(pet,dog,"car","model","seat",0,seatBones[0],.4,.2,.3))
assert(pet.ride.stock and not pet.ride.rig)
pet.ride.confirmed=true
for i=1,20 do A.elapsed=A.elapsed+.2;Posture.updateStock(pet.ride) end
assert(plays==2 and pet.ride.stock.live and stops==1)
skeleton(1,true,0)
observed={}
local oldCall,oldGet=call,get
local adjustments,probes,owner=0,0,"car"
call=function(name,sig,h,car,bone,x,y,z)
 assert(name=="ENTITY::ATTACH_ENTITY_TO_ENTITY" and attached and car=="car" and bone==1)
 adjustments+=1
 return true
end
buffer.readi32=function()return 1 end
buffer.readstring=function(t)return t.owner end
get=function(name,sig,id,hit,pos,norm,entity)
 if name=="SHAPETEST::START_SHAPE_TEST_LOS_PROBE" then probes+=1;return probes end
 assert(name=="SHAPETEST::GET_SHAPE_TEST_RESULT")
 entity.owner=owner
 local k=(id-1)%3+1
 pos[0]=.4
 pos[4]=({.26,-.12,.2})[k]
 pos[8]=({.27,.48,.95})[k]
 norm[8]=({1,0,-1})[k]
 return 2
end
local function checkCabin(pitch,expectedY,expectedZ)
 local r=pet.ride
 r.target={.4,.155,.39}
 r.fit={x=.4,y=.2,z=.3,cx=0,cy=0,cz=.03,depth=pitch*.135,thickness=.145}
 local before=adjustments
 for i=1,8 do Posture.fitCabin(pet,r);A.elapsed+=.2 end
 assert(not r.fit and adjustments==before+1)
 assert(math.abs(r.target[2]-expectedY)<.001 and math.abs(r.target[3]-expectedZ)<.001)
end
checkCabin(.84,.265,.273)
owner="other"
checkCabin(.84,.1466,.303)
slow=function()return false end
checkCabin(1.2,.098,.303)
assert(probes==6)
call,get=oldCall,oldGet
slow=function()return true end
print("PASS cabin probes, foreign hits rejected, moving car fallback, single adjustment")

assert(A.releaseAttachedRide(pet,false,"exit"))
assert(stops==2 and loads==releases and not pet.ride and idle and baseIdle)
print("PASS stock sit verification, no manual pose, stop and release")

-- Simulate playback confirmation and failure separately from dictionary loading.
local function rideSpecies(kind,model,expected,refuse)
 local p={id=21,species=kind,model=model or kind}
 pet.model=p.model
 V.anim.is_playing=function()return not refuse end
 assert(requestAttachedRide(pet,p,"car","model","seat",0,seatBones[0],.4,.2,.3))
 local r=pet.ride
 assert(r.stock.wildlife and not r.rig)
 for _,pair in ipairs(r.stock.tries) do
  assert(not pair[1]:find("@dog@"))
  -- DICTIONARY_AUDIT
 end
 if expected then assert(r.stock.tries[1][1]:find(expected,1,true),kind)
 else assert(#r.stock.tries==0,kind) end
 r.confirmed=true
 for i=1,36 do A.elapsed+=.2;Posture.updateStock(r) end
 if expected and not refuse then assert(r.stock.live) else assert(r.stock.neutral) end
 local savedPoints=points
 if kind=="snake" then points={} end
 slow=function()return false end
 call=function(name,sig,h,car,bone,x,y,z)
  assert(name=="ENTITY::ATTACH_ENTITY_TO_ENTITY" and attached and car=="car" and x and y and z)
  return true
 end
 Posture.fitCabin(pet,r)
 A.elapsed+=.6
 Posture.fitCabin(pet,r)
 assert(not r.fit and math.abs(r.target[3]-.7)<=.141)
 points=savedPoints
 call=oldCall
 slow=function()return true end
 assert(A.releaseAttachedRide(pet,false,"exit"))
 assert(not attached and solid and shown and idle and baseIdle and loads==releases)
end
for kind,name in pairs({cat="cat@sit",fox="fox@sit",rabbit="rabbit@rest",nutria="nutria@rest",otter="otter@rest",
 chicken="chicken@land@rest",bobcat="bobcat@sit",iguana="iguana@bask",chimpanzee="chimpanzee@sit",monkey="capuchin@sitting",
 rat="rat@normal",squirrel="squirrel@normal",skunk="skunk@normal",raccoon="raccoon@normal",opossum="opossum@normal",
 armadillo="armadillo@normal",bat="bat@land",crab="crab@normal",frog="frog@normal",monitor="monitor@normal"}) do
 rideSpecies(kind,nil,name)
end
for _,shell in ipairs({"box","snapping","softshell"}) do
 rideSpecies("turtle","crr_turtle_"..shell.."florida_m_00",shell.."turtle")
end
rideSpecies("snake","crr_snake_corn_m_00","corn_snake")
rideSpecies("snake","crr_snake_coraleastern_m_00","coraleastern")
rideSpecies("snake","crr_snake_kingflorida_m_00","snake@medium")
for _,kind in ipairs({"mouse","muskrat","toad","tarantula","fly","macaque","tortoise","coyote"}) do rideSpecies(kind) end
rideSpecies("cat",nil,"cat@sit",true)
print("PASS wildlife profiles, missing clips, natural pose, detach and cleanup")

rideSpecies("bear",nil,"bear@rest")
rideSpecies("tiger",nil,"bengal_tiger@rest")
rideSpecies("cattle",nil,"cow@rest")
rideSpecies("horse",nil,"horse@rest")
rideSpecies("cougar",nil,"panther@rest")
rideSpecies("deer",nil,"deer@rest")
rideSpecies("sheep",nil,"sheep@rest")
rideSpecies("boar",nil,"boar@sit")
rideSpecies("alligator",nil,"alligator@rest@head_down")
rideSpecies("snake","crr_snake_pythonburmese_m_00","python@terrarium")
rideSpecies("snake","crr_snake_rattlediamondbackeastern_m_00","rattle@terrarium")
print("PASS large animal and snake clip selection")

do
 local moving,linked,visible=true,true,true
 local function slow()return not moving end
 local function attachedToParent()return linked end
 local function get(name)
  if name=="ENTITY::IS_ENTITY_VISIBLE" then return visible end
  return true
 end
 local function call(name,h,pet,value)
  assert(name=="ENTITY::SET_ENTITY_VISIBLE" and value==true)
  visible=true
 end
 local A={visible=function()return visible end}
 local delta=0
 local function coords()return delta,0,0 end
 local function worldPoint()return 0,0,0 end
 -- INSERT_VERIFY
 local passenger={h="dog"}
 local r={method="seat",parent="car",target={0,0,0}}
 assert(verifyTransport(passenger,r))
 delta=.762
 assert(not verifyTransport(passenger,r))
 r.confirmed=true
 for _,d in ipairs({.638,.534,.762,.717,.673}) do
  delta=d
  for i=1,20 do assert(verifyTransport(passenger,r)) end
 end
 visible=false
 assert(verifyTransport(passenger,r) and visible)
 linked=false
 assert(not verifyTransport(passenger,r))
 linked=true
 moving=false
 assert(not verifyTransport(passenger,r))
 delta=.01
 assert(verifyTransport(passenger,r))
 print("PASS moving seat drift, visibility repair, detachment and stopped checks")
end
