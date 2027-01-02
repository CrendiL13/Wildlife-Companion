return function(A,N,player,get,has,dist,same,coords,itemset,scanCombat,startAttack,trace)
 -- Sample health every frame, but only query the damage source on a new loss.
 -- Do not clear the game's shared damage history or write player health.
 local pending,retry={},0
 local scanAt=0
 local guardHero,guardHP,guardUntil,armor
 local suspects,nextScan,nextSample={},0,0
 local armorSupported=has("PED::GET_PED_ARMOUR")
 local targetSupported=has("PED::GET_CURRENT_TARGET_FOR_PED")
 local meleeSupported=has("PED::IS_PED_PERFORMING_MELEE_ACTION")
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
  if me~=guardHero then guardUntil=nil;armor=nil;pending={};retry=0;suspects={};nextScan=0;nextSample=0 end
  local vest=armorSupported and get("PED::GET_PED_ARMOUR","h->i32",me)
  if type(vest)=="number" and armor and vest<armor then loss=true end
  armor=type(vest)=="number" and vest or nil
  if A.elapsed>=nextScan then
   nextScan=A.elapsed+.2
   local x,y,z=coords(me)
   local seen={}
   if x then itemset(x,y,z,function(h)
    if h and h~=me and get("ENTITY::IS_ENTITY_A_PED","h->b",h)==true and get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true and A.canAttack(h) then
     seen[h]=suspects[h] or {}
    end
   end,{},25) end
   suspects=seen
  end
  if A.elapsed>=nextSample then
   nextSample=A.elapsed+.016
   for h,r in pairs(suspects) do
    if get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true then
     local kind=evidence(h,me)
     if kind then
      r.kind=kind;r.at=A.elapsed
      if (not r.lastOrder or A.elapsed-r.lastOrder>.45) and directed(h,me,kind) and A.canAttack(h) then
       local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
       if model then
        pending[h]={kind=kind=="shot" and "directed_shot" or "melee_action",expires=A.elapsed+7,model=model}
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
    if A.canAttack(source) then reason=threat(source);if reason then h=source;break end end
   end
  end
  local found=false
  local function remember(target,kind)
   found=true
   pending[target]={kind=kind,expires=A.elapsed+7,model=get("ENTITY::GET_ENTITY_MODEL","h->u64",target)}
  end
  if h then remember(h,reason) end
  if A.elapsed>=scanAt then
   scanAt=A.elapsed+.08
   scanCombat(me,function(candidate)
    local kind=threat(candidate)
    if kind then remember(candidate,kind) end
    return false
   end)
  end
  if not found then return end
  guardUntil=nil
  retry=0
  end
  detect()
  if not next(pending) or A.elapsed<retry then return end
  retry=A.elapsed+.18
  local counts={}
  for _,a in pairs(A.active) do
   if a.mode=="attack" and a.fight and a.fight.guard and a.enemy then
    counts[a.enemy]=(counts[a.enemy] or 0)+1
   end
  end
  for h,r in pairs(pending) do
   if A.elapsed>r.expires or not A.canAttack(h) or get("ENTITY::GET_ENTITY_MODEL","h->u64",h)~=r.model then
    pending[h]=nil
   elseif counts[h] then pending[h]=nil end
  end
  if not next(pending) then return end
  local function eligible(id,a)
   local p=findPet(id)
   if p and a.owner==me and not a.ride and not a.storyReturn and not a.recalling
     and not a.temporary and not a.cleanup and not a.verifying and not a.pauseAt and not A.fetching(id)
     and not A.blocked(p.species) and not A.waterOnly(p) and same(a.h,p.model) and dist(a.h,me)<=25
     and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false and A.visible(a.h) then
    return p
   end
  end
  local function send(id,a,p,h,r)
   local waiting=a.mode=="stay" or (a.fight and a.fight.resumeStay)
   local old=a.enemy
   if not startAttack(p,h,true) then return false end
   if old and counts[old] then counts[old]-=1 end
   counts[h]=(counts[h] or 0)+1
   a.fight.guard=true;a.fight.resumeStay=waiting
   trace("guard","pet="..id.." reason="..r.kind.." target="..tostring(h))
   return true
  end
  -- Assign an idle companion first, then split groups without taking the last defender.
  for h,r in pairs(pending) do
   local best,score=nil,math.huge
   for id,a in pairs(A.active) do
    local free=a.mode=="follow" or a.mode=="stay"
    if free or (a.mode=="attack" and a.fight and a.fight.guard and (counts[a.enemy] or 0)>1) then
     local p=eligible(id,a)
     if p then
      local cost=dist(a.h,h)+(free and 0 or 100)
      if cost<score then score=cost;best={id,a,p} end
     end
    end
   end
   if best and send(best[1],best[2],best[3],h,r) then pending[h]=nil end
  end
  -- Other idle pets assist on the nearest confirmed threat.
  for id,a in pairs(A.active) do
   if a.mode=="follow" or a.mode=="stay" then
    local p=eligible(id,a)
    if p then
     local nearest,gap=nil,math.huge
     for h,n in pairs(counts) do
      if n>0 and A.canAttack(h) then
       local d=dist(a.h,h)
       if d<gap then nearest=h;gap=d end
      end
     end
     if nearest then send(id,a,p,nearest,{kind="assist"}) end
    end
   end
  end
 end
end
