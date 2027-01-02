return function(A,N,player,get,has,dist,same,coords,itemset,scanCombat,startAttack,trace)
 -- Sample health every frame, but only query the damage source on a new loss.
 -- Do not clear the game's shared damage history or write player health.
 local pending,retry={},0
 local rest={}
 function A.cancelGuard(a)
  if a.fight and a.fight.guard and a.enemy then pending[a.enemy]=nil end
 end
 local scanAt=0
 local guardHero,guardHP,guardUntil,armor
 local suspects,nextScan,nextSample={},0,0
 local armorSupported=has("PED::GET_PED_ARMOUR")
 local targetSupported=has("PED::GET_CURRENT_TARGET_FOR_PED")
 local meleeSupported=has("PED::IS_PED_PERFORMING_MELEE_ACTION")
 local armed=has("WEAPON::IS_PED_ARMED")
 local function rushing(h,me)
  if not armed or dist(h,me)>10 or get("WEAPON::IS_PED_ARMED","h,i32->b",h,1)~=true then return false end
  if get("PED::GET_MELEE_TARGET_FOR_PED","h->h",h)~=me and
   not (targetSupported and get("PED::GET_CURRENT_TARGET_FOR_PED","h->h",h)==me) then return false end
  return get("TASK::IS_PED_RUNNING","h->b",h)==true or get("TASK::IS_PED_SPRINTING","h->b",h)==true
 end
 local function directed(h,me,kind)
  if kind=="shot" then
   return targetSupported and get("PED::GET_CURRENT_TARGET_FOR_PED","h->h",h)==me
  end
  return kind=="strike" and meleeSupported and dist(h,me)<=2.8
   and get("PED::IS_PED_PERFORMING_MELEE_ACTION","h,i32,u64->b",h,0,0)==true
 end
 local function evidence(source,me)
  if get("PED::IS_PED_SHOOTING","h->b",source)==true then return "shot" end
  if get("PED::IS_PED_IN_MELEE_COMBAT","h->b",source)==true and dist(source,me)<=4
   and get("PED::GET_MELEE_TARGET_FOR_PED","h->h",source)==me then return "strike" end
 end
 function A.guardOwner(findPet)
  if A.storyBusy or not next(A.active) or not N.available() then guardHero=nil;guardHP=nil;guardUntil=nil;armor=nil;return end
  local me=player()
  local hp=me and get("ENTITY::GET_ENTITY_HEALTH","h->i32",me)
  local loss=me and me==guardHero and type(hp)=="number" and hp>0 and guardHP and hp<guardHP
  if not me then guardHero=nil;guardUntil=nil;return end
  if me~=guardHero then guardUntil=nil;armor=nil;pending={};rest={};retry=0;suspects={};nextScan=0;nextSample=0 end
  local vest=armorSupported and get("PED::GET_PED_ARMOUR","h->i32",me)
  if type(vest)=="number" and armor and vest<armor then loss=true end
  armor=type(vest)=="number" and vest or nil
  if A.elapsed>=nextScan then
   nextScan=A.elapsed+.2
   local x,y,z=coords(me)
   local seen={}
   if x then itemset(x,y,z,function(h)
    if h and h~=me and get("ENTITY::IS_ENTITY_A_PED","h->b",h)==true and get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true and A.canAttack(h,false,true) then
     seen[h]=suspects[h] or {}
    end
   end,{},100) end
   suspects=seen
  end
  if A.elapsed>=nextSample then
   nextSample=A.elapsed+.016
   for h,r in pairs(suspects) do
    if get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true then
     local kind=evidence(h,me)
     if kind then r.kind=kind;r.at=A.elapsed end
     if not r.lastOrder or A.elapsed-r.lastOrder>.45 then
      local rush=kind~="shot" and rushing(h,me)
      if (rush or directed(h,me,kind)) and A.canAttack(h,false,true) then
       local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
       if model then
        pending[h]={assistAt=pending[h] and pending[h].assistAt or A.elapsed+1,kind=rush and "armed_rush" or kind=="shot" and "directed_shot" or "melee_action",expires=A.elapsed+15,model=model}
        r.lastOrder=A.elapsed
       end
      end
     end
    end
   end
  end
  guardHero=me;guardHP=type(hp)=="number" and hp or nil
  if loss then guardUntil=A.elapsed+.6;scanAt=0 end
  if not guardUntil and not next(pending) then return end
  if get("ENTITY::IS_ENTITY_DEAD","h->b",me)==true then pending={};guardUntil=nil;return end
  local function detect()
  if not guardUntil then return end
  if A.elapsed>guardUntil then guardUntil=nil;trace("guard","no confirmed shot or strike");return end
  if get("ENTITY::IS_ENTITY_DEAD","h->b",me)~=false then return end
  local h,reason
  local function threat(source)
   local r=suspects[source]
   local recent=r and r.at and A.elapsed-r.at<=.32 and r.kind
   if not recent and get("PED::IS_PED_IN_COMBAT","h,h->b",source,me)~=true then return end
   if get("ENTITY::HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY","h,h,b,b->b",me,source,false,false)~=true then return end
   return recent or evidence(source,me)
  end
  for _,native in ipairs({"ENTITY::GET_LAST_ENTITY_TO_DAMAGE_ENTITY","ENTITY::_GET_ENTITY_MOST_RECENT_DAMAGER"}) do
   if has(native) then
    local source=get(native,"h->h",me)
    if A.canAttack(source,false,true) then reason=threat(source);if reason then h=source;break end end
   end
  end
  local found=false
  local function remember(target,kind)
   found=true
   pending[target]={assistAt=pending[target] and pending[target].assistAt or A.elapsed+1,kind=kind,expires=A.elapsed+15,model=get("ENTITY::GET_ENTITY_MODEL","h->u64",target)}
  end
  if h then remember(h,reason) end
  if A.elapsed>=scanAt then
   scanAt=A.elapsed+.08
   scanCombat(me,function(candidate)
    local kind=threat(candidate)
    if kind then remember(candidate,kind) end
    return false
   end,true)
  end
  if not found then return end
  guardUntil=nil
  retry=0
  end
  detect()
  if not next(pending) or A.elapsed<retry then return end
  retry=A.elapsed+.18
  local counts,stalled={},{}
  for h,r in pairs(pending) do
   if A.elapsed>r.expires or not A.canAttack(h,true,true) or get("ENTITY::GET_ENTITY_MODEL","h->u64",h)~=r.model then
    pending[h]=nil
   end
  end
  if not next(pending) then return end
  local function eligible(id,a)
   local p=findPet(id)
   if p and a.owner==me and not a.ride and not a.storyReturn and not a.recalling
     and not a.temporary and not a.cleanup and not a.verifying and not a.pauseAt and not A.fetching(id)
     and not A.blocked(p.species) and not A.waterOnly(p) and same(a.h,p.model) and dist(a.h,me)<=120
     and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false and A.visible(a.h) then
    return p
   end
  end
  local roster={}
  for id,a in pairs(A.active) do
   local f=a.fight
   local guarding=a.mode=="attack" and f and f.guard and a.enemy
   if guarding or a.mode=="follow" or a.mode=="stay" then
    local p=eligible(id,a)
    if p then
     roster[id]=p
     if guarding then
      local h=a.enemy
      counts[h]=(counts[h] or 0)+1
      local r=pending[h]
      if r then
       r.expires=A.elapsed+15
       local gap=dist(a.h,h)
       if not f.progressAt or gap<3 or gap<=f.progressGap-.65 then
        f.progressGap=gap;f.progressAt=A.elapsed
       elseif A.elapsed-f.progressAt>=15 then
        stalled[id]=h
       end
      end
     end
    end
   end
  end
  local function send(id,h,kind)
   local a=A.active[id]
   local waiting=a.mode=="stay" or (a.fight and a.fight.resumeStay)
   local old=a.mode=="attack" and a.enemy
   if not startAttack(roster[id],h,true) then return false end
   if old and counts[old] then counts[old]-=1 end
   counts[h]=(counts[h] or 0)+1
   local f=a.fight
   f.guard=true;f.resumeStay=waiting
   f.progressAt=A.elapsed;f.progressGap=dist(a.h,h)
   stalled[id]=nil
   trace("guard","pet="..id.." reason="..kind.." range="..math.floor(dist(h,me)))
   return true
  end
  local urgency={}
  for h,r in pairs(pending) do
   local d=dist(h,me)
   local melee=r.kind=="strike" or r.kind=="melee_action" or r.kind=="armed_rush"
   urgency[h]=melee and d<=10 and 3 or d<=5 and 2 or d<=10 and 1 or 0
  end
  local function assign(h,kind,exclude)
   local candidates={}
   for id in pairs(roster) do
    local a=A.active[id]
    local idle=a.mode=="follow" or a.mode=="stay"
    local extra=(counts[a.enemy] or 0)>1
    local urgent=not exclude and urgency[h]>=2 and urgency[h]>(urgency[a.enemy] or 0)
    if id~=exclude and (idle or (a.enemy~=h and (extra or urgent))) then
     local cost=dist(a.h,h)+(idle and 0 or extra and 250 or 500)
     table.insert(candidates,{id=id,cost=cost})
    end
   end
   table.sort(candidates,function(a,b)return a.cost<b.cost end)
   for _,c in ipairs(candidates) do if send(c.id,h,kind) then return true end end
  end
  -- Cover unassigned threats before sending any extra help.
  local covered=true
  local waiting={}
  for h,r in pairs(pending) do
   if (counts[h] or 0)==0 then table.insert(waiting,h) end
  end
  table.sort(waiting,function(a,b)
   if urgency[a]~=urgency[b] then return urgency[a]>urgency[b] end
   return pending[a].assistAt>pending[b].assistAt
  end)
  for _,h in ipairs(waiting) do
   if not assign(h,pending[h].kind) then covered=false end
  end
  if not covered then return end
  for id,h in pairs(stalled) do
   if counts[h]==1 then
    if assign(h,"relief",id) then
     local a=A.active[id]
     local mode=a.fight.resumeStay and "stay" or "follow"
     a.fight.guard=false
     if A.command(roster[id],mode) then
      counts[h]-=1;roster[id]=nil;rest[id]={target=h,untilTime=A.elapsed+5}
     elseif a.fight then a.fight.guard=true end
    else
     -- Swap two single defenders when no reserve is available.
     for other in pairs(roster) do
      local nextH=A.active[other].enemy
      if other~=id and nextH and nextH~=h and pending[nextH] and counts[nextH]==1 then
       if send(other,h,"swap") and not send(id,nextH,"swap") then send(other,nextH,"restore") end
       break
      end
     end
    end
   end
  end
  for id in pairs(roster) do
   local a=A.active[id]
   if a.mode=="follow" or a.mode=="stay" then
    local best,score=nil,math.huge
    for h,r in pairs(pending) do
     local cost=(counts[h] or 0)*250+dist(a.h,h)
     if A.elapsed>=r.assistAt and cost<score and not (rest[id] and rest[id].target==h and rest[id].untilTime>A.elapsed) then best=h;score=cost end
    end
    if best then send(id,best,"assist") end
   end
  end
 end
end
