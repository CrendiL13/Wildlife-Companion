return function(A,C,V,cargo,player,lifecycle,same,get,trace,all,call,friendly,relation,park,missingHome,restoring,drop)
 function A.dismiss(p)
  if cargo[p.id] then return false,"unload_first" end
  local pending=A.pending[p.id]
  if pending then pending.cancel=true; A.status[p.id]="returning"; return true,"returning" end
  local a=A.active[p.id]
  if not a then return false,"not_active" end
  if a.ride then return false,a.ride.method=="carry" and "put_down_first" or "pet_in_car" end
  local me=player()
  if a.trick then A.stopTrick(a,"dismiss") end
  lifecycle(p.id,a,"dismiss_before",me)
  if a.baseHP then A.applyVitality(p,true) end
  if a.rescue or not A.waterOnly(p) then
   if a.cleanup or not same(a.h,p.model) or not me or a.h==me then return false,"cleanup" end
   local h=a.h
   local mission=get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)
   if a.temporary or (a.ambient and mission==true) then
    -- Never touch another script's animal or retain a distance lock on its profile.
    a.temporary=true;A.undoAdopt(p.id);trace("despawn","protected_release id="..p.id)
    return true,"protected_release"
   end
   local own=get("ENTITY::DOES_ENTITY_BELONG_TO_THIS_SCRIPT","h->b",h)
   if mission==nil then return false,"unavailable" end
   if own==nil then
    if not a.ambient then return false,"unavailable" end
    trace("despawn","ownership API unavailable id="..p.id)
   else
    if not all({"ENTITY::DELETE_ENTITY","ENTITY::SET_ENTITY_AS_MISSION_ENTITY"}) or
     get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true or get("PED::IS_PED_A_PLAYER","h->b",h)~=false then return false,"unavailable" end
    if a.ambient then
     if mission~=false or own~=false then return false,"unavailable" end
     call("ENTITY::SET_ENTITY_AS_MISSION_ENTITY","h,b,b->",h,true,false)
    elseif own~=true then return false,"unavailable" end
    if a.ambient and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)==false then
     trace("despawn","claim refused id="..p.id)
    else
    a.despawning=true;a.cleanup=true;A.status[p.id]="cleanup"
    trace("despawn","request id="..p.id.." model="..p.model)
    A.undoAdopt(p.id)
    return true,"returning"
    end
   end
  end
  if a.rescue then return false,"claim_refused" end
  if a.ambient and not a.temporary and (a.wasHostile or C.species[p.species].predator) then
   if not me or not same(a.h,p.model) or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)~=false then return false,"unavailable" end
   if not friendly(a.h,me) or not relation(a.h,me) then
    lifecycle(p.id,a,"dismiss_refused",me)
    return false,"recall_retry"
   end
   park(p.id,a,me);lifecycle(p.id,a,"home",me)
   return true,"home_guarded"
  end
  if a.ambient and same(a.h,p.model) then A.home[p.id]=a.h; missingHome[p.id]=nil end
  A.undoAdopt(p.id)
  if A.active[p.id] or restoring[a.h] then return false,"cleanup" end
  return true,"sent_home"
 end
 local names={
  alligator={"аллигатор", "Alligator", "Alligator", "短吻鳄"},
  cougar={"пума", "Cougar", "Puma", "美洲狮"},
  coyote={"койот", "Coyote", "Coyote", "郊狼"},
  boar={"кабан", "Boar", "Sanglier", "野猪"},
  deer={"олень", "Deer", "Cerf", "鹿"},
  fox={"лиса", "Fox", "Renard", "狐狸"},
  raccoon={"енот", "Raccoon", "Raton laveur", "浣熊"},
  rabbit={"кролик", "Rabbit", "Lapin", "兔子"},
  dog={"собака", "Dog", "Chien", "狗"},
  chicken={"курица", "Chicken", "Poule", "鸡"},
  turtle={"черепаха", "Turtle", "Tortue aquatique", "水龟"},
  tortoise={"сухопутная черепаха", "Tortoise", "Tortue terrestre", "陆龟"},
  snake={"змея", "Snake", "Serpent", "蛇"},
  monitor={"варан", "Monitor", "Varan", "巨蜥"},
  iguana={"игуана", "Iguana", "Iguane", "鬣蜥"},
  crocodile={"крокодил", "Crocodile", "Crocodile", "鳄鱼"},
  caiman={"кайман", "Caiman", "Caïman", "凯门鳄"},
  whale={"кит", "Whale", "Baleine", "鲸"},
  tiger={"тигр", "Tiger", "Tigre", "老虎"},
  squirrel={"белка", "Squirrel", "Écureuil", "松鼠"},
  skunk={"скунс", "Skunk", "Mouffette", "臭鼬"},
  sheep={"овца", "Sheep", "Mouton", "绵羊"},
  rat={"крыса", "Rat", "Rat", "大鼠"},
  pig={"свинья", "Pig", "Cochon", "猪"},
  otter={"выдра", "Otter", "Loutre", "水獭"},
  opossum={"опоссум", "Opossum", "Opossum", "负鼠"},
  nutria={"нутрия", "Nutria", "Ragondin", "海狸鼠"},
  muskrat={"ондатра", "Muskrat", "Rat musqué", "麝鼠"},
  mouse={"мышь", "Mouse", "Souris", "小鼠"},
  monkey={"обезьяна", "Monkey", "Singe", "猴子"},
  manatee={"ламантин", "Manatee", "Lamantin", "海牛"},
  macaque={"макака", "Macaque", "Macaque", "猕猴"},
  horse={"лошадь", "Horse", "Cheval", "马"},
  goat={"коза", "Goat", "Chèvre", "山羊"},
  dolphin={"дельфин", "Dolphin", "Dauphin", "海豚"},
  chimpanzee={"шимпанзе", "Chimpanzee", "Chimpanzé", "黑猩猩"},
  cattle={"корова", "Cattle", "Bovin", "牛"},
  bobcat={"рысь", "Bobcat", "Lynx roux", "短尾猫"},
  bear={"медведь", "Bear", "Ours", "熊"},
  bat={"летучая мышь", "Bat", "Chauve-souris", "蝙蝠"},
  armadillo={"броненосец", "Armadillo", "Tatou", "犰狳"},
  fly={"муха", "Fly", "Mouche", "苍蝇"},
  tarantula={"птицеед", "Tarantula", "Mygale", "捕鸟蛛"},
  lobster={"лангуст", "Lobster", "Homard", "龙虾"},
  crawfish={"рак", "Crawfish", "Écrevisse", "小龙虾"},
  crab={"краб", "Crab", "Crabe", "螃蟹"},
  toad={"жаба", "Toad", "Crapaud", "蟾蜍"},
  frog={"лягушка", "Frog", "Grenouille", "青蛙"},
  cat={"кошка", "Cat", "Chat", "猫"},
 }

 local tracked,queue,injuries={},{},{}
 local nextToast,retry=0,0
 function A.checkRescue(p,a,me,dead)
  if not a.rescue then
   if not me or a.h==me or a.model~=p.model then return false end
   if not dead and A.elapsed<(a.checkHPAt or 0) then return false end
   a.checkHPAt=A.elapsed+.1
   local hp=get("ENTITY::GET_ENTITY_HEALTH","h->i32",a.h)
   local max=get("ENTITY::GET_ENTITY_MAX_HEALTH","h,b->i32",a.h,false)
   if not dead and (type(hp)~="number" or type(max)~="number" or max<1 or max>65535 or hp*20>max) then return false end
   if not same(a.h,p.model) or get("PED::IS_PED_A_PLAYER","h->b",a.h)~=false or get("ENTITY::GET_IS_ANIMAL","h->b",a.h)~=true then return false end
   tracked[p.id]=true
   a.rescue=true
   injuries[p.id]=dead and 1 or math.clamp(math.floor(100*hp/max+.5),1,5)
   trace("rescue","id="..p.id.." hp="..tostring(hp).." max="..tostring(max).." dead="..tostring(dead))
  end
  if dead and injuries[p.id]~=1 and not a.fatalSaved then injuries[p.id]=1 end
  if dead then a.fatalSaved=true end
  if A.elapsed<(a.retryRescue or 0) then return true end
  a.retryRescue=A.elapsed+.25
  if a.ride and not A.releaseAttachedRide(a,true,"cleanup") then return true end
  if cargo[p.id] and not drop(p.id) then return true end
  local ok,reason=A.dismiss(p)
  if not ok and not a.rescueLogged then trace("rescue","retry id="..p.id.." "..tostring(reason));a.rescueLogged=true end
  return true
 end
 function A.finishReturns(s,M,commit)
  if next(injuries) and not s.journal and A.elapsed>=retry then
   local n=M.copy(s)
   for id,value in pairs(injuries) do
    local p=M.pet(n,id)
    if p then p.condition=value end
   end
   if commit(n) then injuries={} else retry=A.elapsed+1 end
  end
  for id in pairs(tracked) do
   if not A.active[id] then
    local p=M.pet(s,id)
    if p and A.status[id]=="home" then
     local i=({ru=1,en=2,fr=3,zh=4})[s.lang] or 2
     local kind=names[p.species] and names[p.species][i] or p.species
     local tail=({" отправился домой."," went home."," est de retour à la maison.","已回家。"})[i]
     table.insert(queue,p.name.." ("..kind..")"..tail)
    end
    tracked[id]=nil
   end
  end
  for id in pairs(A.active) do tracked[id]=true end
  if #queue>0 and A.elapsed>=nextToast and V.gameui and V.gameui.notice then
   pcall(V.gameui.notice,"toast","Wildlife",table.remove(queue,1),nil,3)
   nextToast=A.elapsed+3
  end
 end
 function A.needsCare(p)
  if not injuries[p.id] and (p.condition or 100)>5 then return false end
  if V.gameui and V.gameui.notice then
   local msg=({ru="Сначала вылечи питомца",fr="Soigne ton animal avant de le rappeler",zh="请先治疗宠物"})[A.lang] or "Heal your pet first"
   pcall(V.gameui.notice,"toast","Wildlife",msg.." · "..p.name,nil,3)
  end
  return true
 end
end
