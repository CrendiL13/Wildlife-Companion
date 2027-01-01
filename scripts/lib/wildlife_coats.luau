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
  local sample
  function A.stopCoats()
   sample(true)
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
  -- Model-specific observations. Only the pet's own wardrobe grants ownership.
  local prices={
   frog=50,toad=50,crab=75,crawfish=50,lobster=100,tarantula=125,fly=25,armadillo=175,bat=100,
   bear=850,bobcat=425,cattle=300,chimpanzee=525,dolphin=650,goat=150,horse=500,macaque=350,
   manatee=575,monkey=275,mouse=25,muskrat=100,nutria=125,opossum=150,otter=250,chicken=50,
   pig=175,rat=50,sheep=150,skunk=125,squirrel=75,tiger=1000,whale=1200,caiman=550,
   crocodile=800,iguana=200,monitor=300,snake=275,tortoise=175,turtle=150,cat=175,dog=250,
   rabbit=100,raccoon=200,fox=325,deer=375,boar=350,coyote=400,cougar=750,alligator=900
  }
  local library,preview={},{}
  local probe
  A.coatVersion=0
  local function index(list,v)
   if v then
    local key=A.coatKey(v)
    for i,c in ipairs(list) do if A.coatKey(c)==key then return i end end
   end
  end
  local function catalog(model)
   if not library[model] then
    local list={}
    library[model]=list
    if V.storage then
     local ok,old=pcall(V.storage.get,"wc_coats_"..model)
     if ok and type(old)=="table" then
      for _,v in ipairs(old) do
       if #list<24 and M.validCoat(v,model) and not index(list,v) then table.insert(list,v) end
      end
     end
    end
   end
   return library[model]
  end
  local function observe(v)
   if not v or not M.validCoat(v,v.model) then return end
   local list=catalog(v.model)
   if #list>=24 or index(list,v) then return end
   table.insert(list,M.copy(v))
   A.coatVersion+=1
   if V.storage then pcall(V.storage.set,"wc_coats_"..v.model,list) end
  end
  local function options(p,s)
   local list={}
   local function add(v)
    if v and not index(list,v) then table.insert(list,v) end
   end
   add(p.originalCoat)
   for _,v in ipairs(p.wardrobe or {}) do add(v) end
   add(p.coat)
   local owned=#list
   for _,q in ipairs(s.pets) do
    if q.model==p.model then add(q.originalCoat);add(q.coat) end
   end
   for _,v in ipairs(catalog(p.model)) do add(v) end
   return list,owned
  end
  local function price(p) return prices[p.species] or 200 end
  function A.coatMenu(p,s)
   if not p then return end
   local list,owned=options(p,s)
   local trial=preview[p.id]
   return {id=p.id,count=#list,owned=owned,current=index(list,p.coat),trial=trial and index(list,trial.v),
    cost=price(p),searching=probe~=nil}
  end
  local function reset(id)
   preview[id]=nil
   local a=A.active[id]
   if a then a.coatRef=nil;a.coatKey=nil;a.coatStatus="loading" end
   A.coatVersion+=1
  end
  local function search(p,a)
   if probe or not a or not same(a.h,p.model) then return false,"unavailable" end
   if A.waterOnly(p) then
    A.waterCoats(a,observe)
    return true,"coat_checked"
   end
   if not all({"VISE::_CREATE_PED_TRACKED","VISE::_CREATE_RESULT",
    "VISE::_CREATE_RELEASE","ENTITY::DELETE_ENTITY","ENTITY::FREEZE_ENTITY_POSITION","ENTITY::SET_ENTITY_VISIBLE"}) then return false,"unavailable" end
   local ok,x,y,z=call("ENTITY::GET_ENTITY_COORDS","h,b->v3",a.h,true)
   if not ok or not z then return false,"unavailable" end
   probe={model=p.model,actor=a,id=p.id,x=x,y=y,z=z-12,left=6,at=A.elapsed}
   A.coatVersion+=1
   return true,"coat_search"
  end
  sample=function(stop)
   local q=probe
   if not q or not stop and A.elapsed<q.at then return end
   q.at=A.elapsed+.2
   if stop or A.storyBusy or A.active[q.id]~=q.actor or q.actor.ride then q.left=0 end
   if q.request then
    local ok,state,h=call("VISE::_CREATE_RESULT","u32->i32,h",q.request)
    if not ok or state~=2 and state~=3 and state~=0 then
     if stop or A.elapsed>=q.limit then call("VISE::_CREATE_RELEASE","u32->",q.request);probe=nil;A.coatVersion+=1 end
     return
    end
    if state==2 and not same(h,q.model) and not stop and A.elapsed<q.limit then return end
    call("VISE::_CREATE_RELEASE","u32->",q.request);q.request=nil
    if state==2 and same(h,q.model) and h~=q.actor.h then
     q.h=h
     call("ENTITY::SET_ENTITY_VISIBLE","h,b->",h,false)
     call("ENTITY::FREEZE_ENTITY_POSITION","h,b->",h,true)
     q.at=A.elapsed+.65
     if not stop then return end
    else q.left=0 end
   end
   if q.h then
    if not stop and not q.read and same(q.h,q.model) then observe(A.readCoat(q.h,q.model));q.read=true end
    if same(q.h,q.model) and not A.removeSpawn(q.h,q.model) then
     q.left=0;q.at=A.elapsed+1;return
    end
    q.h=nil;q.read=nil
   end
   if q.left<=0 then probe=nil;A.coatVersion+=1;return end
   q.left-=1
   local req=get("VISE::_CREATE_PED_TRACKED","u64,v3,f32->u32",V.mm3_64(q.model),q.x,q.y,q.z,0)
   if type(req)=="number" and req>0 then q.request=req;q.limit=A.elapsed+12
   else probe=nil;A.coatVersion+=1 end
  end
  function A.shopCoat(s,args,pay)
   local p=M.pet(s,args.id)
   if not p then return false,"no_pet" end
   local id,src=p.id,args.source
   local a=A.active[id]
   if A.storyBusy or A.calming or s.journal or a and (a.ride or a.cleanup or a.temporary or a.verifying) then return false,"unavailable" end
   if src=="cancel" and preview[id] then reset(id);return true,"coat_saved" end
   if a and a.coatStatus=="loading" then return false,"wait" end
   if src=="search" then return search(p,a) end
   local n=M.copy(s)
   local edit=M.pet(n,id)
   local list,owned=options(p,s)
   local cost,v=0,nil
   if src=="current" then
    if not a or preview[id] then return false,"unavailable" end
    v=A.readCoat(a.h,p.model)
    if not v then return false,"coat_missing" end
    if p.coat and not index({p.coat},v) then observe(v);return false,"coat_shop" end
   elseif src=="original" then v=p.originalCoat
   elseif type(args.slot)=="number" and list[args.slot] then
    v=list[args.slot]
    if args.slot>owned then
     if not p.coat or not a then return false,"coat_first" end
     if src=="preview" then
      reset(id);preview[id]={actor=a,v=v,untilTime=A.elapsed+60}
      return true,"coat_preview"
     end
     local t=preview[id]
     if src~="buy" or not t or t.actor~=a or A.elapsed>=t.untilTime or A.coatKey(t.v)~=A.coatKey(v)
       or a.coatStatus~="matched" or not matches(v,A.readCoat(a.h,p.model)) then return false,"coat_try" end
     cost=price(p)
    elseif src~="equip" then return false,"invalid" end
   end
   if not v or not M.validCoat(v,p.model) then return false,"coat_missing" end
   edit.originalCoat=edit.originalCoat or M.copy(p.coat or v)
   edit.wardrobe=edit.wardrobe or {}
   for _,look in ipairs({p.coat or v,v}) do
    if not index({edit.originalCoat},look) and not index(edit.wardrobe,look) then table.insert(edit.wardrobe,M.copy(look)) end
   end
   edit.coat=M.copy(v)
   local ok,why=pay(n,cost,"choose_coat")
   if not ok then return false,why end
   reset(id)
   return true,cost>0 and "coat_bought" or "coat_saved"
  end

  local function target(findPet,id)
   local p=findPet(id)
   local t=preview[id]
   if t then
    if not p or A.active[id]~=t.actor or t.actor.ride or t.actor.cleanup or A.storyBusy or A.elapsed>=t.untilTime then reset(id)
    else return {coat=t.v} end
   end
   return p
  end
  local function step(id,j)
   local a,v=j.actor,j.v
   if a.cleanup or a.temporary or a.ride or A.storyBusy or not same(a.h,v.model)
    or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::GET_IS_ANIMAL","h->b",a.h)~=true then return finish(id,"cancelled") end
   if A.elapsed>j.limit then return finish(id,"unverified") end
   j.at=A.elapsed+.15
   if j.phase=="start" then
    local before=A.readCoat(a.h,v.model)
    if before and not preview[id] then observe(before) end
    if matches(v,before) then return finish(id,"matched") end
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
   if probe then sample(false) end
   for id,t in pairs(preview) do if A.active[id]~=t.actor then reset(id) end end
   for id,j in pairs(jobs) do
    local p=target(findPet,id)
    if A.active[id]~=j.actor or not p or p.coat~=j.v and A.coatKey(p.coat)~=j.key then finish(id,"cancelled")
    elseif A.elapsed>=j.at then step(id,j) end
   end
   for id,a in pairs(A.active) do
    local p=target(findPet,id)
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
