 -- Persist model-specific outfit hashes and exact packed kit/variant pairs.
 -- Handles are valid only for this session and never enter storage.
return function(A,M,V,N,all,has,call,get,same,trace)
  local jobs={}
  local function valid(h) return type(h)=="string" and N.handle_valid(h) end
  local function readParts(h)
   if not all({"MISC::_REQUEST_OUTFIT_COLLECTION","MISC::_COPY_PED_OUTFIT_TO_COLLECTION",
    "VISE::_GET_OUTFIT_COLLECTION_ITEM","MISC::_RELEASE_OUTFIT_COLLECTION"}) then return end
   local c=get("MISC::_REQUEST_OUTFIT_COLLECTION","->i32")
   if type(c)~="number" or c<0 then return end
   local list={}
   if get("MISC::_COPY_PED_OUTFIT_TO_COLLECTION","h,i32->b",h,c)==true then
    for i=0,64 do
     local ok,v=call("VISE::_GET_OUTFIT_COLLECTION_ITEM","i32,i32->u64",c,i)
     if not ok then list={};break end
     if v==nil or v==0 or type(v)=="string" and v:match("^0[xX]0+$") then break end
     if i==64 or type(v)~="string" or #v~=18 or not v:match("^0[xX]%x+$") then list={};break end
     list[#list+1]="0x"..v:sub(3):upper()
    end
   end
   call("MISC::_RELEASE_OUTFIT_COLLECTION","i32->",c)
   if #list>0 then return list end
  end
  function A.readCoat(h,model)
   if not same(h,model) or get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then return end
   local hash=has("PED::_GET_EQUIPPED_OUTFIT_FOR_PED") and get("PED::_GET_EQUIPPED_OUTFIT_FOR_PED","h->u32",h)
   if type(hash)~="number" or hash<=0 or hash>=4294967295 then hash=nil end
   local parts=readParts(h)
   if hash or parts then return {model=model,hash=hash,parts=parts} end
  end
  function A.coatKey(v)
   if not v then return "-" end
   local sorted=M.copy(v.parts or {})
   table.sort(sorted)
   return tostring(v.hash or 0).."/"..table.concat(sorted,",")
  end
  function A.captureCoat(p,h)
   local v=A.readCoat(h,p.model)
   trace("coat","capture id="..p.id.." model="..p.model.." data="..A.coatKey(v))
   if v and M.validCoat(v,p.model) then p.coat=v;p.originalCoat=M.copy(v) end
  end
  local function finish(id,why)
   local j=jobs[id]
   if not j then return end
   if j.collection then call("MISC::_RELEASE_OUTFIT_COLLECTION","i32->",j.collection) end
   if j.request then call("MISC::_RELEASE_OUTFIT_REQUEST","h->",j.request) end
   jobs[id]=nil
   if A.active[id]==j.actor then
    j.actor.coatStatus=why
    if why=="cancelled" and (j.actor.ride or A.storyBusy) then j.actor.coatRef=nil;j.actor.coatKey=nil end
   end
   trace("coat","id="..id.." result="..why)
  end
  function A.stopCoats()
   for id in pairs(jobs) do finish(id,"cancelled") end
  end
  local function loadParts(j)
   if not j.v.parts or not all({"MISC::_REQUEST_OUTFIT_COLLECTION","MISC::_INSERT_OUTFIT_COLLECTION_ITEM",
    "VISE::_LOAD_OUTFIT_COLLECTION","MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION","MISC::_RELEASE_OUTFIT_COLLECTION"}) then return false end
   local c=get("MISC::_REQUEST_OUTFIT_COLLECTION","->i32")
   if type(c)~="number" or c<0 then return false end
   j.collection=c
   for _,v in ipairs(j.v.parts) do
    if get("MISC::_INSERT_OUTFIT_COLLECTION_ITEM","i32,u64->b",c,v)~=true then return false end
   end
   return get("VISE::_LOAD_OUTFIT_COLLECTION","i32->b",c)==true
  end
  local function matches(v,now)
   if not now then return false end
   if v.parts then
    return now.parts and A.coatKey({parts=v.parts})==A.coatKey({parts=now.parts}) and (not v.hash or v.hash==now.hash)
   end
   return v.hash==now.hash
  end
  local function step(id,j)
   local a,v=j.actor,j.v
   if a.cleanup or a.temporary or a.ride or A.storyBusy or not same(a.h,v.model)
    or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::GET_IS_ANIMAL","h->b",a.h)~=true then return finish(id,"cancelled") end
   if A.elapsed>j.limit then return finish(id,"unverified") end
   j.at=A.elapsed+.15
   if j.phase=="start" then
    if matches(v,A.readCoat(a.h,v.model)) then return finish(id,"matched") end
    if not all({"MISC::_HAS_OUTFIT_REQUEST_LOADED","INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED"}) then return finish(id,"unsupported") end
    if v.hash and all({"VISE::_REQUEST_MODEL_OUTFIT","MISC::_RELEASE_OUTFIT_REQUEST"}) then
     local req=get("VISE::_REQUEST_MODEL_OUTFIT","u64,u32->h",V.mm3_64(v.model),v.hash)
     if valid(req) then j.request=req;j.wait=A.elapsed+3 end
    end
    j.phase="load"
   end
   if j.phase=="load" then
    if j.request and get("MISC::_HAS_OUTFIT_REQUEST_LOADED","h->b",j.request)~=true and A.elapsed<j.wait then return end
    j.phase="apply"
    if loadParts(j) then j.wait=A.elapsed+3;return end
    j.modelOnly=true
   end
   if j.phase=="apply" then
    local req=j.modelOnly and j.request or nil
    if not j.modelOnly then
     req=get("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION","i32->h",j.collection)
     if not valid(req) or get("MISC::_HAS_OUTFIT_REQUEST_LOADED","h->b",req)~=true then
      if A.elapsed<j.wait then return end
      req=j.request
     end
    end
    if not valid(req) or get("MISC::_HAS_OUTFIT_REQUEST_LOADED","h->b",req)~=true then return finish(id,"unsupported") end
    local ok=get("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED","h,h,b->b",a.h,req,false)
    trace("coat","apply id="..id.." model="..v.model.." accepted="..tostring(ok))
    j.phase="verify";j.at=A.elapsed+.8
    return
   end
   if j.phase=="verify" then
    local now=A.readCoat(a.h,v.model)
    if matches(v,now) then return finish(id,"matched") end
    j.checks+=1;j.at=A.elapsed+.65
    if j.checks>=3 then
     trace("coat","mismatch id="..id.." expected="..A.coatKey(v).." actual="..A.coatKey(now))
     finish(id,"unverified")
    end
   end
  end
  function A.updateCoats(findPet)
   if not N.available() then return end
   for id,j in pairs(jobs) do
    local p=findPet(id)
    if A.active[id]~=j.actor or not p or p.coat~=j.v and A.coatKey(p.coat)~=j.key then finish(id,"cancelled")
    elseif A.elapsed>=j.at then step(id,j) end
   end
   for id,a in pairs(A.active) do
    local p=findPet(id)
    if p and p.coat and not jobs[id] and not a.temporary and not a.cleanup and not a.ride and not A.storyBusy and a.coatRef~=p.coat then
     local key=A.coatKey(p.coat)
     a.coatRef=p.coat
     if key~=a.coatKey then
      a.coatKey=key;a.coatStatus="loading"
      jobs[id]={actor=a,v=p.coat,key=key,phase="start",at=A.elapsed+.4,limit=A.elapsed+10,checks=0}
     end
    end
   end
  end
 end
