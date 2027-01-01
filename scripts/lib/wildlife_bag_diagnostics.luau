-- Opt-in, read-only sampling of the base game's handover. No storage or
-- inventory writes. Record layouts: ACDevkit/Kerosene src/inventory.cpp.
local function startBagDiagnostics(V)
 local prefix = "[WildlifeBag056] "
 local snapshot, sequence = nil, 0
 local resolved = {}
 local slots = {"human_right_hand", "human_left_hand", "human_duffle_back"}
 local characters = {"player_jason", "player_lucia"}
 local maxRecords, maxDepth, recordsPerTick = 160, 5, 6
 local function read(name, signature, ...)
  if resolved[name] == nil then
   local ok, value = pcall(V.native.resolve, name)
   resolved[name] = ok and value ~= nil and value ~= false and value ~= 0
  end
  if not resolved[name] then return nil end
  local ok, value = pcall(V.native.call, name, signature, ...)
  if ok then return value end
 end
 local function hex(value)
  if type(value) == "number" then return string.format("%08X", value % 4294967296) end
  return tostring(value or "unavailable")
 end
 local function bytes(value)
  return (value:gsub(".", function(byte) return string.format("%02X", string.byte(byte)) end))
 end
 local function validEntity(handle)
  return type(handle) == "string" and V.native.handle_valid(handle)
   and read("ENTITY::DOES_ENTITY_EXIST", "h->b", handle) == true
 end
 local function inventoryId(id)
  return type(id) == "number" and id ~= -1
 end
 local function out(message)
  V.log(prefix .. "#" .. sequence .. " " .. message)
 end
 local function enqueue(message)
  table.insert(snapshot.lines, message)
 end
 local function guidBuffer(guid)
  local result = buffer.create(32)
  buffer.writestring(result, 0, guid)
  return result
 end
 local function addInventory(id, source)
  if not inventoryId(id) or snapshot.inventories[id] then return end
  snapshot.inventories[id] = true
  local root = buffer.create(32)
  local record = buffer.create(128)
  read("INVENTORY::_INVENTORY_GET_CHARACTER_ROOT_GUID", "i32,buf->", id, root)
  local guid = buffer.readstring(root, 0, 16)
  if guid == string.rep("\0", 16)
   or read("INVENTORY::INVENTORY_GET_INVENTORY_ITEM", "i32,buf,buf,b->b", id, root, record, false) ~= true then
   enqueue("inventory=" .. id .. " source=" .. source .. " root=unavailable")
   return
  end
  local count = buffer.readu32(record, 0x38)
  enqueue(string.format("inventory=%d source=%s root=%s item=%s children=%d", id, source, bytes(guid), hex(buffer.readu32(record, 0x10)), count))
  if count > 0 then table.insert(snapshot.walk, {id=id, guid=guid, count=count, index=0, depth=1}) end
 end
 local function captureCarrier(label, ped)
  if not validEntity(ped) then enqueue(label .. " ped=unavailable"); return end
  local inv = read("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED", "h->i32", ped)
  enqueue(string.format("%s ped=%s model=%s inventory=%s", label, bytes(ped), hex(read("ENTITY::GET_ENTITY_MODEL", "h->u64", ped)), tostring(inv)))
  for _, slot in ipairs(slots) do
   local h = read("ENTITY::_GET_ENTITY_ATTACHED_AT_SLOT", "h,u32->h", ped, V.joaat(slot))
   if validEntity(h) then
    local object = read("ENTITY::IS_ENTITY_AN_OBJECT", "h->b", h) == true
    local bagInv = object and read("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_OBJECT", "h->i32", h) or nil
    local cash = object and read("ENTITY::_GET_LEFTOVER_LOOT_CASH_AMOUNT", "h->i32", h) or nil
    enqueue(string.format("%s slot=%s entity=%s model=%s carryState=%s carryType=%s objectInventory=%s lootCashField=%s", label, slot, bytes(h),
     hex(read("ENTITY::GET_ENTITY_MODEL", "h->u64", h)), hex(read("ENTITY::GET_CARRIABLE_ENTITY_STATE", "h->u32", h)),
     tostring(read("ENTITY::_GET_CARRIABLE_ENTITY_CARRY_TYPE", "h->i32", h)), tostring(bagInv), tostring(cash)))
    addInventory(bagInv, label .. "/" .. slot)
   else
    local status = if h == nil then "unavailable" elseif V.native.handle_valid(h) then "not-resolved" else "empty"
    enqueue(label .. " slot=" .. slot .. " " .. status)
   end
  end
  return inv
 end
 local function saveGeneration()
  if not V.gameui or not V.gameui.save_get then return nil end
  local ok, generation = pcall(V.gameui.save_get, "wildlife_bag_diagnostic")
  if ok and type(generation) == "number" then return generation end
 end
 local function begin()
  sequence += 1
  snapshot = {lines={}, inventories={}, walk={}, cursor=1, records=0, unreadable=0, depthLimited=false}
  local index = read("PLAYER::GET_PLAYER_INDEX", "->i32")
  local lead = type(index) == "number" and read("PLAYER::_GET_PLAYER_CHARACTER_HASH", "i32->u32", index) or nil
  local partner = read("PLAYER::_GET_PARTNER_PLAYER_CHARACTER_HASH", "->u32")
  local gen = saveGeneration()
  snapshot.generation = gen
  out(string.format("BEGIN build=1.0.2.1 saveGeneration=%s playerCharacter=%s partnerCharacter=%s", tostring(gen), hex(lead), hex(partner)))
  for _, name in ipairs(characters) do
   local inv = read("INVENTORY::_INVENTORY_GET_INVENTORY_OF_CHARACTER", "u32->i32", V.joaat(name))
   enqueue(name .. " characterInventory=" .. tostring(inv))
   snapshot[name] = inv
  end
  local playerInv = captureCarrier("player", read("PLAYER::PLAYER_PED_ID", "->h"))
  local partnerInv = captureCarrier("partner", read("PLAYER::_GET_PARTNER_PED", "->h"))
  addInventory(playerInv, "player")
  addInventory(partnerInv, "partner")
  for _, name in ipairs(characters) do addInventory(snapshot[name], name) end
 end
 local skippedBranches = {[0x350BCC77]=true, [0x7A2BBA25]=true} -- wardrobe, weapon locker
 local function sampleRecord(node)
  local record = buffer.create(128)
  local readOk = read("INVENTORY::_INVENTORY_GET_INVENTORY_ITEM_CHILD", "i32,buf,i32,buf->b", node.id, guidBuffer(node.guid), node.index, record)
  node.index += 1
  snapshot.records += 1
  if readOk ~= true then snapshot.unreadable += 1; return end
  local guid = buffer.readstring(record, 0, 16)
  local item, slot, count = buffer.readu32(record, 0x10), buffer.readu32(record, 0x24), buffer.readu32(record, 0x38)
  local quantity = read("INVENTORY::_INVENTORY_GET_ITEM_QUANTITY_WITH_GUID", "i32,buf,b->i64", node.id, guidBuffer(guid), false)
  out(string.format("item inventory=%d parent=%s guid=%s type=%s slot=%s qty=%s children=%d", node.id, bytes(node.guid), bytes(guid), hex(item), hex(slot), tostring(quantity), count))
  if count == 0 then return end
  if skippedBranches[item] or node.depth >= maxDepth then snapshot.depthLimited = true; return end
  table.insert(snapshot.walk, {id=node.id, guid=guid, index=0, count=count, depth=node.depth+1})
 end
 V.on_tick(function()
  if not V.native.available() then return end
  if not snapshot then
   if V.input.is_down(0x11) and V.input.just_pressed("F6") then begin() end
   return
  end
  local gen = saveGeneration()
  if gen ~= snapshot.generation then out("ABORT save generation changed"); snapshot=nil; return end
  for _ = 1, recordsPerTick do
   local message = table.remove(snapshot.lines, 1)
   if message then out(message)
   else
    local node = snapshot.walk[snapshot.cursor]
    while node and node.index >= node.count do snapshot.cursor += 1; node=snapshot.walk[snapshot.cursor] end
    if not node or snapshot.records >= maxRecords then
     out(string.format("END records=%d unreadable=%d truncated=%s branchesSkipped=%s", snapshot.records, snapshot.unreadable, tostring(node~=nil), tostring(snapshot.depthLimited)))
     snapshot=nil
     return
    end
    sampleRecord(node)
   end
  end
 end)
 V.log(prefix .. "Ready: Ctrl+F6 captures one snapshot; wait for END before changing inventory.")
end
return startBagDiagnostics
