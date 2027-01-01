-- Synthetic same-model animals, including two looks with one outfit hash.
local V={mm3_64=function(x)return x end}
local M=makeCore(C,V.mm3_64)
local A={active={},elapsed=0}
local N={available=function()return true end,handle_valid=function(x)return x~=nil end}
local function same(h,m)return h=="animal" and m=="crm_tiger_bengal_m_00" end
local function trace()end
local function all()return true end
local function has()return true end
local white="0xF1234567ABCDEF01"
local orange="0x0123000000001234"
local actual=white
local collections,requests,applied=0,0,0
local inserted,refuse,ready
ready=true
local function get(name,sig,x,y)
 if name=="ENTITY::GET_IS_ANIMAL" or name=="MISC::_COPY_PED_OUTFIT_TO_COLLECTION" or name=="VISE::_LOAD_OUTFIT_COLLECTION" then return true end
 if name=="ENTITY::IS_ENTITY_DEAD" then return false end
 if name=="PED::_GET_EQUIPPED_OUTFIT_FOR_PED" then return 4123456789 end
 if name=="MISC::_REQUEST_OUTFIT_COLLECTION" then collections+=1;return 0 end
 if name=="MISC::_RELEASE_OUTFIT_COLLECTION" then collections-=1;return end
 if name=="VISE::_GET_OUTFIT_COLLECTION_ITEM" then if y==0 then return actual end;return nil end
 if name=="VISE::_REQUEST_MODEL_OUTFIT" then assert(y==4123456789);requests+=1;return "preload" end
 if name=="MISC::_RELEASE_OUTFIT_REQUEST" then requests-=1;return end
 if name=="MISC::_INSERT_OUTFIT_COLLECTION_ITEM" then inserted=y;return true end
 if name=="MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION" then return "look" end
 if name=="MISC::_HAS_OUTFIT_REQUEST_LOADED" then return ready end
 if name=="INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED" then
  assert(x=="animal" and y=="look")
  applied+=1
  if not refuse then actual=inserted end
  return not refuse
 end
 error(name)
end
local function call(...)return true,get(...) end
local function bindCoats()
-- INSERT_COATS
end
bindCoats()
local s=M.new()
local p=M.add(s,"tiger","crm_tiger_bengal_m_00")
assert(M.valid(s))
A.captureCoat(p,"animal")
assert(M.valid(s) and p.coat.parts[1]==white and p.originalCoat~=p.coat)
assert(not M.validCoat(p.coat,"other") and not M.validCoat({model=p.model,parts={"bad"}},p.model))
local function tick(n)
 for i=1,n do A.elapsed+=.25;A.updateCoats(function(id)return M.pet(s,id) end) end
end
local function summon()
 A.active[p.id]={h="animal",model=p.model}
 tick(22)
 assert(collections==0 and requests==0)
 return A.active[p.id].coatStatus
end
assert(summon()=="matched" and applied==0)
A.active={};tick(1)
s=M.copy(s);p=s.pets[1];actual=orange
assert(summon()=="matched" and actual==white and applied==1)
p.coat={model=p.model,hash=4123456789,parts={orange}}
tick(22)
assert(actual==orange and p.originalCoat.parts[1]==white and applied==2)
refuse=true;actual=white
assert(summon()=="unverified" and p.coat.parts[1]==orange)
ready=false
A.active[p.id]={h="animal",model=p.model}
tick(4);assert(requests==1)
A.active={};tick(1)
assert(collections==0 and requests==0)
print("PASS coat capture, recall, profile copy, change, refusal, cancellation and cleanup")

-- Native trial must match before charging, and ownership survives reload.
ready=true;refuse=false;actual=orange
p.coat=M.copy(p.originalCoat)
assert(summon()=="matched" and actual==white)
local charged=0
local function buy(source,slot)
 return A.shopCoat(s,{id=p.id,source=source,slot=slot},function(n,cost)
  assert(M.valid(n))
  charged+=cost;s=M.copy(n);p=s.pets[1];return true
 end)
end
local menu=A.coatMenu(p,s)
assert(menu.count==2 and menu.owned==1 and menu.cost==1000)
assert(not buy("nearby") and not buy("buy",2) and not buy("equip",2))
assert(buy("preview",2));tick(22)
assert(actual==orange and charged==0 and p.coat.parts[1]==white)
assert(not buy("current"))
tick(245);tick(22)
assert(actual==white and charged==0)
refuse=true
assert(buy("preview",2));tick(22)
assert(not buy("buy",2) and charged==0)
refuse=false
assert(buy("preview",2));tick(22)
assert(buy("buy",2) and charged==1000)
tick(22)
assert(A.coatMenu(p,s).owned==2 and p.coat.parts[1]==orange)
assert(not buy("buy",2))
assert(buy("equip",1));tick(22)
assert(actual==white)
assert(buy("equip",2));tick(22)
assert(actual==orange and charged==1000)
assert(A.coatMenu({id=88,species="chicken",model="chicken"},s).cost==50)
print("PASS coat shop ownership, preview, expiry, failure and pricing")
local previousGet,previousCall,previousSame=get,call,same
local spawned,released,removed=0,0,0
A.waterOnly=function()return false end
A.removeSpawn=function(h,m)
 assert(h=="sample" and m==p.model)
 removed+=1;return true
end
same=function(h,m)return h=="sample" or previousSame(h,m) end
get=function(name,...)
 if name=="VISE::_CREATE_PED_TRACKED" then spawned+=1;return spawned end
 return previousGet(name,...)
end
call=function(name,...)
 if name=="ENTITY::GET_ENTITY_COORDS" then return true,1,2,3 end
 if name=="VISE::_CREATE_RESULT" then return true,2,"sample" end
 if name=="VISE::_CREATE_RELEASE" then released+=1;return true end
 if name=="ENTITY::SET_ENTITY_VISIBLE" or name=="ENTITY::FREEZE_ENTITY_POSITION" then return true end
 if name=="VISE::_GET_OUTFIT_COLLECTION_ITEM" then
  local sig,h,i=...
  if i==0 then return true,"0x1234567890ABCDEF" end
  return true,nil
 end
 return previousCall(name,...)
end
-- Re-register to bind the simulated native wrappers.
bindCoats()
assert(buy("search"))
assert(not buy("search"))
tick(50)
assert(spawned==6 and removed==6 and released==6)
assert(A.coatMenu(p,s).count==3 and not A.coatMenu(p,s).searching)
assert(charged==1000)
print("PASS variant discovery, deduplication and cleanup")
