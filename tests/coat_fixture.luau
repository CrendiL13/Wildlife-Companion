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
-- INSERT_COATS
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
