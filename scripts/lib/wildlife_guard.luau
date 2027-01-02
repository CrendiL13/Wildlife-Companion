return function(A,N,player,get,has,dist,same,coords,itemset,scanCombat,startAttack,trace)
 -- Sample health every frame, but only query the damage source on a new loss.
 -- Do not clear the game's shared damage history or write player health.
 local scanAt=0
 local guardHero,guardHP,guardUntil,armor
 local suspects,nextScan,nextSample={},0,0
 local armorSupported=has("PED::GET_PED_ARMOUR")
 local function evidence(source,me)
  if get("PED::IS_PED_SHOOTING","h->b",source)==true then return "shot" end
  if dist(source,me)<=4 and get("PED::IS_PED_IN_MELEE_COMBAT","h->b",source)==true
   and get("PED::GET_MELEE_TARGET_FOR_PED","h->h",source)==me then return "strike" end
 end
 function A.guardOwner(findPet)
  if A.storyBusy or not next(A.active) or not N.available() then guardHero=nil;guardHP=nil;guardUntil=nil;armor=nil;return end
  local me=player()
  local hp=me and get("ENTITY::GET_ENTITY_HEALTH","h->i32",me)
  local loss=me and me==guardHero and type(hp)=="number" and hp>0 and guardHP and hp<guardHP
  if not me then guardHero=nil;guardUntil=nil;return end
  if me~=guardHero then guardUntil=nil;armor=nil;suspects={};nextScan=0;nextSample=0 end
  local vest=armorSupported and get("PED::GET_PED_ARMOUR","h->i32",me)
  if type(vest)=="number" and armor and vest<armor then loss=true end
  armor=type(vest)=="number" and vest or nil
  if A.elapsed>=nextScan then
   nextScan=A.elapsed+.4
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
   nextSample=A.elapsed+.04
   for h,r in pairs(suspects) do
    if get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true then
     local kind=evidence(h,me)
     if kind then r.kind=kind;r.at=A.elapsed end
    end
   end
  end
  guardHero=me;guardHP=type(hp)=="number" and hp or nil
  if loss then guardUntil=A.elapsed+.6;scanAt=0 end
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
  if not h and A.elapsed>=scanAt then
   scanAt=A.elapsed+.08
   h=scanCombat(me,function(candidate)
    reason=threat(candidate)
    return reason
   end)
  end
  if not h then return end
  local sent=false
  for id,a in pairs(A.active) do
   local p=findPet(id)
   if p and (a.mode=="follow" or a.mode=="stay") and a.owner==me and not a.ride and not a.storyReturn and not a.recalling
     and not a.temporary and not a.cleanup and not a.verifying and not a.pauseAt and not A.fetching(id)
     and not A.blocked(p.species) and not A.waterOnly(p) and same(a.h,p.model) and dist(a.h,me)<=25
     and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false and A.visible(a.h) then
    local waiting=a.mode=="stay"
    local ok=startAttack(p,h,true)
    if ok then
     sent=true
     a.fight.guard=true;a.fight.resumeStay=waiting
     trace("guard","pet="..id.." reason="..reason)
    end
   end
  end
  if sent then guardUntil=nil end
 end
end
