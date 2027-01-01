-- Wildlife Companion 1.0.2e | original game logic; phone-kit dependency
local C = (function()
return {
   maxPets=20, maxActive=3, maxLevel=5, tameRadius=8, retrySeconds=8, nameDistance=25, worldDotDistance=5, dogReactionSeconds=3,
  -- Keep dangerous species disabled until the friendly AI is verified in this runner.
  allowPredators=false, spawnTimeout=12, minimumReady=12,
  species={
    frog={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"cra_frog_bullamerican_m_00","cra_frog_bullcssmmghh_m_00","cra_frog_leopardsouthern_m_00","cra_frog_pig_m_00","cra_frog_treegreenamerican_m_00"}},
    toad={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"cra_toad_cane_m_00","cra_toad_southern_m_00"}},
    crab={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crc_crab_landblue_m_00","crc_crab_landcuban_m_00","crc_crab_secrearo_m_00","crc_crab_stoneflorida_m_00"}},
    crawfish={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crc_crawfish_louisiana_m_00"}},
    lobster={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crc_lobster_spinycaribbean_m_00"}},
    tarantula={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"cri_chase_tarantula_redknee_m_00"}},
    fly={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"cri_fly_blow_m_00"}},
    armadillo={chance=.50,lo=600,hi=1200,bag=1,predator=false,models={"crm_armadillo_ninebanded_m_00"}},
    bat={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_bat_brownbig_m_00"}},
    bear={chance=.12,lo=3000,hi=6000,bag=2,predator=true,models={"crm_bear_blackamerican_m_00","crm_bear_legendary_m_00","crm_bear_polar_f_00","crm_bear_polar_m_00"}},
    bobcat={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crm_bobcat_florida_m_00","crm_bobcat_rareblack_m_00"}},
    cattle={chance=.50,lo=600,hi=1200,bag=3,predator=false,models={"crm_cattle_holstein_f_00","crm_cattle_holstein_m_00","crm_cattle_runaway_f_00","crm_cattle_ufoabduction_f_00"}},
    chimpanzee={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crm_chimpanzee_m_00","crm_chimpanzee_western_m_00","crm_chimpanzee_western_m_01","crm_chimpanzee_western_m_02"}},
    dolphin={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_dolphin_bottlenosecommon_m_00","crm_dolphin_shortbeakedcommon_m_00"}},
    goat={chance=.50,lo=600,hi=1200,bag=2,predator=false,models={"crm_goat_alpine_f_00","crm_goat_alpine_m_00","crm_goat_dtchdt_m_00"}},
    horse={chance=.50,lo=600,hi=1200,bag=3,predator=false,models={"crm_horse_generic_m_00","crm_horse_m_00","crm_horse_quarter_m_00"}},
    macaque={chance=.50,lo=600,hi=1200,bag=1,predator=false,models={"crm_macaque_rhesus_m_00"}},
    manatee={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_manatee_florida_m_00","crm_manatee_formaldehyde_m_00"}},
    monkey={chance=.50,lo=600,hi=1200,bag=1,predator=false,models={"crm_monkey_capuchinwhiteheaded_m_00"}},
    mouse={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_mouse_house_m_00"}},
    muskrat={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_muskrat_roundtailed_m_00"}},
    nutria={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_nutria_m_00"}},
    opossum={chance=.50,lo=600,hi=1200,bag=1,predator=false,models={"crm_opossum_virginia_f_00","crm_opossum_virginia_m_00"}},
    otter={chance=.50,lo=600,hi=1200,bag=1,predator=false,models={"crm_otter_riveramericannorth_m_00"}},
    chicken={chance=.50,lo=600,hi=1200,bag=0,models={"crb_chicken_cubalaya_f_00","crb_chicken_cubalaya_m_00","crb_chicken_leghorn_f_00","crb_chicken_leghorn_m_00"}},
    pig={chance=.50,lo=600,hi=1200,bag=2,predator=false,models={"crm_pig_yorkshireamerican_m_00"}},
    rat={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_rat_brown_m_00"}},
    sheep={chance=.50,lo=600,hi=1200,bag=2,predator=false,models={"crm_sheep_coastgulf_f_00","crm_sheep_coastgulf_m_00"}},
    skunk={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_skunk_spottedeastern_m_00"}},
    squirrel={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_squirrel_grayeastern_m_00"}},
    tiger={chance=.12,lo=3000,hi=6000,bag=2,predator=true,models={"crm_tiger_bengal_m_00"}},
    whale={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crm_whale_humpback_m_00","crm_whale_humpback_m_01","crm_whale_humpback_m_02","crm_whale_orca_m_00","crm_whale_orca_m_01","crm_whale_sperm_m_00"}},
    caiman={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crr_caiman_spectacled_m_00"}},
    crocodile={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crr_crocodile_american_m_00","crr_crocodile_american_m_01","crr_crocodile_american_m_02","crr_crocodile_legendary_m_00","crr_crocodile_mutated_m_00"}},
    iguana={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crr_iguana_green_m_00","crr_iguana_green_m_01","crr_iguana_green_m_02","crr_iguana_rareblue_m_00","crr_iguana_rarered_m_00"}},
    monitor={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crr_monitor_nile_m_00"}},
    snake={chance=.12,lo=3000,hi=6000,bag=0,predator=true,models={"crr_snake_coraleastern_m_00","crr_snake_corn_m_00","crr_snake_cottonmouthflorida_m_00","crr_snake_kingflorida_m_00","crr_snake_pythonburmese_m_00","crr_snake_pythonburmese_m_01","crr_snake_pythoninfluencer_m_00","crr_snake_rattlediamondbackeastern_m_00"}},
    tortoise={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crr_tortoise_bedazzled_m_00","crr_tortoise_gopher_m_00"}},
    turtle={chance=.50,lo=600,hi=1200,bag=0,predator=false,models={"crr_turtle_boxflorida_m_00","crr_turtle_seagreen_m_00","crr_turtle_snappingflorida_m_00","crr_turtle_softshellflorida_m_00"}},
    cat={chance=.85,lo=250,hi=450,bag=1,models={"crm_cat_domestic_m_00","crm_cat_feral_m_00","crm_cat_shorthairamerican_m_00"}},
    dog={chance=.75,lo=250,hi=500,bag=2,models={"crm_dog_retrieverlabradorstray_m_00","crm_dog_boxerstray_m_00","crm_dog_carolinastray_m_00","crm_dog_collieborderstray_m_00","crm_dog_retrieverlabrador_m_00","crm_dog_shepherdgerman_m_00","crm_dog_boxer_m_00","crm_dog_rottweilerstray_m_00","crm_dog_chihuahuastray_m_00","crm_dog_boxer_f_00","crm_dog_bulldogfrench_f_00","crm_dog_bulldogfrench_m_00","crm_dog_bulldogfrenchstray_m_00","crm_dog_carolina_m_00","crm_dog_carolinastray_f_00","crm_dog_catahoulacur_f_00","crm_dog_catahoulacur_m_00","crm_dog_catahoulacurstray_m_00","crm_dog_chihuahua_f_00","crm_dog_chihuahua_m_00","crm_dog_collieborder_f_00","crm_dog_collieborder_m_00","crm_dog_dachshund_m_00","crm_dog_foxhoundamerican_f_00","crm_dog_foxhoundamerican_m_00","crm_dog_foxhoundamericanstray_m_00","crm_dog_malinoisbelgian_f_00","crm_dog_malinoisbelgian_m_00","crm_dog_maltese_f_00","crm_dog_maltese_m_00","crm_dog_pinscherdoberman_f_00","crm_dog_pinscherdoberman_m_00","crm_dog_poodlestandard_f_00","crm_dog_poodlestandard_m_00","crm_dog_retrieverlabradorstray_f_00","crm_dog_rottweiler_f_00","crm_dog_rottweiler_m_00","crm_dog_shepherdaustralian_m_00","crm_dog_shepherdgerman_f_00","crm_dog_shepherdgermanstray_m_00","crm_dog_terrierbullpitamerican_f_00","crm_dog_terrierbullpitamerican_m_00","crm_dog_terrierbullpitamericanstray_m_00","crm_dog_terrieryorkshire_f_00","crm_dog_terrieryorkshire_m_00","crm_dog_terrieryorkshirestray_m_00"}},
    rabbit={chance=.65,lo=300,hi=600,bag=0,models={"crm_rabbit_cottontaileastern_m_00","crm_rabbit_marsh_m_00"}},
    raccoon={chance=.45,lo=750,hi=1500,bag=1,models={"crm_raccoon_northern_m_00","crm_raccoon_northern_f_00"}},
    fox={chance=.35,lo=1000,hi=2000,bag=1,models={"crm_fox_legendary_m_00","crm_fox_rareblack_m_00","crm_fox_raregolden_m_00","crm_fox_gray_m_00","crm_fox_redamerican_m_00"}},
    deer={chance=.30,lo=1500,hi=3000,bag=3,models={"crm_deer_agh_f_00","crm_deer_agh_m_00","crm_deer_aghlegendary_m_00","crm_deer_legendary_m_00","crm_deer_rarepileated_m_00","crm_deer_whitetailed_m_00","crm_deer_whitetailed_f_00"}},
    boar={chance=.25,lo=2500,hi=5000,bag=2,predator=true,models={"crm_boar_legendary_m_00","crm_boar_rarespotted_m_00","crm_boar_wild_m_00","crm_boar_wild_m_01"}},
    coyote={chance=.20,lo=3500,hi=7000,bag=2,predator=true,models={"crm_coyote_legendary_m_00","crm_coyote_m_00"}},
    cougar={chance=.05,lo=7500,hi=15000,bag=2,predator=true,models={"crm_panther_black_m_00","crm_panther_legendary_m_00","crm_panther_rareblacksouthern_m_00","crm_panther_florida_m_00","crm_panther_florida_f_00"}},
    alligator={chance=.03,lo=10000,hi=25000,bag=0,predator=true,models={"crr_alligator_legendary_m_00","crr_alligator_twohead_m_00","crr_alligator_american_m_00","crr_alligator_american_m_01","crr_alligator_american_m_02"}}
  },
  treats={ordinary={price=2,mul=1},premium={price=50,mul=1.5},elite={price=100,mul=2}},
  specialized={price=95,mul=2.2},
  bags={{price=120,capacity=4},{price=350,capacity=10},{price=900,capacity=20}},
  collarPrice=85, vetBase=150, carePrice=12,
  skills={"damage","speed","vitality"},
  temperaments={"calm","curious","loyal","shy"},
}

end)()
local makeCore = (function()
return function(C,modelHash)
 local M={colors={blue={92,190,255,1},red={255,83,83,1},yellow={255,220,65,1},white={255,255,255,1},purple={187,126,255,1}},carrierPrices={400,1200}}
 -- Stable eligibility even when the pet is home and its model is unloaded.
 local carriers={
  bear=true,bobcat=true,cattle=true,chimpanzee=true,goat=true,horse=true,
  pig=true,sheep=true,tiger=true,caiman=true,crocodile=true,monitor=true,
  fox=true,deer=true,boar=true,coyote=true,cougar=true,alligator=true
 }
 local largeCarriers={alligator=true,crocodile=true,bear=true,cattle=true,horse=true,deer=true,tiger=true,cougar=true}
 function M.bagLimit(p)
  if not M.carrierEligible(p) then return 0 end
  return largeCarriers[p.species] and 2 or 1
 end
 function M.carrierLevel(p)
  if not p.carrier then return 0 end
  return math.min(p.carrierDouble and 2 or 1,M.bagLimit(p))
 end
 local smallBreeds={"chihuahua","bulldogfrench","dachshund","maltese","terrieryorkshire"}
 function M.carrierEligible(p)
  if p.species=="dog" then
   for _,breed in ipairs(smallBreeds) do
    if string.find(p.model,breed,1,true) then return false end
   end
   return true
  end
  if p.species=="snake" then return string.find(p.model,"_python",1,true)~=nil end
  return carriers[p.species]==true
 end
 local function integer(x,min,max) return type(x)=="number" and x==math.floor(x) and x>=min and x<=max end
 function M.copy(t) if type(t)~="table" then return t end; local n={}; for k,v in pairs(t) do n[k]=M.copy(v) end; return n end
 function M.new() return {version=2,nextId=1,pets={},supplies={},spent=0,lang="en",revision=0,predatorTest=true} end
 function M.item(k)
  if C.treats[k] then return C.treats[k].price end
  if k=="care" then return C.carePrice end
  if type(k)=="string" and string.sub(k,1,5)=="spec:" and C.species[string.sub(k,6)] then return C.specialized.price end
 end
 function M.model(s,model)
  if not C.species[s] then return false end
  for _,v in ipairs(C.species[s].models) do if v==model then return true end end
  return false
 end
 function M.used(b) local n=0; for _,v in pairs(b.items) do n=n+v end; return n end
 function M.capacity(b) if b.size==0 then return 0 end; return C.bags[b.size].capacity end
 local xpThresholds={0,100,250,450,700}
 local xpCosts={100,150,200,250}
 local function skillXP(h,key)
  if h.curve and h.curve[key]~=nil then return h.curve[key] end
  local legacy=h[key] or 0
  local rank=math.floor(legacy/100)
  if rank>=4 then return xpThresholds[5] end
  return xpThresholds[rank+1]+math.floor((legacy%100)*xpCosts[rank+1]/100)
 end
 local function skillProgress(xp)
  for level=4,1,-1 do
   if xp>=xpThresholds[level+1] then return level,xp-xpThresholds[level+1] end
  end
  return 0,xp
 end
 local function validItems(inv)
  if type(inv)~="table" then return false end
  for k,v in pairs(inv) do if not M.item(k) or not integer(v,1,9999) then return false end end
  return true
 end
 local legacySkills={"trust","obedience","stamina","social","special"}
 function M.importTraining(p)
  local l=p.levels
  if type(l)~="table" or l.damage~=nil or l.speed~=nil or l.vitality~=nil then return end
  for _,k in ipairs(legacySkills) do
   if not integer(l[k],0,C.maxLevel) then return end
  end
  l.damage=math.max(l.obedience,l.special)
  l.speed=l.stamina
  l.vitality=math.max(l.trust,l.social)
 end
 function M.valid(s)
  if type(s)~="table" or s.version~=2 or not integer(s.nextId,1,1000000000) or not integer(s.revision,0,1000000000) or not integer(s.spent,0,1000000000000) or (s.lang~="ru" and s.lang~="en") or not validItems(s.supplies) or type(s.pets)~="table" or #s.pets>C.maxPets then return false end
  if s.preferredTreat~=nil and s.preferredTreat~="ordinary" and s.preferredTreat~="premium" and s.preferredTreat~="elite" then return false end
  if (s.nameColor~=nil and not M.colors[s.nameColor]) or (s.dotColor~=nil and not M.colors[s.dotColor]) then return false end
  if s.showMapDots~=nil and type(s.showMapDots)~="boolean" then return false end
  if s.showWorldDots~=nil and type(s.showWorldDots)~="boolean" then return false end
  if s.showNames~=nil and type(s.showNames)~="boolean" then return false end
  if s.socialEnabled~=nil and type(s.socialEnabled)~="boolean" then return false end
  if (s.predatorChoice~=nil and type(s.predatorChoice)~="boolean") or type(s.predatorTest)~="boolean" then return false end
  if s.dartCredits~=nil then
   if type(s.dartCredits)~="table" then return false end
   for k,v in pairs(s.dartCredits) do
    if type(k)~="string" or not integer(v,0,1000000000) then return false end
   end
  end
  if s.rifleLicenses~=nil then
   if type(s.rifleLicenses)~="table" then return false end
   for hero,paid in pairs(s.rifleLicenses) do
    if type(hero)~="string" or not string.match(hero,"^hero_[%w_]+$") or paid~=true then return false end
   end
  end
  if s.handlers~=nil then
   if type(s.handlers)~="table" then return false end
   for key,h in pairs(s.handlers) do
    if type(key)~="string" or type(h)~="table" or not integer(h.taming,0,400) or not integer(h.affinity,0,400) or (h.pack~=nil and not integer(h.pack,0,400)) then return false end
    if h.curve~=nil then
     if type(h.curve)~="table" then return false end
     for skill,xp in pairs(h.curve) do
      if (skill~="taming" and skill~="affinity" and skill~="pack") or not integer(xp,0,xpThresholds[5]) then return false end
     end
    end
   end
  end
  local seen={}
  for _,p in ipairs(s.pets) do
   if type(p)~="table" or not integer(p.bondExtra or 0,0,99) or not integer(p.homeWear or 0,0,999) then return false end
   if type(p)~="table" or (p.carrierDouble~=nil and (type(p.carrierDouble)~="boolean" or (p.carrierDouble and p.carrier~=true))) or (p.carrier~=nil and type(p.carrier)~="boolean") or (p.showCollar~=nil and type(p.showCollar)~="boolean") or not integer(p.id,1,s.nextId-1) or seen[p.id] or type(p.name)~="string" or #p.name<1 or #p.name>60 or string.find(p.name,"[%c]") or not string.find(p.name,"%S") or not M.model(p.species,p.model) or not integer(p.bond,0,100) or not integer(p.condition,0,100) or type(p.levels)~="table" or type(p.bag)~="table" or not integer(p.bag.size,0,C.species[p.species].bag) or not validItems(p.bag.items) or M.used(p.bag)>M.capacity(p.bag) or type(p.collar)~="boolean" then return false end
   if p.modelHash~=nil and p.modelHash~=modelHash(p.model) then return false end
   for _,k in ipairs(legacySkills) do if not integer(p.levels[k],0,C.maxLevel) then return false end end
   for _,k in ipairs(C.skills) do if not integer(p.levels[k],0,C.maxLevel) then return false end end
   local t=false; for _,v in ipairs(C.temperaments) do if v==p.temperament then t=true end end; if not t then return false end
   seen[p.id]=true
  end
  local entries=0
  for k in pairs(s.pets) do
   if not integer(k,1,#s.pets) or type(s.pets[k])~="table" or not seen[s.pets[k].id] then return false end
   entries+=1
  end
  if entries~=#s.pets then return false end
  if s.journal~=nil and (type(s.journal)~="table" or not integer(s.journal.cost,1,999999999) or not integer(s.journal.before,0,1000000000000) or type(s.journal.op)~="string") then return false end
  return true
 end
 function M.pet(s,id) for _,p in ipairs(s.pets) do if p.id==id then return p end end end
 function M.add(s,species,model)
  assert(M.model(species,model) and #s.pets<C.maxPets,"invalid pet")
  local id=s.nextId; s.nextId=id+1
  local p={id=id,name=species.." "..id,species=species,model=model,modelHash=modelHash(model),bond=10,condition=100,levels={},bag={size=0,items={}},collar=false,temperament=C.temperaments[(id-1)%#C.temperaments+1]}
  for _,k in ipairs(legacySkills) do p.levels[k]=0 end
  for _,k in ipairs(C.skills) do p.levels[k]=0 end
  s.pets[#s.pets+1]=p; return p
 end
 local trainingPrices={damage=150,speed=120,vitality=140}
 function M.cost(p,skill)
  local level=p.levels[skill]; if level==nil or level>=C.maxLevel then return nil end
  local base=trainingPrices[skill]
  if base then return base+75*level end
 end
 function M.progress(s,key)
  local h=key and s.handlers and s.handlers[key] or {}
  local t,tameXP=skillProgress(skillXP(h,"taming"))
  local a,friendXP=skillProgress(skillXP(h,"affinity"))
  local pack,packXP=skillProgress(skillXP(h,"pack"))
  return {rank=1+t+a+pack,pack=pack+1,packXP=packXP,limit=C.maxActive+pack,taming=1+t,affinity=1+a,tameXP=tameXP,friendXP=friendXP,
   xpCosts=xpCosts,bonus=3*t,gain=25*a,loss=10*a,available=key~=nil}
 end
 function M.earn(s,key,skill,xp)
  if not key then return end
  s.handlers=s.handlers or {}
  local h=s.handlers[key] or {taming=0,affinity=0}
  local total=math.min(xpThresholds[5],skillXP(h,skill)+xp)
  h.curve=h.curve or {}
  h.curve[skill]=total
  -- Mirror the level and relative progress for older 0.8.24 readers.
  local rank,progress=skillProgress(total)
  h[skill]=rank==4 and 400 or rank*100+math.floor(progress*100/xpCosts[rank+1])
  s.handlers[key]=h
 end
 function M.bondGain(s,p,key,points,xp)
  local total=(p.bondExtra or 0)+points*(100+M.progress(s,key).gain)
  p.bond=math.min(100,p.bond+math.floor(total/100))
  p.bondExtra=p.bond==100 and 0 or total%100
  if xp then M.earn(s,key,"affinity",xp) end
 end
 function M.homeDecay(p,loss)
  local wear=(p.homeWear or 0)+100-loss
  p.bond=math.max(0,p.bond-math.floor(wear/1000))
  p.homeWear=wear%1000
 end
 local minimumTreat={bear="elite",tiger="premium",alligator="elite",crocodile="elite",cougar="elite"}
 local treatRank={ordinary=1,premium=2,elite=3}
 function M.minimumTreat(species,model)
  if model and string.find(model,"legendary",1,true) then return "elite" end
  return minimumTreat[species] or "ordinary"
 end
 function M.acceptsTreat(species,item,model)
  return treatRank[item]~=nil and treatRank[item]>=treatRank[M.minimumTreat(species,model)]
 end
 function M.chance(species,item,bonus)
  local c=C.species[species]; if not c then return nil end
  local t=C.treats[item]
  if not t and item=="spec:"..species then t=C.specialized end
  if not t then return nil end
  return math.min(.95,c.chance*t.mul+(bonus or 0)/100)
 end
 local function change(inv,k,delta)
  local v=(inv[k] or 0)+delta; if v<0 or v>9999 then return false end
  inv[k]=v>0 and v or nil; return true
 end
 function M.take(inv,k) return change(inv,k,-1) end
 function M.buy(s,k,count)
  local price=M.item(k); if not price or not integer(count,1,20) or not change(s.supplies,k,count) then return nil end
  return price*count
 end
  function M.transfer(s,p,k,direction)
   if not M.item(k) then return false end
   local src,dst=s.supplies,p.bag.items
   if direction=="in" then
    if not M.carrierEligible(p) or M.used(p.bag)>=M.capacity(p.bag) then return false end
   elseif direction=="out" or direction=="legacy_out" then src,dst=dst,src
   else return false end
   if (src[k] or 0)<1 or (dst[k] or 0)>=9999 then return false end
   change(src,k,-1); change(dst,k,1); return true
 end
 function M.speed(p)
  local cap=M.capacity(p.bag); local load=cap>0 and M.used(p.bag)/cap or 0
  return math.max(.45,(1+.10*(p.levels.speed or p.levels.stamina))*(1-.32*load)*(0.65+.35*p.condition/100))
 end
 function M.apply(s,op,a,key)
  if op=="pet_color" then
   if (a.field~="nameColor" and a.field~="dotColor") or not M.colors[a.color] then return nil,"invalid" end
   s[a.field]=a.color
   return 0
  end
  if op=="marker_toggle" then
   if a.field~="showMapDots" and a.field~="showWorldDots" then return nil,"invalid" end
   if type(a.enabled)~="boolean" then return nil,"invalid" end
   s[a.field]=a.enabled
   return 0
  end
  if op=="names_toggle" then
   if type(a.enabled)~="boolean" then return nil,"invalid" end
   s.showNames=a.enabled;return 0
  end
  if op=="social_toggle" then
   if type(a.enabled)~="boolean" then return nil,"invalid" end
   s.socialEnabled=a.enabled;return 0
  end
  if op=="language" then if a.lang~="ru" and a.lang~="en" then return nil,"invalid" end; s.lang=a.lang; return 0 end
  if op=="predators" then if type(a.enabled)~="boolean" then return nil,"invalid" end; s.predatorTest=a.enabled; s.predatorChoice=true; return 0 end
  if op=="choose_treat" then
   if a.item~="ordinary" and a.item~="premium" and a.item~="elite" then return nil,"invalid" end
   s.preferredTreat=a.item
   return 0
  end
  if op=="buy" then return M.buy(s,a.item,a.count) or nil,"invalid" end
  if op=="upgrade" then
   local from=a.item=="premium" and "ordinary" or a.item=="elite" and "premium" or type(a.item)=="string" and string.sub(a.item,1,5)=="spec:" and M.item(a.item) and "elite" or nil
   if not from then return nil,"invalid" end
   if (s.supplies[from] or 0)<1 or (s.supplies[a.item] or 0)>=9999 then return nil,"no_supply" end
   change(s.supplies,from,-1); change(s.supplies,a.item,1)
   return M.item(a.item)-M.item(from)
  end
  local p=M.pet(s,a.id); if not p then return nil,"no_pet" end
  if op=="toggle_collar" and p.collar then p.showCollar=p.showCollar==false; return 0 end
  if op=="rename" then
   if type(a.name)~="string" or #a.name<1 or #a.name>60 or string.find(a.name,"[%c]") or not string.find(a.name,"%S") then return nil,"invalid" end
   p.name=a.name; return 0
  elseif op=="train" then
   local cost=M.cost(p,a.skill); if not cost then return nil,"max_level" end
   p.levels[a.skill]=p.levels[a.skill]+1; M.bondGain(s,p,key,2,10); return cost
  elseif op=="carrier" then
   local nextLevel=M.carrierLevel(p)+1
   if a.level~=nextLevel or nextLevel>M.bagLimit(p) then return nil,"unavailable" end
   p.carrier=true
   if nextLevel==2 then p.carrierDouble=true end
   return M.carrierPrices[nextLevel]
  elseif op=="bag" then
   if not M.carrierEligible(p) then return nil,"unavailable" end
   local size=p.bag.size+1; if size>C.species[p.species].bag then return nil,"unavailable" end
   p.bag.size=size; return C.bags[size].price
   elseif op=="transfer" then
    if M.transfer(s,p,a.item,a.direction) then return 0 end; return nil,"capacity"
  elseif op=="collar" then if p.collar then return nil,"unavailable" end; p.collar=true; return C.collarPrice
  elseif op=="vet" then
   if p.condition==100 then return nil,"unavailable" end
   local cost=C.vetBase+math.floor(C.species[p.species].lo*.15); p.condition=100; return cost
  elseif op=="care" then
   if p.condition==100 and p.bond==100 then return nil,"unavailable" end
   if not M.take(s.supplies,"care") then return nil,"no_supply" end
   p.condition=math.min(100,p.condition+15); M.bondGain(s,p,key,5,10); return 0
  end
  return nil,"invalid"
 end
 return M
end

end)()
local makeGame = (function()
return function(C,M,V)
 local A={active={},home={},pending={},status={},elapsed=0,ready=0,scanAt=-100}
 local N=V.native
 local function trace(event,detail)
  V.log(string.format("Wildlife 1.0.2e t=%.2f %s %s",A.elapsed,event,detail or ""))
 end
 A.trace=trace
 local restoring={}

 local function call(name,sig,...)
  if not N.available() then return false end
  local ok,a,b,c=pcall(N.call,name,sig,...)
  if not ok then V.log("Wildlife native "..name..": "..tostring(a)); return false end
  return true,a,b,c
 end
 local function get(n,s,...) local ok,v=call(n,s,...); if ok then return v end end
 local function exists(h)
  if type(h)~="string" or not N.handle_valid(h) then return false end
  return get("ENTITY::DOES_ENTITY_EXIST","h->b",h)
 end
 local function player() local h=get("PLAYER::PLAYER_PED_ID","->h"); if exists(h) then return h end end
 function A.heroKey()
  if not N.available() then return nil end
  local hero=player()
  if not hero then return nil end
  local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",hero)
  if model and model~=0 then return "hero_"..string.upper(tostring(model)) end
 end
 local function coords(h) local ok,x,y,z=call("ENTITY::GET_ENTITY_COORDS","h,b->v3",h,true); if ok and type(x)=="number" and type(y)=="number" and type(z)=="number" then return x,y,z end end
 local function hashkey(v)
  if type(v)=="string" then return string.upper(v) end
  return v
 end
 local function same(h,model) return exists(h) and hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))==hashkey(V.mm3_64(model)) end
 local missingHome,guarded={},{}
 local function knownDifferent(h,model)
  local actual=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
  return actual~=nil and hashkey(actual)~=hashkey(V.mm3_64(model))
 end
 local function boneIndex(h,name)
  local hash=V.joaat(name)
  if hash>=0x80000000 then hash-=0x100000000 end
  return get("ENTITY::GET_ENTITY_BONE_INDEX_BY_NAME","h,i32->i32",h,hash)
 end
 local function dist(a,b)
  local x,y,z=coords(a); local u,v,w=coords(b); if not x or not u then return math.huge end
  return math.sqrt((x-u)^2+(y-v)^2+(z-w)^2)
 end
 local function has(n) local ok,v=pcall(N.resolve,n); return ok and v~=nil and v~=false and v~=0 end
 local function all(list) for _,n in ipairs(list) do if not has(n) then return false end end; return true end
 local reqs={"ENTITY::DOES_ENTITY_HAVE_DRAWABLE","ENTITY::IS_ENTITY_VISIBLE","PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS","PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","PED::GET_PED_RELATIONSHIP_GROUP_HASH","PED::SET_PED_RELATIONSHIP_GROUP_HASH","TASK::CLEAR_PED_TASKS_IMMEDIATELY","PED::IS_PED_IN_COMBAT","TASK::TASK_FOLLOW_TO_OFFSET_OF_ENTITY"}
 local models={}
 for kind,d in pairs(C.species) do for _,model in ipairs(d.models) do models[hashkey(V.mm3_64(model))]={species=kind,model=model} end end
 function A.money(delta)
  if not N.available() or not has("VISE::_ADD_CASH") then return nil end
  local n=get("VISE::_ADD_CASH","u32,i64->i64",0x96F2DE61,delta)
  if type(n)=="number" and n>=0 then return n end
 end
 function A.bankDebit(amount)
  return get("VISE::_BANK_DEBIT","i64->i64",amount)
 end
 function A.balance()
  local wallet=A.money(0)
  if wallet==nil then return nil end
  local bank
  if has("VISE::_GET_BANK_BALANCE") and has("VISE::_BANK_DEBIT") then
   bank=get("VISE::_GET_BANK_BALANCE","u32->i64",0)
   if type(bank)~="number" or bank<0 or bank%1~=0 then bank=nil end
  end
  return wallet+(bank or 0),wallet,bank
 end
 function A.blocked(species) return C.species[species].predator and not (C.allowPredators or A.predatorTest) end
 function A.count() local n=0; for _ in pairs(A.pending) do n=n+1 end; for _ in pairs(A.active) do n=n+1 end; return n end
  function A.visible(h) return get("ENTITY::IS_ENTITY_VISIBLE","h->b",h)==true and get("ENTITY::DOES_ENTITY_HAVE_DRAWABLE","h->b",h)==true end
  local function probeDirection(sender,receiver)
   local result=get("TASK::_IS_HANDOVER_POSSIBLE","h,h->b",sender,receiver)
   if result==true then return "allowed" end
   if result==false then return "denied" end
   return "unknown"
  end
  local function probeInventory(ped)
   local id=get("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED","h->i32",ped)
   if type(id)~="number" then return "unknown" end
   if id==-1 then return "absent" end
   return tostring(id)
  end
  local function probeSlots(ped)
   local slots={}
   for _,slot in ipairs({"human_left_hand","human_right_hand","human_duffle_back"}) do
    local h=get("ENTITY::_GET_ENTITY_ATTACHED_AT_SLOT","h,u32->h",ped,V.joaat(slot))
    if type(h)~="string" then slots[slot]="unknown"
    elseif exists(h)==true then slots[slot]=tostring(get("ENTITY::GET_ENTITY_MODEL","h->u64",h) or "occupied")
    else slots[slot]="no-attachment" end
   end
   return slots
  end
  function A.probeHandover(pet)
   local a=A.active[pet.id]
   if not a or a.pauseAt or a.cleanup or a.verifying or not same(a.h,pet.model) then return nil,"not_active" end
   local me=player()
   if not me or dist(me,a.h)>3 then return nil,"handover_near" end
   if not all({"TASK::_IS_HANDOVER_POSSIBLE","INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED"}) then
    return nil,"handover_api"
   end
   local partner
   if has("PLAYER::_GET_PARTNER_PED") then partner=get("PLAYER::_GET_PARTNER_PED","->h") end
   local result={id=pet.id, toDog=probeDirection(me,a.h), toPlayer=probeDirection(a.h,me),
    dogInventory=probeInventory(a.h), storyPartner="unknown"}
   if partner~=me and exists(partner)==true and dist(me,partner)<=3 then
    result.storyPartner=probeDirection(me,partner)
   end
   local prefix="[WildlifeHandover059] "
   V.log(prefix..string.format("pet=%d player_to_dog=%s dog_to_player=%s player_to_story_partner=%s dogInventory=%s playerInventory=%s",pet.id,result.toDog,result.toPlayer,result.storyPartner,result.dogInventory,probeInventory(me)))
   for _,entry in ipairs({{label="player",ped=me},{label="dog",ped=a.h}}) do
    local slots=probeSlots(entry.ped)
    V.log(prefix..string.format("%s left=%s right=%s back=%s",entry.label,slots.human_left_hand,slots.human_right_hand,slots.human_duffle_back))
   end
   return result
  end
  local marks, sprite, style = {}, nil, nil
  local mapColor="blue"
  local nextMap = 0
  local ui = V.gameui
  local map = ui and ui.map
  local function optional(fn,...)
   if type(fn)~="function" then return nil end
   local ok,value=pcall(fn,...); if ok then return value end
  end
  local function clearMark(id)
   local mark=marks[id]; if not mark then return end
   local present=get("MAP::DOES_BLIP_EXIST","i32->b",mark.blip)
   if present==nil then return end
   if present then
    local cell=buffer.create(8); buffer.writei32(cell,0,mark.blip)
    if not call("MAP::REMOVE_BLIP","buf->",cell) or get("MAP::DOES_BLIP_EXIST","i32->b",mark.blip)~=false then return end
   end
   if mark.label then optional(ui.text_clear,mark.label) end
   marks[id]=nil;trace("map","removed id="..id)
  end
  local function mapWait(why)
   if not A.mapRetry then trace("map","not ready "..why) end
   A.mapRetry=A.elapsed+1
   return false
  end
  local function mapReady()
   if style then return true end
   if (A.mapRetry or 0)>A.elapsed then return false end
   if not map or not map.style_add or not map.sprite_add or not map.style_remove or not map.sprite_remove or not all({"MAP::BLIP_ADD_FOR_COORDS","MAP::SET_BLIP_COORDS","MAP::DOES_BLIP_EXIST","MAP::REMOVE_BLIP"}) then return mapWait("api") end
   if not sprite then
    local rgb=M.colors[mapColor]
    local hash=optional(map.sprite_add,"wildlife_pet_dot_"..mapColor,{rgba=string.char(rgb[1],rgb[2],rgb[3],255),width=1,height=1,shape="circle",rim=0,fit="cover"})
    if type(hash)~="number" or hash==0 then return mapWait("sprite") end
    sprite=hash
   end
   -- VISE documents safehouse-derived styles for the radar and pause map.
   local hash=optional(map.style_add,"wildlife_pet_map_marker_"..mapColor,{parent=0xFA79D23F,sprite=sprite,size=.5})
   if type(hash)~="number" or hash==0 then return mapWait("style") end
   A.mapRetry=nil;style=hash;return true
  end
  local drawOk, Draw=pcall(require,"ui_kit_draw")
  local projectOk, Projection=pcall(require,"ui_kit_game")
  local drawNames=drawOk and projectOk and type(Draw)=="table" and type(Projection)=="table"
   and type(Draw.need_text)=="function" and type(Draw.backend)=="function" and type(Draw.begin_frame)=="function"
   and type(Draw.end_frame)=="function" and type(Draw.text)=="function" and type(Projection.screen)=="function"
   and type(Projection.world_to_screen)=="function" and type(Draw.set_screen)=="function"
   and type(Draw.width)=="function" and type(Draw.height)=="function"
  local nameDistance=math.clamp(C.nameDistance,0,150)
  local boundsByModel={}
  local function nameAnchor(a)
   -- Animal rigs need not expose the same head bone as human peds.
   local bone=boneIndex(a.h,"SKEL_Head")
   if type(bone)=="number" and bone>=0 then
    local ok,x,y,z=call("ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE","h,i32->v3",a.h,bone)
    if ok and type(x)=="number" and type(y)=="number" and type(z)=="number" then return x,y,z+.25 end
   end
   local height=boundsByModel[a.model]
   if not height then
    local low,high=buffer.create(16),buffer.create(16)
    if not call("MISC::GET_MODEL_DIMENSIONS","u64,buf,buf->",V.mm3_64(a.model),low,high) then return end
    height=buffer.readf32(high,8)
    if not (height>0 and height<5) then return end
    boundsByModel[a.model]=height
   end
   local x,y,z=coords(a.h)
   if x then return x,y,z+height+.25 end
  end
  local function displayed(id,a,p)
   return p and p.model==a.model and not a.cleanup and not a.verifying and (A.status[id]=="active" or A.status[id]=="stay") and same(a.h,a.model)
  end
 local wheel={index=1,choice=0,open=false}
 A.wheel=wheel
 local wheelOps={"summon","follow","stay","attack","dismiss","cancel","fetch_bag","drop_bag","carry_pet"}
 local wheelRu={"Призвать","За мной","Ждать","Атаковать","Домой","Отмена","Взять","Вернуть","На руки"}
 local wheelEn={"Summon","Follow","Stay","Attack","Home","Cancel","Fetch","Return","Pick up"}
 local petMarks={
  dog={-1.5,-4.5,3,1,-4.5,-3.5,9,1,-5.5,-2.5,11,1,-5.5,-1.5,2,4,-2.5,-1.5,5,1,3.5,-1.5,2,4,-2.5,-0.5,1,1,-0.5,-0.5,1,1,1.5,-0.5,1,1,-2.5,0.5,5,1,-2.5,1.5,2,1,0.5,1.5,2,1,-2.5,2.5,1,1,1.5,2.5,1,1,-1.5,3.5,3,1},
  pig={-5.5,-5,2,1,3.5,-5,2,1,-5.5,-4,11,1,-4.5,-3,9,1,-5.5,-2,11,1,-5.5,-1,2,1,-2.5,-1,5,1,3.5,-1,2,1,-5.5,0,4,1,1.5,0,4,1,-5.5,1,3,2,-1.5,1,3,1,2.5,1,3,2,-1.5,2,1,1,0.5,2,1,1,-4.5,3,2,1,-1.5,3,3,1,2.5,3,2,1,-3.5,4,2,1,1.5,4,2,1},
  cat={-4.5,-4.5,1,1,3.5,-4.5,1,1,-4.5,-3.5,2,1,-0.5,-3.5,1,1,2.5,-3.5,2,1,-4.5,-2.5,9,2,-4.5,-0.5,1,1,-2.5,-0.5,5,1,3.5,-0.5,1,1,-6.5,0.5,1,1,-4.5,0.5,9,1,5.5,0.5,1,1,-5.5,1.5,4,1,1.5,1.5,4,1,-6.5,2.5,1,1,-4.5,2.5,4,1,0.5,2.5,4,1,5.5,2.5,1,1,-3.5,3.5,7,1},
  fox={-5.5,-4.5,1,1,4.5,-4.5,1,1,-5.5,-3.5,2,1,3.5,-3.5,2,1,-5.5,-2.5,11,2,-4.5,-0.5,1,1,-2.5,-0.5,5,1,3.5,-0.5,1,1,-4.5,0.5,9,1,-3.5,1.5,7,1,-2.5,2.5,1,1,1.5,2.5,1,1,-1.5,3.5,1,1,0.5,3.5,1,1},
  boar={-6.5,-5,2,1,4.5,-5,2,1,-5.5,-4,2,1,-2.5,-4,5,1,3.5,-4,2,1,-5.5,-3,11,1,-4.5,-2,9,1,-4.5,-1,1,1,-2.5,-1,5,1,3.5,-1,1,1,-6.5,0,1,2,-4.5,0,9,1,5.5,0,1,2,-4.5,1,2,1,2.5,1,2,1,-5.5,2,3,1,-1.5,2,1,1,0.5,2,1,1,2.5,2,3,1,-4.5,3,2,1,2.5,3,2,1,-2.5,4,5,1},
  rabbit={-4.5,-5,2,4,2.5,-5,2,4,-4.5,-1,9,1,-5.5,0,11,1,-5.5,1,2,1,-2.5,1,5,1,3.5,1,2,1,-5.5,2,11,1,-4.5,3,4,1,0.5,3,4,1,-3.5,4,7,1},
  bear={-4.5,-4.5,2,1,2.5,-4.5,2,1,-5.5,-3.5,11,2,-4.5,-1.5,9,1,-5.5,-0.5,2,1,-2.5,-0.5,5,1,3.5,-0.5,2,1,-5.5,0.5,11,1,-5.5,1.5,4,1,1.5,1.5,4,1,-4.5,2.5,4,1,0.5,2.5,4,1,-3.5,3.5,7,1},
  tiger={-5.5,-4.5,2,2,-2.5,-4.5,2,2,0.5,-4.5,2,2,3.5,-4.5,2,2,-4.5,-2.5,9,1,-5.5,-1.5,1,1,-3.5,-1.5,7,1,4.5,-1.5,1,1,-5.5,-0.5,2,1,-2.5,-0.5,5,1,3.5,-0.5,2,1,-5.5,0.5,1,1,-3.5,0.5,7,1,4.5,0.5,1,1,-5.5,1.5,4,1,1.5,1.5,4,1,-4.5,2.5,1,1,-2.5,2.5,2,1,0.5,2.5,2,1,3.5,2.5,1,1,-3.5,3.5,7,1},
  raccoon={-5.5,-4.5,2,1,3.5,-4.5,2,1,-5.5,-3.5,11,1,-4.5,-2.5,9,1,-5.5,-1.5,11,1,-5.5,-0.5,1,1,-0.5,-0.5,1,2,4.5,-0.5,1,1,-4.5,0.5,2,1,2.5,0.5,2,1,-5.5,1.5,11,1,-3.5,2.5,2,1,1.5,2.5,2,1,-1.5,3.5,1,1,0.5,3.5,1,1},
  rat={-4.5,-4.5,2,1,2.5,-4.5,2,1,-5.5,-3.5,4,1,1.5,-3.5,4,1,-5.5,-2.5,11,2,-3.5,-0.5,7,1,-3.5,0.5,1,1,-1.5,0.5,3,1,2.5,0.5,1,1,-2.5,1.5,5,1,-1.5,2.5,3,1,-0.5,3.5,1,1},
  monkey={-1.5,-5,3,1,-3.5,-4,7,1,-3.5,-3,1,1,2.5,-3,1,1,-5.5,-2,3,1,-1.5,-2,3,1,2.5,-2,3,1,-6.5,-1,1,1,-4.5,-1,2,1,-1.5,-1,1,1,0.5,-1,1,1,2.5,-1,2,1,5.5,-1,1,1,-5.5,0,3,1,-1.5,0,3,1,2.5,0,3,1,-3.5,1,1,2,2.5,1,1,2,-1.5,2,3,1,-2.5,3,1,1,1.5,3,1,1,-1.5,4,3,1},
  cattle={-6.5,-5,1,2,5.5,-5,1,2,-5.5,-3,2,1,-2.5,-3,5,1,3.5,-3,2,1,-3.5,-2,7,1,-6.5,-1,3,1,-2.5,-1,5,1,3.5,-1,3,1,-3.5,0,1,1,-1.5,0,3,1,2.5,0,1,1,-3.5,1,7,1,-3.5,2,1,2,2.5,2,1,2,-1.5,3,1,1,0.5,3,1,1,-2.5,4,5,1},
  deer={-6.5,-5,1,2,-3.5,-5,1,2,2.5,-5,1,2,5.5,-5,1,2,-5.5,-3,3,1,2.5,-3,3,1,-3.5,-2,1,1,-1.5,-2,3,1,2.5,-2,1,1,-5.5,-1,11,1,-3.5,0,7,1,-2.5,1,1,1,-0.5,1,1,1,1.5,1,1,1,-2.5,2,5,1,-1.5,3,3,1,-0.5,4,1,1},
  horse={-3.5,-5,1,1,2.5,-5,1,1,-3.5,-4,2,1,-0.5,-4,1,1,1.5,-4,2,1,-3.5,-3,7,2,-3.5,-1,1,1,-1.5,-1,3,1,2.5,-1,1,1,-2.5,0,5,3,-2.5,3,1,1,-0.5,3,1,1,1.5,3,1,1,-1.5,4,3,1},
  sheep={-2.5,-4,5,1,-4.5,-3,9,1,-5.5,-2,11,1,-6.5,-1,3,1,-2.5,-1,5,1,3.5,-1,3,1,-5.5,0,2,1,-2.5,0,1,1,-0.5,0,1,1,1.5,0,1,1,3.5,0,2,1,-2.5,1,5,2,-1.5,3,1,1,0.5,3,1,1},
  chicken={-1.5,-5,1,1,0.5,-5,1,1,-2.5,-4,5,1,-1.5,-3,3,1,-3.5,-2,7,1,-4.5,-1,9,1,-4.5,0,2,1,-1.5,0,3,1,2.5,0,2,1,-4.5,1,9,1,-3.5,2,2,1,1.5,2,2,1,-2.5,3,2,1,0.5,3,2,1,-0.5,4,1,1},
  alligator={-5.5,-4.5,3,1,2.5,-4.5,3,1,-6.5,-3.5,5,1,1.5,-3.5,5,1,-6.5,-2.5,2,1,-3.5,-2.5,7,1,4.5,-2.5,2,1,-6.5,-1.5,13,2,-5.5,0.5,2,2,-1.5,0.5,3,1,3.5,0.5,2,2,-2.5,1.5,2,1,0.5,1.5,2,1,-5.5,2.5,11,1,-4.5,3.5,1,1,-2.5,3.5,1,1,-0.5,3.5,1,1,1.5,3.5,1,1,3.5,3.5,1,1,-3.5,4.5,7,1},
  frog={-4.5,-3.5,2,1,2.5,-3.5,2,1,-5.5,-2.5,4,1,1.5,-2.5,4,1,-5.5,-1.5,1,1,-3.5,-1.5,7,1,4.5,-1.5,1,1,-5.5,-0.5,11,2,-4.5,1.5,1,1,3.5,1.5,1,1,-3.5,2.5,7,1},
  crab={-6.5,-4.5,1,1,-4.5,-4.5,1,1,3.5,-4.5,1,1,5.5,-4.5,1,1,-6.5,-3.5,3,1,-2.5,-3.5,2,1,0.5,-3.5,2,1,3.5,-3.5,3,1,-5.5,-2.5,1,1,-2.5,-2.5,1,1,-0.5,-2.5,1,1,1.5,-2.5,1,1,4.5,-2.5,1,1,-5.5,-1.5,11,1,-3.5,-0.5,7,1,-5.5,0.5,11,1,-6.5,1.5,1,1,-3.5,1.5,7,1,5.5,1.5,1,1,-4.5,2.5,1,1,3.5,2.5,1,1,-5.5,3.5,1,1,4.5,3.5,1,1},
  tarantula={-6.5,-4.5,1,1,5.5,-4.5,1,1,-5.5,-3.5,1,2,-1.5,-3.5,3,1,4.5,-3.5,1,2,-2.5,-2.5,5,1,-6.5,-1.5,1,1,-4.5,-1.5,9,1,5.5,-1.5,1,1,-5.5,-0.5,3,1,-1.5,-0.5,3,1,2.5,-0.5,3,1,-3.5,0.5,7,1,-5.5,1.5,11,1,-6.5,2.5,1,1,-3.5,2.5,1,1,-0.5,2.5,1,1,2.5,2.5,1,1,5.5,2.5,1,1,-4.5,3.5,1,1,3.5,3.5,1,1},
  bat={-6.5,-3.5,1,1,5.5,-3.5,1,1,-6.5,-2.5,2,1,-2.5,-2.5,1,1,1.5,-2.5,1,1,4.5,-2.5,2,1,-6.5,-1.5,3,1,-2.5,-1.5,5,1,3.5,-1.5,3,1,-6.5,-0.5,13,1,-6.5,0.5,2,1,-3.5,0.5,7,1,4.5,0.5,2,1,-6.5,1.5,1,1,-2.5,1.5,5,1,5.5,1.5,1,1,-0.5,2.5,1,1},
  snake={-2.5,-4.5,5,1,-3.5,-3.5,7,1,-3.5,-2.5,1,1,-1.5,-2.5,3,1,2.5,-2.5,1,1,-3.5,-1.5,7,1,-1.5,-0.5,3,1,-0.5,0.5,1,3,-3.5,1.5,1,1,2.5,1.5,1,1,-4.5,2.5,1,1,-2.5,2.5,1,1,1.5,2.5,1,1,3.5,2.5,1,1,-3.5,3.5,7,1},
  tortoise={-0.5,-4,1,1,-3.5,-3,7,1,-4.5,-2,9,1,-5.5,-1,3,2,-1.5,-1,3,2,2.5,-1,3,2,-6.5,1,5,1,1.5,1,5,1,-5.5,2,11,1,-4.5,3,1,1,3.5,3,1,1},
  iguana={-4.5,-4,1,1,3.5,-4,1,1,-3.5,-3,1,1,-1.5,-3,3,1,2.5,-3,1,1,-5.5,-2,11,1,-4.5,-1,9,1,-4.5,0,2,1,-1.5,0,3,1,2.5,0,2,1,-3.5,1,7,1,-2.5,2,2,1,0.5,2,2,1,-1.5,3,3,1},
  whale={-6.5,-2.5,1,1,-0.5,-2.5,1,1,5.5,-2.5,1,1,-6.5,-1.5,2,1,-2.5,-1.5,5,1,4.5,-1.5,2,1,-5.5,-0.5,11,1,-4.5,0.5,2,1,-1.5,0.5,3,1,2.5,0.5,2,1,-3.5,1.5,7,1,-2.5,2.5,2,1,0.5,2.5,2,1},
  skunk={-4.5,-4,2,1,-1.5,-4,1,4,0.5,-4,1,4,2.5,-4,2,1,-5.5,-3,3,1,2.5,-3,3,1,-4.5,-2,2,1,2.5,-2,2,1,-5.5,-1,3,1,2.5,-1,3,1,-5.5,0,2,1,-2.5,0,5,1,3.5,0,2,1,-5.5,1,11,1,-4.5,2,3,1,1.5,2,3,1,-3.5,3,3,1,0.5,3,3,1},
 }
 petMarks.bobcat=petMarks.cat
 petMarks.coyote=petMarks.fox
 petMarks.cougar=petMarks.bear
 petMarks.mouse=petMarks.rat
 petMarks.muskrat=petMarks.rat
 petMarks.nutria=petMarks.rat
 petMarks.opossum=petMarks.rat
 petMarks.squirrel=petMarks.rat
 petMarks.macaque=petMarks.monkey
 petMarks.chimpanzee=petMarks.monkey
 petMarks.goat=petMarks.deer
 petMarks.caiman=petMarks.alligator
 petMarks.crocodile=petMarks.alligator
 petMarks.toad=petMarks.frog
 petMarks.lobster=petMarks.crab
 petMarks.crawfish=petMarks.crab
 petMarks.fly=petMarks.tarantula
 petMarks.turtle=petMarks.tortoise
 petMarks.armadillo=petMarks.tortoise
 petMarks.monitor=petMarks.iguana
 petMarks.dolphin=petMarks.whale
 petMarks.manatee=petMarks.whale
 petMarks.otter=petMarks.skunk
 local trickSlots={"sit","rest","sleep","howl","beg","hind","roll","stop"}
 local trickRu={"Сидеть","Отдыхать","Спать","Выть","Лакомство","На задние лапы","В грязи","Остановить"}
 local trickEn={"Sit","Rest","Sleep","Howl","Beg","Hind legs","Roll in mud","Stop"}
 local function drawWheel()
  if not wheel.open or not wheel.pet or not wheel.allowed then return end
  local cx,cy=Draw.width()/2,Draw.height()/2
  local r=math.min(cx,cy)*.56
  local en=wheel.lang=="en"
  local tricks=wheel.trickPage
  local slots=tricks and trickSlots or wheelOps
  local labels=tricks and (en and trickEn or trickRu) or (en and wheelEn or wheelRu)
  local white={245,250,255,1}
  local function textAt(t,x,y,size,c)
   if Draw.need_text(t) then Draw.text(t,x,y-size*.5,{size=size,align="center",color=c or white}) end
  end
  local disc=Draw.picture and Draw.image and Draw.picture("wildlife_disc.png","wildlife_disc_1024")
  local function disk(x,y,radius,color)
   if disc and radius>64 then
    Draw.image(disc,x-radius,y-radius,2*radius,2*radius,color)
    return
   end
   Draw.round_rect(x-radius,y-radius,2*radius,2*radius,radius,color)
  end
  local mint={92,240,201,1}
  local muted={146,162,174,1}
  local dark={9,21,31,1}
  local function fit(t,x,y,size,limit,color)
   textAt(t,x,y,size*math.min(1,limit/math.max(1,Draw.measure(t,size))),color)
  end
  disk(cx,cy,r*1.006,{70,108,124,1})
  disk(cx,cy,r,{15,32,45,1})
  local blue={79,198,255,1}
  for i=1,#slots do
   local angle=(i-1)*2*math.pi/#slots-math.pi/2
   local x,y=cx+math.cos(angle)*r*.714,cy+math.sin(angle)*r*.714
   local enabled=wheel.allowed[i]
   local selected=i==wheel.choice and enabled
   local keyY=y-r*.072
   disk(x,keyY,r*.082,selected and blue or (enabled and (tricks and i==8 and {136,65,45,1} or {44,75,92,1}) or {32,49,63,1}))
   textAt(tostring(i),x,keyY-r*.009,r*.095,selected and dark or (enabled and white or muted))
   local label=not tricks and i==9 and wheel.putDown and (wheel.lang=="en" and "Put down" or "Опустить") or labels[i]
   fit(label,x,y+r*.092,r*.09,r*.405,enabled and white or muted)
  end
  disk(cx,cy,r*.432,{65,116,122,1})
  disk(cx,cy,r*.422,dark)
  -- Compact mirrored species pictograms, prepacked as horizontal runs.
  local mark=petMarks[wheel.pet.species] or petMarks.dog
  local unit=math.max(1,math.floor(r*.018+.5))
  local ox,oy=math.floor(cx)+unit%2*.5,math.floor(cy-r*.19)
  for j=1,#mark,4 do
   Draw.rect(math.floor(ox+mark[j]*unit),math.floor(oy+mark[j+1]*unit),mark[j+2]*unit,mark[j+3]*unit,mint)
  end
  fit(wheel.pet.name,cx,cy+r*.015,r*.132,r*.74,white)
  textAt(wheel.index.." / "..wheel.count,cx,cy+r*.164,r*.085,mint)
  if tricks then fit(wheel.trickStatus,cx,cy+r*.29,r*.072,r*.65,mint) end
  local hint=wheel.pad and "LB / RB   •   RS" or
   (en and "Wheel / 0: page   •   PgUp / PgDn: pet   •   Release G" or
    "Колесо / 0: страница   •   PgUp / PgDn: питомец   •   Отпусти G")
  Draw.round_rect(cx-r,cy+r*1.083,2*r,r*.182,r*.091,{9,21,31,.94})
  fit(hint,cx,cy+r*1.174,r*.087,r*1.84,white)
  wheel.drawn=true
 end
 local whistles={
  follow="wildlife_whistle.wav",
  summon="wildlife_summon.wav",
  stay="wildlife_stay.wav",
  attack="wildlife_attack.wav",
  dismiss="wildlife_dismiss.wav",
  fetch_bag="wildlife_fetch_bag.wav",
  drop_bag="wildlife_drop_bag.wav",
 }
 function A.whistle(op)
  local path=whistles[op]
  if not path then return end
  local me=player()
  if not me or A.storyBusy then return end
  if V.audio and V.audio.play_at then
   local x,y,z=coords(me)
   if x then
    local id=optional(V.audio.play_at,path,x,y,z+1.55,{volume=.75,near=5,far=32})
    if id then return end
   end
  end
  if V.audio and V.audio.play then optional(V.audio.play,path)
  elseif V.gameui then optional(V.gameui.sound,path) end
 end
 function A.wheelTick(pets,lang,blocked)
  local key=V.input
  if not key or not drawNames or not N.available() or blocked or #pets==0 or (ui and ui.phone and optional(ui.phone.is_open)==true) then
   wheel.open=false; return
  end
  local keyboard=key.is_down(0x47)
  local pad=not keyboard and not (wheel.open and wheel.keyboard)
   and optional(key.pad_is_down,"DPAD_DOWN")==true
  if wheel.sentAttack then
   if not key.is_down(0x47) then wheel.sentAttack=false end
   return
  end
  -- VISE optionally maps the mouse wheel to D-pad pulses.
  local scroll=false
  if keyboard or (wheel.open and wheel.keyboard) then
   local up=optional(key.pad_just_pressed,"DPAD_UP")==true
   local down=optional(key.pad_just_pressed,"DPAD_DOWN")==true
   scroll=up or down
  end
  if not (keyboard or pad) then
   if wheel.open then
    wheel.open=false
    local i=wheel.choice
    if scroll then return end
    if wheel.trickPage then
     if wheel.drawn and trickSlots[i] and wheel.allowed[i] then
      return "pet_trick",wheel.pet,trickSlots[i]
     end
     return
    end
    if (wheel.drawn or i==4 or i==7 or i==8 or i==9) and i>=1 and i<=#wheelOps and i~=6 and wheel.allowed[i] then
     return i==9 and wheel.putDown and "put_down" or wheelOps[i],wheel.pet,wheel.target
    end
   end
   return
  end
  if not wheel.open then
   wheel.open=true; wheel.drawn=false; wheel.choice=0; wheel.target=nil; wheel.lastAim=nil
   wheel.trickPage=false; wheel.keyboard=keyboard
  end
  wheel.lang=lang; wheel.count=#pets; wheel.pad=pad
  local step=0
  if key.just_pressed(0x21) or (pad and optional(key.pad_just_pressed,"LB")) then step=-1 end
  if key.just_pressed(0x22) or (pad and optional(key.pad_just_pressed,"RB")) then step=1 end
  wheel.index=(wheel.index-1+step)%#pets+1
  wheel.pet=pets[wheel.index]
  local id=wheel.pet.id
  local active=A.status[id]=="active" or A.status[id]=="stay"
  local changedPage=keyboard and (scroll or key.just_pressed(0x30) or key.just_pressed(0x60))
  if changedPage then
   wheel.trickPage=not wheel.trickPage
   wheel.choice=0; wheel.target=nil; wheel.lastAim=nil; wheel.drawn=false
  end
  if wheel.trickPage then
   local supported=A.trickOptions(wheel.pet)
   local a=A.active[id]
   local running=a and a.trick
   local available=active and a and not a.ride and not a.temporary and not a.cleanup
    and not a.pauseAt and (a.mode=="follow" or a.mode=="stay") and not A.fetching(id)
   local allowed={}
   if available and not running then
    for _,name in ipairs(supported or {}) do allowed[name]=true end
   end
   wheel.allowed={}
   for i,name in ipairs(trickSlots) do wheel.allowed[i]=allowed[name]==true end
   wheel.allowed[8]=not not running
   local en=lang=="en"
   wheel.trickStatus=running and (en and "Tricks · active" or "Трюки · выполняется")
    or available and supported and (en and "Tricks" or "Трюки")
    or (en and "Tricks unavailable" or "Трюки недоступны")
   if changedPage or step~=0 then wheel.choice=0;return end
   if key.just_pressed(0x25) then wheel.choice=wheel.choice<=1 and #trickSlots or wheel.choice-1 end
   if key.just_pressed(0x27) then wheel.choice=wheel.choice%#trickSlots+1 end
   for i=1,#trickSlots do
    if key.just_pressed(0x30+i) or key.just_pressed(0x60+i) then wheel.choice=i end
   end
   if key.is_down(0x1B) then wheel.choice=0 end
   return
  end
  if changedPage then return end
  local aimed=A.aimTarget()
  if aimed then
   wheel.lastAim=aimed
   wheel.lastAimAt=A.elapsed
  elseif wheel.lastAim and A.elapsed-wheel.lastAimAt<=.3 and optional(key.is_down,0x02)==true then
   aimed=wheel.lastAim
  end
  if key.is_down(0x47) and (key.just_pressed(0x34) or key.just_pressed(0x64) or key.is_down(0x34)) then
   wheel.open=false
   wheel.sentAttack=true
   return "attack",wheel.pet,aimed
  end
  wheel.allowed={not A.pending[id] and not A.active[id] and not A.blocked(wheel.pet.species),active,active,active and A.active[id]~=nil and not A.active[id].temporary and A.canAttack(aimed), (active or (A.active[id] and A.active[id].pauseAt~=nil and not A.active[id].cleanup) or A.pending[id]~=nil) and A.bagState(id)~="carried" and A.bagState(id)~="release_pending",true}
  wheel.allowed[7]=active and A.hasBagSpace(wheel.pet) and not A.fetching(id)
  wheel.allowed[8]=A.bagState(id)=="carried" or A.bagState(id)=="release_pending"
  local petState=A.active[id]
  local ride=petState and petState.ride
  wheel.putDown=ride and ride.method=="carry" and not ride.exiting
  wheel.allowed[9]=wheel.putDown or (active and petState and not petState.temporary and not ride and A.portable(wheel.pet))
  if step~=0 then wheel.choice=0 end
  if key.just_pressed(0x25) then wheel.choice=wheel.choice<=1 and #wheelOps or wheel.choice-1 end
  if key.just_pressed(0x27) then wheel.choice=wheel.choice%#wheelOps+1 end
  for i=1,#wheelOps do if key.just_pressed(0x30+i) then wheel.choice=i end end
  if pad then
   local x,y=optional(key.pad_axis,"RX") or 0,optional(key.pad_axis,"RY") or 0
   if x*x+y*y>.32 then wheel.choice=math.floor(math.atan2(x,y)*#wheelOps/(2*math.pi)+.5)%#wheelOps+1 end
  end
  if wheel.choice~=4 then
   wheel.target=nil
  else
   wheel.target=aimed
  end
  if wheel.choice==4 and not wheel.target then wheel.allowed[4]=false end
  if key.is_down(0x1B) or (pad and optional(key.pad_is_down,"B")) then wheel.choice=6 end
 end

  function A.updateMap(getPet,dotColor,showMapDots)
   local mapTick=A.elapsed>=nextMap
   if mapTick then
    nextMap=A.elapsed+.25
    if showMapDots==false then
     for id in pairs(marks) do clearMark(id) end
     return
    end
    local wanted=dotColor or "blue"
    if wanted~=mapColor then
     for id in pairs(marks) do clearMark(id) end
     if next(marks) then return end
     if style then optional(map.style_remove,style);style=nil end
     if sprite then optional(map.sprite_remove,sprite);sprite=nil end
     mapColor=wanted;A.mapRetry=nil
    end
    for id,mark in pairs(marks) do
     local a=A.active[id]
     if not a or a.h~=mark.entity or a.cleanup or (a.pauseAt and A.elapsed-a.pauseAt>=2) or not getPet(id) then
      clearMark(id)
     else
      local existsNow=get("MAP::DOES_BLIP_EXIST","i32->b",mark.blip)
      if existsNow==false then
       mark.missingSince=mark.missingSince or A.elapsed
       if A.elapsed-mark.missingSince>=1 then clearMark(id) end
      elseif existsNow==true then mark.missingSince=nil end
     end
    end
    local markedEntities={}
    for _,mark in pairs(marks) do markedEntities[mark.entity]=true end
    for id,a in pairs(A.active) do
     local p=getPet(id)
     if displayed(id,a,p) then
      local x,y,z=coords(a.h)
      if x and mapReady() then
       local mark=marks[id]
       if not mark and not markedEntities[a.h] then
        local blip=get("MAP::BLIP_ADD_FOR_COORDS","u32,v3->i32",style,x,y,z)
        if type(blip)=="number" and blip~=0 then mark={blip=blip,entity=a.h}; marks[id]=mark; markedEntities[a.h]=true; trace("map","added id="..id) end
       end
       if mark and mark.entity==a.h then
        local moved=call("MAP::SET_BLIP_COORDS","i32,v3->",mark.blip,x,y,z)
        if moved~=true then
         mark.failures=(mark.failures or 0)+1
         if mark.failures>=4 then trace("map","move_failed id="..id);clearMark(id);continue end
        else mark.failures=0 end
        if mark.name~=p.name and has("MAP::_BLIP_SET_TEXT_BY_HASH") and ui.text_set and ui.text_clear then
         local label=mark.label or V.joaat("wildlife_companion_pet_"..id)
         if optional(ui.text_set,label,p.name)==true then
          mark.label=label
          if call("MAP::_BLIP_SET_TEXT_BY_HASH","i32,u32->",mark.blip,label) then mark.name=p.name end
         end
        end
       end
      end
     end
    end
   end
  end
  local treatLabels={
   ordinary={"Обычные лакомства","Basic treats"},
   premium={"Премиальные лакомства","Premium treats"},
   elite={"VIP-лакомства","VIP treats"}
  }
  local treatNotice
  function A.showTreatCount(item,remaining)
   local ru=A.lang=="ru"
   local label=treatLabels[item][ru and 1 or 2]
   treatNotice={
    text=label..(ru and " · Осталось: " or " · Left: ")..remaining,
    expires=A.elapsed+3
   }
  end
  function A.showFailedChance(chance)
   if not treatNotice then return end
   local percent=string.format("%.2f",chance*100):gsub("0+$",""):gsub("%.$","")
   if A.lang=="ru" then percent=percent:gsub("%.",",") end
   treatNotice.text=treatNotice.text..(A.lang=="ru" and " · Шанс: " or " · Chance: ")..percent.."%"
   treatNotice.expires=A.elapsed+5
  end
  function A.showDartCount(n)
   treatNotice={text=(A.lang=="ru" and "Осталось дротиков: " or "Darts left: ")..n,expires=A.elapsed+2.5}
  end
  local function drawTreatCount()
   if not Draw.need_text(treatNotice.text) then return end
   local x,y=Draw.width()/2,Draw.height()*.9
   local size=math.min(23,Draw.width()*.88/math.max(1,Draw.measure(treatNotice.text,23))*23)
   local width=Draw.measure(treatNotice.text,size)+40
   Draw.round_rect(x-width/2,y-23,width,46,16,{9,21,31,.92})
   Draw.text(treatNotice.text,x,y-size*.55,{size=size,align="center",color={235,252,248,1}})
  end
  function A.presentation(dt,getPet,showNames,nameColor,dotColor,showWorldDots)
   if treatNotice and A.elapsed>=treatNotice.expires then treatNotice=nil end
   if not drawNames or (A.dartHUD==nil and not treatNotice and not wheel.open and (nameDistance==0 or not next(A.active))) then return end
   if ui and ui.phone and optional(ui.phone.is_open)==true then return end
   local me=player(); if not me then return end
   local width,height=Projection.screen(); if not width or not height then return end
   Draw.set_screen(width,height)
   Draw.begin_frame(dt)
   if Draw.backend()=="game" then
    for id,a in pairs(A.active) do
     local p=getPet(id)
     local distance=p and displayed(id,a,p) and dist(a.h,me)
     if distance and distance<=math.max(nameDistance,C.worldDotDistance) and A.visible(a.h) then
      local x,y,z=nameAnchor(a)
      if x then
       local sx,sy=Projection.world_to_screen(x,y,z)
       if sx and sy then
        -- Draw.text uses the UI Kit canvas, not physical display pixels.
        local px,py=sx*Draw.width(),sy*Draw.height()-20
        if showWorldDots~=false and distance<=C.worldDotDistance and Draw.round_rect then
         Draw.round_rect(px-4,py-11,8,8,4,M.colors[dotColor or "blue"])
        end
        if showNames~=false and distance<=nameDistance and Draw.need_text(p.name) then
         Draw.text(p.name,px+1,py+1,{size=20,align="center",color={0,0,0,.9}})
         Draw.text(p.name,px,py,{size=20,align="center",color=M.colors[nameColor or "blue"]})
        end
       end
      end
     end
    end
   end
   if A.dartHUD~=nil and not A.storyBusy then
    local k=Draw.height()/1080
    local x,y=Draw.width()-68*k,42*k
    local label=tostring(A.dartHUD)
    Draw.round_rect(x-65*k,y-20*k,116*k,40*k,7*k,{10,18,24,1})
    -- Red dart silhouette and the total remaining, including the loaded dart.
    Draw.rect(x-53*k,y-k,29*k,2*k,{220,230,238,1})
    Draw.rect(x-47*k,y-3*k,14*k,6*k,{220,230,238,1})
    Draw.round_rect(x-35*k,y-6*k,9*k,12*k,4*k,{255,72,76,1})
    local ready=Draw.need_text(label)
    if A.lastDartDraw~=label..tostring(ready) then
     A.lastDartDraw=label..tostring(ready)
     A.trace("dartHUD",string.format("screen=%dx%d canvas=%.0fx%.0f backend=%s count=%s ready=%s",width,height,Draw.width(),Draw.height(),tostring(Draw.backend()),label,tostring(ready)))
    end
    if ready then
     Draw.text(label,x+15*k,y-15*k,{size=28*k,align="center",color=A.dartHUD>0 and {255,255,255,1} or {255,100,95,1}})
    end
   end
   if wheel.open then drawWheel() end
   if treatNotice then drawTreatCount() end
   Draw.end_frame()
  end
  local function clearPresentation(reason)
   if reason=="shutdown" then return end -- VISE natives are not callable at process shutdown.
   for id in pairs(marks) do clearMark(id) end
   if not next(marks) then
    if style then optional(map.style_remove,style) end
    if sprite then optional(map.sprite_remove,sprite) end
   end
  end
 -- Keep the original world container and inventory. No item or cash writes.
 local cargo={}
 local function inventory(h)
  local id=get("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_OBJECT","h->i32",h)
  if type(id)=="number" and id~=-1 then return id end
 end
 local function validBag(b)
  return exists(b.h) and get("ENTITY::GET_ENTITY_MODEL","h->u64",b.h)==b.model and inventory(b.h)==b.inv
 end
 local function attached(b)
  return get("ENTITY::IS_ENTITY_ATTACHED_TO_ENTITY","h,h->b",b.h,b.pet)
 end
 -- Same read-only GUID/record layout as the opt-in Ctrl+F6 sampler below.
 -- Refuse incomplete or unbounded trees. Never restore items by creating copies.
 local function contents(id)
  local root,record=buffer.create(32),buffer.create(128)
  if not call("INVENTORY::_INVENTORY_GET_CHARACTER_ROOT_GUID","i32,buf->",id,root) then return end
  local rootId=buffer.readstring(root,0,16)
  local zero=string.rep("\0",16)
  if rootId==zero or get("INVENTORY::INVENTORY_GET_INVENTORY_ITEM","i32,buf,buf,b->b",id,root,record,false)~=true then return nil,"no_root" end
  local rows,seen={}, {[rootId]=true}
  local function walk(parent,count,depth)
   if count>24-#rows or (depth>5 and count>0) then return false end
   local src=buffer.create(32);buffer.writestring(src,0,parent)
   for i=0,count-1 do
    if #rows>=24 then return false end
    local child=buffer.create(128)
    if get("INVENTORY::_INVENTORY_GET_INVENTORY_ITEM_CHILD","i32,buf,i32,buf->b",id,src,i,child)~=true then return false end
    local guid=buffer.readstring(child,0,16)
    if guid==zero or seen[guid] then return false end
    seen[guid]=true
    local arg=buffer.create(32);buffer.writestring(arg,0,guid)
    local qty=get("INVENTORY::_INVENTORY_GET_ITEM_QUANTITY_WITH_GUID","i32,buf,b->i64",id,arg,false)
    if type(qty)~="number" or qty<0 then return false end
    table.insert(rows,parent..guid..buffer.readstring(child,0x10,4)..buffer.readstring(child,0x24,4)..tostring(qty))
    if not walk(guid,buffer.readu32(child,0x38),depth+1) then return false end
   end
   return true
  end
  if not walk(rootId,buffer.readu32(record,0x38),1) then return end
  table.sort(rows)
  return {root=rootId,rows=rows}
 end
 local function lootCash(h)
  local v=get("ENTITY::_GET_LEFTOVER_LOOT_CASH_AMOUNT","h->i32",h)
  if type(v)=="number" and v>=0 then return v end
 end
 local function matches(b)
  if not validBag(b) or (b.loot~=nil and lootCash(b.h)~=b.loot) then return false end
  if b.snapshot.physical then return b.confirmed==true end
  local check=contents(b.inv)
  if not check or b.snapshot.root~=check.root or #b.snapshot.rows~=#check.rows then return false end
  for i,row in ipairs(check.rows) do if b.snapshot.rows[i]~=row then return false end end
  return true
 end
 local function dropOne(id,index)
  local bags=cargo[id]
  local b=bags and bags[index]
  local function forget()
   table.remove(bags,index)
   if #bags==0 then cargo[id]=nil end
  end
  if not b then return true end
  -- Keep the reservation until detachment is confirmed, even if the native threw.
  local function pending(reason)
   if not b.retry then trace("bag","release pending id="..id.." reason="..reason) end
   b.retry=A.elapsed+1
   return false
  end
  if exists(b.h)~=true then return pending("missing") end
  local objectModel=get("ENTITY::GET_ENTITY_MODEL","h->u64",b.h)
  if not objectModel then return pending("unknown") end
  if objectModel~=b.model then
   trace("bag","identity changed id="..id.." no detach")
   forget()
   return false
  end
  if b.hidden then
   if not call("ENTITY::SET_ENTITY_VISIBLE","h,b->",b.h,true) or get("ENTITY::IS_ENTITY_VISIBLE","h->b",b.h)~=true then return pending("visibility") end
   b.hidden=false
  end
  local linked=attached(b)
  if linked==nil then return pending("unconfirmed") end
  if linked then
   if not same(b.pet,b.petModel) then return pending("carrier") end
   call("ENTITY::DETACH_ENTITY","h,b,b->",b.h,true,true)
   if attached(b)~=false then return pending("detach") end
  end
  forget()
  local ok=matches(b)
  trace("bag","released id="..id.." inventory="..tostring(b.inv).." verified="..tostring(ok and not b.snapshot.physical).." sameObject="..tostring(ok))
  return ok
 end
 local function drop(id)
  local bags=cargo[id]
  if not bags then return true end
  for i=#bags,1,-1 do
   if not bags[i].retry or bags[i].retry<=A.elapsed then dropOne(id,i) end
  end
  return cargo[id]==nil
 end
 function A.bagState(id)
  if cargo[id] then
   for _,bag in ipairs(cargo[id]) do if bag.retry then return "release_pending" end end
   return "carried"
  end
  return "empty"
 end
 -- A physical duffle is independent of the legacy supply pouch.
 function A.canCarry(p)
  return M.carrierLevel(p)>0
 end
 function A.hasBagSpace(p)
  local bags=cargo[p.id]
  return A.canCarry(p) and A.bagState(p.id)~="release_pending" and (not bags or #bags<M.carrierLevel(p))
 end
 local recent,fetch,nextWatch=nil,nil,0
 local function bagNotice(ru,en)
  if V.gameui and V.gameui.notice then pcall(V.gameui.notice,"toast","Wildlife",A.lang=="en" and en or ru,nil,3) end
 end
 local function watchBag(me)
  if not me or (recent and (recent.owner~=me or recent.expires<A.elapsed)) then recent=nil end
  if not me or fetch or A.elapsed<nextWatch then return end
  nextWatch=A.elapsed+.2
  local h=get("ENTITY::_GET_ENTITY_ATTACHED_AT_SLOT","h,u32->h",me,V.joaat("human_duffle_back"))
  if not exists(h) then return end
  local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
  if not model or get("ENTITY::IS_ENTITY_AN_OBJECT","h->b",h)~=true then recent=nil;return end
  recent={owner=me,h=h,model=model,inv=inventory(h),expires=A.elapsed+60}
 end
 local function groundBag(b,me)
  if not me or me~=b.owner or not exists(b.h) or get("ENTITY::GET_ENTITY_MODEL","h->u64",b.h)~=b.model
   or get("ENTITY::IS_ENTITY_AN_OBJECT","h->b",b.h)~=true or dist(me,b.h)>12
   or get("ENTITY::IS_ENTITY_VISIBLE","h->b",b.h)~=true
   or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",b.h)~=false
   or get("ENTITY::_GET_ENTITY_ATTACHED_AT_SLOT","h,u32->h",me,V.joaat("human_duffle_back"))==b.h then return false end
  for _,kind in ipairs({"PED","VEHICLE","OBJECT"}) do
   if get("ENTITY::IS_ENTITY_ATTACHED_TO_ANY_"..kind,"h->b",b.h)~=false then return false end
  end
  local inv=inventory(b.h)
  if b.inv and b.inv~=inv then return false end
  if inv then
   for _,who in ipairs({me,get("PLAYER::_GET_PARTNER_PED","->h")}) do
    if exists(who) and get("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED","h->i32",who)==inv then return false end
   end
  end
  for _,bags in pairs(cargo) do
   for _,other in ipairs(bags) do
    if b.h==other.h or (inv and inv==other.inv) then return false end
   end
  end
  b.inv=inv
  return true
 end
 local function fit(p,a,me)
  return me and a and not a.ride and not a.pauseAt and not a.cleanup and not a.verifying and a.owner==me and a.mode~="attack"
   and same(a.h,p.model) and dist(me,a.h)<=25 and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false
   and get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)==false
 end
 local function approachBag(a,b)
  local x,y,z=coords(b.h)
  if not x then return false end
  -- VISE 1.2.1 passes GO_STRAIGHT_TO_COORD's 80-byte parameters by value in ten cells.
  local args=buffer.create(80)
  buffer.writef32(args,0,x)
  buffer.writef32(args,4,y)
  buffer.writef32(args,8,z)
  buffer.writef32(args,16,2)
  buffer.writei32(args,20,9000)
  buffer.writeu8(args,24,1)
  buffer.writef32(args,32,40000)
  local cells={}
  for offset=0,72,8 do
   cells[#cells+1]=string.format("0x%08X%08X",buffer.readu32(args,offset+4),buffer.readu32(args,offset))
  end
  if not call("0xB0E190742894A84B","h,u64,u64,u64,u64,u64,u64,u64,u64,u64,u64->",a.h,table.unpack(cells)) then return false end
  b.approach={x=x,y=y,z=z,distance=dist(a.h,b.h),checkAt=A.elapsed+2.5}
  return true
 end
 function A.fetchBag(p)
  local me=player()
  local a,b=A.active[p.id],recent
  if fetch or not A.hasBagSpace(p) then return false,"busy_fetch" end
  if not A.canCarry(p) or not fit(p,a,me) then return false,"no_carrier" end
  if not b or b.expires<A.elapsed or not groundBag(b,me) then return false,"no_ground" end
  if not all({"ENTITY::ATTACH_ENTITY_TO_ENTITY","ENTITY::DETACH_ENTITY","ENTITY::IS_ENTITY_ATTACHED_TO_ENTITY","ENTITY::SET_ENTITY_VISIBLE","ENTITY::IS_ENTITY_VISIBLE"}) then return false,"bag_error" end
  if dist(a.h,b.h)>1.6 and not approachBag(a,b) then return false,"bag_error" end
  b.id=p.id;b.pet=a.h;b.petModel=p.model;b.deadline=A.elapsed+18;b.previous=a.mode
  fetch=b;recent=nil
  trace("bag","fetch id="..p.id.." inventory="..tostring(b.inv))
  bagNotice("Питомец идёт за сумкой.","Fetching bag.")
  return true
 end
 function A.fetching(id) return fetch~=nil and fetch.id==id end
 local longBody={alligator=true,crocodile=true,caiman=true}
 local function withinReach(p,a,b)
  local distance=dist(a.h,b.h)
  b.closest=math.min(b.closest or math.huge,distance)
  if distance<=1.6 then return true end
  if not longBody[p.species] or distance>4.5 then return false end
  if not b.reach then
   b.reach=3.2
   local low,high=buffer.create(16),buffer.create(16)
   if call("MISC::GET_MODEL_DIMENSIONS","u64,buf,buf->",V.mm3_64(p.model),low,high) then
    local length=buffer.readf32(high,4)-buffer.readf32(low,4)
    if length>1 and length<12 then b.reach=math.clamp(length*.5+1,2.6,4.2) end
   end
   b.head=boneIndex(a.h,"SKEL_Head")
  end
  if type(b.head)=="number" and b.head>=0 then
   local ok,x,y,z=call("ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE","h,i32->v3",a.h,b.head)
   local u,v,w=coords(b.h)
   if ok and u and type(x)=="number" and type(y)=="number" and type(z)=="number" then
    if (x-u)^2+(y-v)^2+(z-w)^2<=1.6^2 then return true end
   end
  end
  return distance<=b.reach
 end
 local function fetchTick(me,findPet)
  watchBag(me)
  local b=fetch
  if not b then return end
  local p,a=findPet(b.id),A.active[b.id]
  local function finish(ok)
   trace("bag","fetch end id="..b.id.." success="..tostring(ok).." closest="..tostring(b.closest).." reach="..tostring(b.reach or 1.6))
   fetch=nil
   if p and a and a.h==b.pet and a.mode==b.previous and fit(p,a,me) then A.command(p,ok and "follow" or b.previous) end
   if ok then bagNotice("Сумка у питомца. G + 8 — вернуть.","Bag carried. G + 8 to return.")
   else bagNotice("Не удалось взять сумку. Проверь её на земле.","Fetch stopped. Check the bag on the ground.") end
  end
  if not p or not A.hasBagSpace(p) or not fit(p,a,me) or a.h~=b.pet or a.mode~=b.previous or A.elapsed>b.deadline or not groundBag(b,me) then return finish(false) end
  if not withinReach(p,a,b) then
   local last=b.approach
   local x,y,z=coords(b.h)
   if not x then return finish(false) end
   if not last then
    if not approachBag(a,b) then return finish(false) end
   elseif A.elapsed>=last.checkAt then
    local moved=(x-last.x)^2+(y-last.y)^2+(z-last.z)^2>.25
    local distance=dist(a.h,b.h)
    if moved or last.distance-distance<.35 then
     if not approachBag(a,b) then return finish(false) end
    else
     last.distance=distance;last.checkAt=A.elapsed+2.5
    end
   end
   return
  end
  if attached(b)~=false then return finish(false) end
  b.snapshot=b.inv and contents(b.inv) or nil
  if not b.snapshot then b.snapshot={physical=true,rows={}};b.confirmed=true end
  b.loot=lootCash(b.h)
  if not matches(b) then return finish(false) end
  local bags=cargo[b.id] or {}
  cargo[b.id]=bags
  b.offset=0
  if M.bagLimit(p)==2 then b.offset=(bags[1] and bags[1].offset<0) and .55 or -.55 end
  table.insert(bags,b)
  local sent=call("ENTITY::ATTACH_ENTITY_TO_ENTITY","h,h,i32,v3,v3,b,b,b,b,i32->",b.h,a.h,0,b.offset,0,.2,0,0,0,false,false,false,false,2)
  if sent and attached(b)==true and matches(b) then
   b.hidden=true
   if call("ENTITY::SET_ENTITY_VISIBLE","h,b->",b.h,false) and get("ENTITY::IS_ENTITY_VISIBLE","h->b",b.h)==false and matches(b) then
    trace("bag","hidden id="..b.id.." physical="..tostring(b.snapshot.physical))
    return finish(true)
   end
  end
  trace("bag","fetch rollback id="..b.id)
  dropOne(b.id,#bags);finish(false)
 end
 function A.returnBag(p)
  local id=p.id
  if not cargo[id] then return false,"bag_missing" end
  local index=#cargo[id]
  local physical=cargo[id][index].snapshot.physical
  if dropOne(id,index) then return true,physical and "physical_drop" or "dropped" end
  return false,"bag_error"
 end
 local function gear(findPet)
  local me=player()
  fetchTick(me,findPet)
  for id,bags in pairs(cargo) do
   local a=A.active[id]
   for i=#bags,1,-1 do
    local b=bags[i]
    if b.retry then
     if A.elapsed>=b.retry then dropOne(id,i) end
    elseif me and me~=b.owner then
     trace("bag","hero changed id="..id);dropOne(id,i)
    elseif not (a and a.pauseAt) and (not a or a.h~=b.pet or not same(a.h,a.model) or not validBag(b) or attached(b)~=true or dist(a.owner,a.h)>45) then
     dropOne(id,i)
    end
   end
  end
 end
 if V.on_unload then V.on_unload(function(reason)
  A.hideInteraction()
  pcall(clearPresentation,reason)
  if N.available() then for id in pairs(cargo) do drop(id) end end
  if N.available() then
   for _,a in pairs(A.active) do if a.ride then A.releaseAttachedRide(a,true,"unload") end end
  end
  if reason~="shutdown" then
   A.stopTrick(nil,"unload")
   A.stopRifle()
   A.cancelCalming()
   for id in pairs(A.active) do A.undoAdopt(id,true) end
   A.releaseHome()
   for id,r in pairs(A.pending) do
    local ok,state,h=call("VISE::_CREATE_RESULT","u32->i32,h",r.request)
    if ok and state==2 and same(h,r.model) then A.removeSpawn(h,r.model)
    else trace("unload","unconfirmed request id="..id) end
    call("VISE::_CREATE_RELEASE","u32->",r.request)
   end
  end
 end) end
 local buf=buffer.create(16)
 function A.distance(c) return dist(c.h,player()) end
 function A.focus()
  if get("PLAYER::GET_PLAYER_INTERACTION_TARGET_ENTITY","i32,buf,b,b->b",0,buf,false,false)==true then return buffer.readstring(buf,0,16) end
 end

 -- Recheck identity on every retry. Never touch a replacement entity.
 local function recover(r)
  if not N.available() then return false end
  if not same(r.h,r.model) then
   if exists(r.h)==true and knownDifferent(r.h,r.model) then
    trace("restore","different_model skip="..r.model)
    return true
   end
   return false
  end
  if r.clear and call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",r.h,true,false) then r.clear=false end
  if get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",r.h)~=r.old then
   call("PED::SET_PED_RELATIONSHIP_GROUP_HASH","h,u32->",r.h,r.old)
  end
  if get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",r.h)~=r.blocked then
   call("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h,b->",r.h,r.blocked)
  end
  return not r.clear and get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",r.h)==r.old
   and get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",r.h)==r.blocked
 end
 local function restore(h,old,blocked,model,clear)
  local r={h=h,old=old,blocked=blocked,model=model,clear=clear,tries=0,at=A.elapsed+.5}
  if recover(r) then trace("restore","ok model="..model);return end
  restoring[h]=r
  trace("restore","pending model="..model)
 end
 local function retryRestore()
  for h,r in pairs(restoring) do
   if A.elapsed>=r.at then
    r.at=A.elapsed+1; r.tries+=1
    if recover(r) then restoring[h]=nil;trace("restore","resolved model="..r.model)
    elseif r.tries>=20 then
     trace("restore","unconfirmed model="..r.model)
     restoring[h]=nil
    end
   end
  end
 end
 local function friendly(h,me)
  local group=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",me)
  if type(group)~="number" or group==0 then return false end
  if not call("PED::SET_PED_RELATIONSHIP_GROUP_HASH","h,u32->",h,group) then return false end
  if not call("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h,b->",h,true) then return false end
  if not call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",h,true,false) then return false end
  return get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",h)==group and get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",h)==true
 end
 local function follow(h,me,p,temporary)
  local n=p.id%3; local offset=(n-1)*1.5
  local range=math.max(1.0,2.4-.18*p.levels.trust-.10*p.levels.social+(p.temperament=="shy" and .65 or p.temperament=="loyal" and -.3 or 0))
  return call("TASK::TASK_FOLLOW_TO_OFFSET_OF_ENTITY","h,h,v3,f32,i32,f32,b,b,b,b,b->",h,me,offset,-2.5-n*.65,0,M.speed(p),temporary and 3000 or -1,range,true,false,false,false,false)
 end
 -- Read-only native itemset query. Exact hashes avoid ITEMSET/ITEMSETS namespace mismatch.
 -- Selector 1 (peds) is an in-game compatibility assumption; if no candidate, sample closest-ped.
 local H={create="0xCCDFF9A55E50E9F7",near="0xF9ACE1E1A64A83B4",size="0x539FE756AA0D1C8A",index="0xF05489EDD8A5D1D3",ped="0xBF98232BC004EAAC",destroy="0xEFAB646D8ED43960"}
 local function itemset(x,y,z,visit,info,radius)
  local set=get(H.create,"b->i32",true)
  if type(set)~="number" or set<=0 then return false end
  local ok,success=pcall(function()
   local queried,count=call(H.near,"v3,f32,i32,i32->i32",x,y,z,radius or C.tameRadius,set,1)
   if not queried or type(count)~="number" or count<0 then return false end
   local n=get(H.size,"i32->i32",set)
   if type(n)~="number" or n<0 then return false end
   info.itemset=n
   for i=0,math.min(n,64)-1 do
    local item=get(H.index,"i32,i32->i32",i,set)
    if type(item)=="number" and item~=0 then
     local h=get(H.ped,"i32->h",item); visit(h)
    end
   end
   return true
  end)
  call(H.destroy,"i32->",set)
  if not ok then V.log("Wildlife itemset scan: "..tostring(success)) end
  return ok and success==true
 end
 local function eligibility(h,me,entry,radius)
  if not exists(h) or h==me or not entry then return "no_animal" end
  if restoring[h] then return "cleanup" end
  local dead=get("ENTITY::IS_ENTITY_DEAD","h->b",h)
  if dead==true then return "animal_dead" elseif dead~=false then return "game_not_ready" end
  if dist(h,me)>(radius or C.tameRadius) then return "animal_outside" end
  
  for _,original in pairs(A.home) do if original==h then return "already_owned" end end
  for _,v in pairs(A.active) do if v.h==h then return "already_owned" end end
  if not A.visible(h) then return "animal_not_visible" end
  if A.blocked(entry.species) then return "predator_locked" end
  if get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==nil then return "combat_unknown" end
 end
 -- Laird 350 in the 1.0.2.1 live weapon catalog.
 do
  local base,standard=0x13A8DC79,0x4C98087B
  local name="weaponspec_wildlife_laird_350"
  local custom=V.joaat(name)
  local attackKey,reloadKey=V.joaat("INPUT_ATTACK"),V.joaat("INPUT_RELOAD")
  local sleeping={}
  local weapon,aim,guid=buffer.create(4),buffer.create(16),buffer.create(16)
  local registered=false
  local storePrice=500
  local nextTry=0
  local loaded=buffer.create(4)
  local reloadAt,nextClipCheck=0,0
  local equipped=false
  local ray=nil
  local tunedClip,tunedDamage,safeDart=false,false,false
  local hit,point,normal,entity=buffer.create(16),buffer.create(32),buffer.create(32),buffer.create(16)
  local function clipCount(me)
   if get("WEAPON::GET_AMMO_IN_CLIP_BY_INVENTORY_UID","h,buf,buf->b",me,loaded,guid)==true then
    return buffer.readi32(loaded,0)
   end
  end
  -- Registration creates a private item. Nothing is published to a shop,
  -- shop collection, item set or price table. Standard Laird stays untouched.
  local function zeroDamage()
   local tuning=V.weapon and V.weapon.tuning
   local actual=tuning and optional(tuning.get_field,custom,"damage")
   return type(actual)=="table" and actual.value==0
  end
  local function register()
   if registered and safeDart or A.elapsed<nextTry then return end
   nextTry=A.elapsed+5
   if not V.weapon or not V.weapon.can_register or not V.weapon.can_register() then return end
   local source=V.weapon.find(base)
   if not source or source.default_ammo~=standard or source.group~="GROUP_SNIPER" then return end
   if custom==base or custom==0 then return end
   if not registered then
    local ok,info=V.weapon.register({name=name,spec=name,template=base,label="Wildlife Laird 350",droppable=true})
    if not ok or type(info)~="table" or info.weapon_hash~=custom
     or (info.item_hash or info.spec_hash)~=custom or (info.template_weapon_hash~=base and info.template_spec_hash~=base) then
     trace("rifle","registration unavailable")
     return
    end
    registered=true
   end
   local tuning=V.weapon.tuning
   if tuning and tuning.set_field and tuning.reset_field then
    tunedDamage=optional(tuning.set_field,custom,"damage",0)==true or tunedDamage
    safeDart=zeroDamage()
    tunedClip=optional(tuning.set_field,custom,"clip_size",1)==true or tunedClip
    trace("rifle","private registration zero_damage="..tostring(safeDart).." single_clip="..tostring(tunedClip))
   end
  end

  -- A receipt and a physical inventory entry are different. The game
  -- completes grants asynchronously. Never grant from a poll or a save load.
  local pending={}
  local function inInventory(me)
   return get("WEAPON::HAS_PED_GOT_WEAPON","h,u32,i32,b->b",me,custom,0,false)
  end
  function A.rifleState(licenses,displayOnly)
   local hero=A.heroKey()
   local me=player()
   local status={price=storePrice,hero=hero,paid=hero and licenses and licenses[hero]==true or false}
   if not me or not hero or not registered then return status end
   local owned=inInventory(me)
   status.owned=owned==true
   status.dartPrice=50
   status.dartPack=10
   if status.owned then status.darts=A.dartCount(hero,me) end
   if status.owned and pending[hero] then
    trace("rifle","inventory confirmed hero="..hero)
    pending[hero]=nil
   end
   status.pending=pending[hero]~=nil and A.elapsed<pending[hero]
   status.available=owned==false and not status.pending and not A.storyBusy and safeDart
    and get("ENTITY::IS_ENTITY_DEAD","h->b",me)==false
    and (displayOnly or (has("VISE::_GIVE_ITEM_TO_PED") and has("PLAYER::DISABLE_PLAYER_FIRING")
     and has("PAD::DISABLE_CONTROL_ACTION") and zeroDamage()))
   return status
  end
  function A.issueRifle(licenses,hero)
   -- The purchase handler just verified the live zero-damage field.
   -- Recheck the holder and inventory after saving without walking the catalog again.
   local status=A.rifleState(licenses,true)
   if hero~=status.hero or not status.paid then return false,"refresh" end
   if status.owned then return true,"rifle_owned" end
   if status.pending then return true,"rifle_pending" end
   local me=player()
   if not me or not status.available then return false,"rifle_retry" end
   -- fit 0 keeps existing equipment. Never swap, drop or remove another gun.
   pending[hero]=A.elapsed+10
   local accepted=get("VISE::_GIVE_ITEM_TO_PED","h,u32,i32,i32->i32",me,custom,1,0)
   trace("rifle","grant hero="..hero.." accepted="..tostring(accepted))
   if inInventory(me)==true then
    pending[hero]=nil
    trace("rifle","inventory confirmed hero="..hero)
    return true,"rifle_owned"
   end
   if accepted==0 then pending[hero]=nil;return false,"rifle_retry" end
   return true,"rifle_pending"
  end
  local function animalTarget(me,h)
   return h~=me and exists(h)==true
    and get("ENTITY::IS_ENTITY_A_PED","h->b",h)==true
    and get("PED::IS_PED_A_PLAYER","h->b",h)==false
    and get("ENTITY::GET_IS_ANIMAL","h->b",h)==true
    and models[hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))]~=nil
  end
  -- Track the impact in the local frame of the nearest animal bone.
  local flight=nil
  local pins={}
  local function vec(x,y,z)
   if type(x)=="number" and type(y)=="number" and type(z)=="number"
    and math.abs(x)<32768 and math.abs(y)<32768 and math.abs(z)<32768 then return {x,y,z} end
  end
  local function vcall(n,s,...)
   local ok,x,y,z=call(n,s,...)
   if ok then return vec(x,y,z) end
  end
  local function add(p,v,t)
   return {p[1]+v[1]*t,p[2]+v[2]*t,p[3]+v[3]*t}
  end
  local function delta(p,q)
   local v=add(p,q,-1)
   return v,math.sqrt(v[1]^2+v[2]^2+v[3]^2)
  end
  local function bone(h,i)
   if type(i)=="number" and i>=0 then
    return vcall("ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE","h,i32->v3",h,i)
   end
  end
  local function muzzle(me,x,y,z,offset)
   local gun=get("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX","h,i32->h",me,0)
   local center=vec(coords(me))
   if center then
    for _,pair in ipairs({{gun,"gun_muzzle"},{gun,"Gun_Muzzle"},{me,"SKEL_R_Hand"}}) do
     local h=pair[1]
     if exists(h) then
      local p=bone(h,boneIndex(h,pair[2]))
      if p then
       local _,d=delta(p,center)
       if d<2.8 and d>.02 then return h==me and add(p,offset,.72) or p end
      end
     end
    end
   end
   return add({x,y,z},offset,.75)
  end
  local function toLocal(h,p)
   return vcall("ENTITY::GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS","h,v3->v3",h,p[1],p[2],p[3])
  end
  local function toWorld(h,p)
   return vcall("ENTITY::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS","h,v3->v3",h,p[1],p[2],p[3])
  end
  local function pin(f)
   local h=f.h
   if not exists(h) or get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then return end
   f.model=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
   local at=toLocal(h,f.dest)
   if not at then return end
   f.at=at
   f.rear=toLocal(h,add(f.dest,f.axis,.12))
   local best=.8
   for _,name in ipairs({"SKEL_Head","SKEL_Neck_1","SKEL_Spine2","SKEL_Spine0","SKEL_Pelvis","SKEL_L_UpperArm","SKEL_R_UpperArm","SKEL_L_Thigh","SKEL_R_Thigh","SKEL_Tail1"}) do
    local i=boneIndex(h,name)
    local p=bone(h,i)
    if p then
     local _,d=delta(p,f.dest)
     if d<best then
      local b=toLocal(h,p)
      if b then best=d;f.index=i;f.shift=delta(at,b) end
     end
    end
   end
  end
  local function position(f)
   if not f.at then return f.dest,f.axis end
   local p=toWorld(f.h,f.at)
   if not p then return f.dest,f.axis end
   local axis=f.axis
   if f.rear then
    local rear=toWorld(f.h,f.rear)
    if rear then
     local diff,len=delta(rear,p)
     if len>.01 then axis={diff[1]/len,diff[2]/len,diff[3]/len} end
    end
   end
   local b=bone(f.h,f.index)
   if b then
    local localBone=toLocal(f.h,b)
    if localBone then p=toWorld(f.h,add(localBone,f.shift,1)) or p end
   end
   return p,axis
  end
  -- World props only. No UI primitives or manual visibility tests.
  local spare,layout,nextSpare=nil,nil,0
  local pending={}
  local failedModels={}
  local function dartSpec(name)
   local spec={name=name,axis=2,offset=0}
   if name=="wildlife_dart" then return spec end
   local low,high=buffer.create(16),buffer.create(16)
   if not call("MISC::GET_MODEL_DIMENSIONS","u64,buf,buf->",V.mm3_64(name),low,high) then return spec end
   local length=0
   for axis=1,3 do
    local i=(axis-1)*4
    local minPos=buffer.readf32(low,i)
    local maxPos=buffer.readf32(high,i)
    local span=maxPos-minPos
    if span>length and span<1 then
     length=span
     spec.axis=axis
     -- Point the nearest end at the hit if the prop pivots around its tip.
     spec.reverse=math.abs(minPos)<span*.15 and math.abs(maxPos)>span*.75
     spec.offset=(spec.reverse and -minPos or maxPos)-math.min(.025,span*.16)
    end
   end
   trace("dart3d",string.format("%s axis=%d reverse=%s length=%.3f offset=%.3f",
    name,spec.axis,tostring(spec.reverse),length,spec.offset))
   return spec
  end
  local function rejectModel(name)
   failedModels[name]=A.elapsed+60
   layout=nil
   nextSpare=A.elapsed+.2
   trace("dart3d","trying next model after "..name)
  end
  local function chooseParts()
   if layout then return layout end
   if not all({"VISE::_CREATE_OBJECT_TRACKED","VISE::_CREATE_RESULT","VISE::_CREATE_RELEASE",
    "ENTITY::SET_ENTITY_ROTATION","ENTITY::SET_ENTITY_COORDS_NO_OFFSET","ENTITY::SET_ENTITY_COLLISION",
    "ENTITY::FREEZE_ENTITY_POSITION","OBJECT::DELETE_OBJECT","ENTITY::SET_ENTITY_VISIBLE"}) then return end
   for _,name in ipairs({"prop_am_cs_tranqdart_01a","wildlife_dart","prop_am_cs_dart_01a"}) do
    if A.elapsed>=(failedModels[name] or 0) and get("STREAMING::IS_MODEL_VALID","u64->b",V.mm3_64(name))==true then
     layout={dartSpec(name)}
     return layout
    end
   end
  end
  local function removePart(part)
   if part.obj and same(part.obj,part.spec.name) then
    call("ENTITY::SET_ENTITY_VISIBLE","h,b->",part.obj,false)
    call("OBJECT::DELETE_OBJECT","buf->",buffer.fromstring(part.obj))
   end
   part.obj=nil
  end
  local function discard(f)
   if not f or not f.parts then return end
   for _,part in ipairs(f.parts) do
    part.retired=true
    removePart(part)
   end
   f.parts=nil
  end
  local function pollParts(stop)
   for id,part in pairs(pending) do
    local ok,state,h=call("VISE::_CREATE_RESULT","u32->i32,h",id)
    if ok and state==2 and same(h,part.spec.name) then
     part.obj=h
     call("ENTITY::SET_ENTITY_VISIBLE","h,b->",h,false)
     call("ENTITY::SET_ENTITY_COLLISION","h,b,b,b->",h,false,false,false)
     call("ENTITY::FREEZE_ENTITY_POSITION","h,b->",h,true)
     if part.retired or stop then removePart(part) end
    elseif state==1 and not stop and A.elapsed<part.deadline then
     continue
    else
     part.failed=true
     if not stop and not part.retired then rejectModel(part.spec.name) end
     trace("dart3d","spawn failed "..part.spec.name.." state="..tostring(state))
    end
    call("VISE::_CREATE_RELEASE","u32->b",id)
    pending[id]=nil
   end
  end
  local function prepare(me)
   if spare and spare.parts then
    for _,part in ipairs(spare.parts) do
     if part.failed or (part.obj and not same(part.obj,part.spec.name)) then discard(spare);spare=nil;break end
    end
   end
   if spare or A.elapsed<nextSpare then return end
   nextSpare=A.elapsed+2
   local specs=chooseParts()
   if not specs then trace("dart3d","no usable model");nextSpare=A.elapsed+15;return end
   local x,y,z=coords(me)
   if not x then return end
   spare={parts={}}
   for _,spec in ipairs(specs) do
    local id=get("VISE::_CREATE_OBJECT_TRACKED","u64,v3,b->u32",V.mm3_64(spec.name),x,y,z-8,false)
    if type(id)~="number" or id<=0 then
     rejectModel(spec.name)
     discard(spare)
     spare=nil
     return
    end
    local part={spec=spec,deadline=A.elapsed+12}
    pending[id]=part
    table.insert(spare.parts,part)
   end
  end
  local function place(f,p,a)
   if not f.parts then return end
   for _,part in ipairs(f.parts) do
    if part.failed then discard(f);return end
    if not part.obj then return end
    if not same(part.obj,part.spec.name) then discard(f);return end
   end
   local yaw=math.atan2(a[1],-a[2])
   local pitch=math.asin(math.clamp(-a[3],-1,1))
   for _,part in ipairs(f.parts) do
    local spec,h=part.spec,part.obj
    local q=add(p,a,spec.offset)
    local angle,roll,heading=pitch,0,yaw
    if spec.reverse then angle=-angle;heading+=math.pi end
    if spec.axis==1 then
     roll=-angle
     angle=0
     heading+=math.pi/2
    elseif spec.axis==3 then
     angle-=math.pi/2
    end
    call("ENTITY::SET_ENTITY_ROTATION","h,v3,i32,b->",h,angle,roll,heading,2,true)
    call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET","h,v3,b,b,b,f32->",h,q[1],q[2],q[3],false,false,false,0)
    if not part.shown then
     call("ENTITY::SET_ENTITY_VISIBLE","h,b->",h,true)
     part.shown=true
     trace("dart3d","placed "..spec.name)
    end
   end
  end
  local function wake(h,r)
   sleeping[h]=nil
   if same(h,r.model) then restore(h,r.old,r.blocked,r.model,true) end
  end
  function A.wakeDarts()
   discard(flight);flight=nil
   discard(spare);spare=nil
   for _,f in pairs(pins) do discard(f) end
   pins={}
   for h,r in pairs(sleeping) do wake(h,r) end
  end
  function A.endDart(h)
   local r=sleeping[h]
   if r then wake(h,r) end
  end
  function A.nearSleeper(me)
   local best,range=nil,3.01
   for h,r in pairs(sleeping) do
    if same(h,r.model) then
     local gap=dist(me,h)
     if gap<range then best=h;range=gap end
    end
   end
   return best
  end
  local function sedate(me,h,direct)
   if not animalTarget(me,h) then return false,"not_animal" end
   if sleeping[h] then return false,"sleeping" end
   local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
   local entry=models[hashkey(model)]
   if not entry then return false,"unknown_model="..tostring(model) end
   local reason=eligibility(h,me,entry,math.huge)
   if reason then return false,reason end
   if A.storyBusy or A.calming and A.calming.h==h then return false,"busy" end
   if get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then return false,"not_animal" end
   local managed=get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)
   if managed==nil then return false,"ownership_unknown" end
   -- The ray already hit this animal first. Only indirect aim needs another visibility test.
   if not direct and get("ENTITY::HAS_ENTITY_CLEAR_LOS_TO_ENTITY","h,h,b,b->b",me,h,true,false)~=true then
    return false,"blocked"
   end
   trace("dart","target="..entry.model.." managed="..tostring(managed).." direct="..tostring(direct))
   local old=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",h)
   local blocked=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",h)
   if type(old)~="number" or type(blocked)~="boolean" then return false,"ai_unknown" end
   local r={model=entry.model,old=old,blocked=blocked,owner=me,expires=A.elapsed+60,check=A.elapsed+.5}
   r.hitHealth=get("ENTITY::GET_ENTITY_HEALTH","h->i32",h)
   sleeping[h]=r
   if not friendly(h,me) then wake(h,r);return false,"calm_failed" end
   local ko=has("TASK::TASK_KNOCKED_OUT") and call("TASK::TASK_KNOCKED_OUT","h,i32,b->",h,60000,false)
   if ko and has("TASK::_TASK_KNOCKED_OUT_SET_DURATION") then
    call("TASK::_TASK_KNOCKED_OUT_SET_DURATION","h,i32->",h,60000)
   elseif not ko and not call("TASK::TASK_STAND_STILL","h,i32->",h,60000) then
    wake(h,r)
    return false
   end
   -- Scripted dart hit: bypass weapon headshot multipliers and leave the last HP.
   local hp=r.hitHealth
   if type(hp)=="number" and hp>1 and get("ENTITY::IS_ENTITY_DEAD","h->b",h)==false
    and get("ENTITY::GET_ENTITY_HEALTH","h->i32",h)==hp then
    local zero="0x0000000000000000"
    call("ENTITY::SET_ENTITY_HEALTH","h,i32,u64,u64,b,b->",h,hp-1,zero,zero,false,false)
   end
   trace("dart","model="..entry.model.." knockout="..tostring(ko))
   return true
  end
  local function updateSleep()
   if not N.available() then return end
   if A.storyBusy then A.wakeDarts();return end
   for h,r in pairs(sleeping) do
    if A.elapsed>=r.check then
     r.check=A.elapsed+.5
     if r.hitHealth~=nil and same(h,r.model) then
      trace("dart","health at hit="..tostring(r.hitHealth).." after="..tostring(get("ENTITY::GET_ENTITY_HEALTH","h->i32",h)))
      r.hitHealth=nil
     end
     if not same(h,r.model) then sleeping[h]=nil
     elseif A.elapsed>=r.expires or player()~=r.owner or get("ENTITY::IS_ENTITY_DEAD","h->b",h)~=false then wake(h,r)
     elseif get("PED::IS_PED_IN_COMBAT","h,h->b",h,r.owner)==true then
      friendly(h,r.owner)
      call("TASK::TASK_STAND_STILL","h,i32->",h,math.ceil((r.expires-A.elapsed)*1000))
     end
    end
   end
  end
  function A.stopRifle()
   A.dartHUD=nil
   if tunedDamage then
    optional(V.weapon.tuning.reset_field,custom,"damage")
    tunedDamage=false
    safeDart=false
   end
   if tunedClip then
    optional(V.weapon.tuning.reset_field,custom,"clip_size")
    tunedClip=false
   end
   ray=nil
   A.wakeDarts()
   pollParts(true)
  end
  -- Resolve the first object under the reticle without blocking the render thread.
  local function finishShot(me,h,direct)
   local asleep,reason=sedate(me,h,direct)
   trace("rifle","shot target="..tostring(exists(h)).." sedated="..tostring(asleep).." reason="..tostring(reason or "-"))
   if asleep then
    bagNotice("60 с на приручение · Ctrl+T","60 s to tame · Ctrl+T")
   else
    if reason=="sleeping" then
     bagNotice("Уже усыплено · Ctrl+T","Already sedated · Ctrl+T")
    elseif reason=="animal_dead" then
     bagNotice("Животное погибло","Animal is dead")
    else
     bagNotice("Дротик не подействовал","Dart missed or target unavailable")
    end
   end
  end
  local function launch(r,h,dest,direct)
   if h and not animalTarget(r.owner,h) then h=nil end
   if not dest or not r.src then finishShot(r.owner,h,direct);return end
   local diff,len=delta(r.src,dest)
   if len<.01 then finishShot(r.owner,h,direct);return end
   local f={src=r.src,dest=dest,axis={diff[1]/len,diff[2]/len,diff[3]/len},
    start=A.elapsed,duration=math.clamp(len/80,.105,.48),owner=r.owner,h=h,direct=direct}
   if h then pin(f) end
   flight=f
   if spare then f.parts=spare.parts;spare=nil;nextSpare=A.elapsed+.75 end
   place(f,f.src,f.axis)
  end
  local function checkRay()
   pollParts(false)
   for h,f in pairs(pins) do
    if A.elapsed>=f.expires or not same(h,f.speciesModel) or f.owner~=player() then discard(f);pins[h]=nil
    elseif f.parts then place(f,position(f)) end
   end
   if flight then
    local f=flight
    if A.storyBusy or f.owner~=player() or (f.model and (not exists(f.h) or get("ENTITY::GET_ENTITY_MODEL","h->u64",f.h)~=f.model)) then
     discard(f);flight=nil;return
    end
    local t=math.clamp((A.elapsed-f.start)/f.duration,0,1)
    local dest=position(f)
    place(f,add(f.src,delta(dest,f.src),t),f.axis)
    if t<1 then return end
    flight=nil
    local old=f.h and sleeping[f.h]
    finishShot(f.owner,f.h,f.direct)
    if f.h and not old and sleeping[f.h] then
     f.expires=sleeping[f.h].expires
     f.speciesModel=sleeping[f.h].model
     discard(pins[f.h]);pins[f.h]=f
    else discard(f) end
    return
   end
   if not ray then return end
   local r=ray
   if A.storyBusy or r.owner~=player() then ray=nil;return end
   local status=get("SHAPETEST::GET_SHAPE_TEST_RESULT","i32,buf,buf,buf,buf,b->i32",
    r.id,hit,point,normal,entity,false)
   if status==1 and A.elapsed<r.timeout then return end
   ray=nil
   if status==2 then
    local h=buffer.readi32(hit,0)~=0 and buffer.readstring(entity,0,16) or nil
    local dest=buffer.readi32(hit,0)~=0 and vec(buffer.readf32(point,0),buffer.readf32(point,4),buffer.readf32(point,8)) or r.far
    launch(r,h,dest,true)
   else
    launch(r,r.target,exists(r.target) and vec(coords(r.target)) or r.far,false)
   end
  end
  local function fire(me)
   if V.audio and V.audio.play then optional(V.audio.play,"wildlife_dart.wav")
   elseif V.gameui then optional(V.gameui.sound,"wildlife_dart.wav") end
   local target
   for _,native in ipairs({"PLAYER::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT","PLAYER::GET_PLAYER_TARGET_ENTITY"}) do
    if get(native,"i32,buf->b",0,aim)==true then
     local h=buffer.readstring(aim,0,16)
     if exists(h) then target=h;break end
    end
   end
   local ok,x,y,z=call("CAMERA::GET_GAMEPLAY_CAM_COORD","->v3")
   local rot,pitch,_,yaw=call("CAMERA::GET_GAMEPLAY_CAM_ROT","i32->v3",2)
   if ok and rot and type(x)=="number" and type(pitch)=="number" and type(yaw)=="number" then
    local horizontal=math.cos(pitch)*1000
    local id=get("SHAPETEST::START_SHAPE_TEST_LOS_PROBE","v3,v3,i32,h,i32->i32",
     x,y,z,x-math.sin(yaw)*horizontal,y+math.cos(yaw)*horizontal,z+math.sin(pitch)*1000,-1,me,4)
    if type(id)=="number" and id~=0 then
     local dir={-math.sin(yaw)*horizontal*.001,math.cos(yaw)*horizontal*.001,math.sin(pitch)}
     ray={id=id,owner=me,target=target,timeout=A.elapsed+.4,src=muzzle(me,x,y,z,dir),far=add({x,y,z},dir,40)}
     return
    end
   end
   finishShot(me,target)
  end
  local function setClip(me,count)
   get("WEAPON::SET_AMMO_IN_CLIP","h,buf,i32->b",me,guid,count)
   return clipCount(me)==count
  end
  local function reserve(me)
   return get("WEAPON::GET_PED_AMMO_BY_TYPE","h,u32->i32",me,standard)
  end
  -- One migration per hero. Purchases use the payment journal; usage is a small separate save.
  local offsets={}
  function A.dartCount(hero,me)
   if not hero or not me then return end
   if offsets[hero]==nil then
    local ok,v=pcall(V.storage.get,"dart_offset_"..hero)
    if not ok then return end
    if v==nil then
     local read,debt=pcall(V.storage.get,"dart_debt_"..hero)
     local total=reserve(me)
     if not read or (debt~=nil and type(debt)~="number") or not total or total<0 then return end
     v=math.max(0,total-(debt or 0))
     if optional(V.storage.set,"dart_offset_"..hero,v)~=true then return end
    end
    if type(v)~="number" or v%1~=0 then return end
    offsets[hero]=v
   end
   return math.max(0,offsets[hero]+(A.dartCredits and A.dartCredits(hero) or 0))
  end
  local function rifleTick(heldBy)
   if not N.available() then return end
   register()
   updateSleep()
   checkRay()
   local me=player()
   if not me or me~=heldBy then
    if spare then discard(spare);spare=nil;nextSpare=0 end
    equipped=false;return
   end
   if not registered or A.storyBusy or not V.input then return end
   local hero=A.heroKey()
   A.dartHUD=A.dartCount(hero,me)
   local pressed=optional(V.input.just_pressed,0x01)==true and optional(V.input.is_down,0x02)==true
   -- Registration verifies zero damage. guardedTick blocks native fire on every frame.
   if not safeDart then
    if pressed then bagNotice("Дротик отключён: урон не обнулён","Dart disabled: zero damage unconfirmed") end
    return
   end
   if not ray and not flight and (not spare or not equipped or A.elapsed>=nextClipCheck) then prepare(me) end
   if equipped and not pressed and A.elapsed<nextClipCheck then return end
   if A.elapsed<reloadAt then return end
   nextClipCheck=A.elapsed+.25
   if get("WEAPON::_GET_CURRENT_PED_WEAPON_GUID","h,buf->b",me,guid)~=true then return end
   if get("WEAPON::_GET_CURRENT_AMMO_TYPE_FROM_GUID","h,buf->u32",me,guid)~=standard then
    if pressed then bagNotice("Выбери обычные патроны Laird 350","Select standard Laird 350 ammo") end
    return
   end
   local count=clipCount(me)
   if not count then return end
   if not equipped then
    equipped=true
    trace("rifle","dart mode · scripted trigger · loaded="..count)
    bagNotice("Дротики · ПКМ + ЛКМ","Darts · RMB + LMB")
   end
   if count>1 then
    local stock=reserve(me)
    if not stock or stock<0 or count<0 then return end
    if not setClip(me,1) then return end
    local after=reserve(me)
    trace("rifle","clip "..count.." -> 1 ammo "..stock.." -> "..tostring(after))
    -- Restore only a loss measured across this exact clip change.
    if count>1 and after and after>=0 and after==stock-(count-1) then
     call("WEAPON::SET_PED_AMMO_BY_TYPE","h,u32,i32,u32->",me,standard,stock,0xE5191663)
     trace("rifle","clip restore requested="..stock)
     reloadAt=A.elapsed+.5
     nextClipCheck=reloadAt
     return
    end
   end
   if not pressed or ray or flight or wheel.open then return end
   local phone=V.gameui and V.gameui.phone
   if phone and phone.is_open and phone.is_open() then return end
   -- Don't spend a dart on a person under the reticle. The first ray hit
   -- and final target are checked independently, including after a switch.
   if get("PLAYER::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT","i32,buf->b",0,aim)==true then
    local target=buffer.readstring(aim,0,16)
    if exists(target) and get("ENTITY::IS_ENTITY_A_PED","h->b",target)==true and not animalTarget(me,target) then
     bagNotice("Дротики действуют только на животных","Darts only work on animals")
     return
    end
   end
   if not A.dartHUD or A.dartHUD<1 then
    bagNotice("Нет дротиков · Магазин Wildlife","No darts · Wildlife shop")
    return
   end
   local value=offsets[hero]-1
   if optional(V.storage.set,"dart_offset_"..hero,value)~=true then
    bagNotice("Не удалось сохранить расход","Could not save dart use")
    return
   end
   offsets[hero]=value
   A.dartHUD-=1
   if A.lastDartDraw==tostring(A.dartHUD+1).."true" then A.showDartCount(A.dartHUD)
   else bagNotice("Осталось дротиков: "..A.dartHUD,"Darts left: "..A.dartHUD) end
   reloadAt=A.elapsed+1.6
   nextClipCheck=reloadAt
   fire(me)
  end
  local function guardedTick()
   if not N.available() then return end
   -- Suppress stock gunfire before any streaming, audio or dart work.
   local me=player()
   local holder
   if me and get("WEAPON::GET_CURRENT_PED_WEAPON","h,buf,i32,b->b",me,weapon,0,false)==true
    and buffer.readu32(weapon,0)==custom then
    local blocked=call("PLAYER::DISABLE_PLAYER_FIRING","i32,b->",0,true)
    local attack=call("PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",0,attackKey,true)
    call("PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",0,reloadKey,true)
    if blocked and attack then holder=me end
   end
   rifleTick(holder)
  end
  function A.updateRifle()
   A.dartHUD=nil
   local ok,err=pcall(guardedTick)
   if not ok and A.rifleError~=err then
    trace("rifle",tostring(err))
    A.rifleError=err
   end
  end
 end
 local promptOK,Prompt=pcall(require,"prompt_helpers")
 local target,prompt,checkAt,hintAt=nil,nil,0,0
 local nearbyAt,nearbyTarget=0,nil
 function A.hideInteraction()
  if prompt then pcall(Prompt.remove,prompt) end
  target=nil; prompt=nil
 end
 local function nearbyAnimal(me)
  local x,y,z=coords(me)
  if not x then return end
  local nearby,seen={},{}
  local queried=itemset(x,y,z,function(h)
   if not h or seen[h] or not exists(h) or dist(me,h)>3 then return end
   seen[h]=true
   if get("ENTITY::GET_IS_ANIMAL","h->b",h)==true or models[hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))] then
    table.insert(nearby,h)
   end
  end,{})
  if #nearby==1 then return nearby[1] end
  if #nearby>1 then return nil,"ambiguous" end
  if not queried then
   local b=buffer.create(16)
   if get("PED::GET_CLOSEST_PED","v3,f32,b,b,buf,b,b,b,b->b",x,y,z,3,true,false,b,false,false,false,false)==true then
    local h=buffer.readstring(b,0,16)
    if h~=me and exists(h) and models[hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))] then return h end
   end
  end
  return nil,"no_animal"
 end
 function A.interact(enabled,lang,blockedReason)
  local input=V.input
  local key=input and optional(input.just_pressed,0x54)==true
  local hotkey=key and optional(input.is_down,0x11)==true
  if not enabled or not N.available() or A.ready<C.minimumReady then
   A.hideInteraction()
   if hotkey then return false,blockedReason or "game_not_ready" end
   return
  end
  local phone=V.gameui and V.gameui.phone
  if phone and phone.is_open and phone.is_open() then A.hideInteraction(); return end
  local aiming=input and optional(input.is_down,0x02)==true
  local nearbyReason
  local h=A.focus()
  if hotkey and not exists(h) then
   local me=player()
   if me then h=A.nearSleeper(me) end
  end
  if h and not exists(h) then h=nil end
  if hotkey and h and not models[hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))] and get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then h=nil end
  if not h and (aiming or hotkey) then
   if hotkey or A.elapsed>=nearbyAt then
    nearbyAt=A.elapsed+.2
    local me=player()
    if me then nearbyTarget,nearbyReason=nearbyAnimal(me) else nearbyTarget=nil end
   end
   h=nearbyTarget
  end
  if not h or not exists(h) then
   A.hideInteraction(); checkAt=A.elapsed+.15
   if hotkey then return false,nearbyReason or "no_animal" end
   return
  end
  local me=player()
  local entry=models[hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",h))]
  local rejection
  if not me then rejection="game_not_ready"
  elseif not entry then rejection="animal_unknown"
  elseif dist(me,h)>3 then rejection="closer"
  else rejection=eligibility(h,me,entry) end
  if rejection then
   A.hideInteraction()
   if hotkey then
    V.log("Wildlife taming target: "..rejection.." model="..tostring(get("ENTITY::GET_ENTITY_MODEL","h->u64",h)))
    return false,rejection
   end
   return
  end
  if target~=h then A.hideInteraction(); target=h; hintAt=0 end
  if aiming and A.elapsed>=hintAt and V.gameui and V.gameui.notice then
   hintAt=A.elapsed+5
   pcall(V.gameui.notice,"toast","Wildlife",lang=="en" and "Ctrl+T: attempt to tame" or "Ctrl+T — попытка приручения",nil,2)
  end
  local nativePressed=false
  if promptOK and type(Prompt.on)=="function" then
   if prompt then nativePressed=Prompt.pressed(prompt)==true end
   if not nativePressed and (not prompt or not Prompt.exists(prompt)) and A.elapsed>=checkAt then
    A.hideInteraction(); target=h
    checkAt=A.elapsed+.5
    prompt=Prompt.on(h,lang=="en" and "Tame" or "Приручить",0,0,.8)
   end
  end
  if hotkey or nativePressed then
   A.hideInteraction()
   A.candidate={h=h,model=entry.model,species=entry.species,untilTime=A.elapsed+1}
   A.nearby={}
   return true
  end
 end

 function A.scan()
  if A.ready<C.minimumReady or not N.available() then return nil,"game_not_ready" end
  if A.elapsed-A.scanAt<1 then return nil,"wait" end; A.scanAt=A.elapsed
  A.candidate=nil
  local me=player(); if not me then return nil,"game_not_ready" end
  local x,y,z=coords(me); if not x then return nil,"game_not_ready" end
  local info={total=0,known=0,unknown=0,itemset=0,probes=0,radius=C.tameRadius,source="itemset"}
  A.scanInfo=info
  local seen,best,bestDist,reason,reasonDist={},nil,math.huge,nil,math.huge
  A.nearby={}
  local function visit(h)
   if type(h)~="string" or seen[h] or h==me or not exists(h) then return end
   seen[h]=true; info.total=info.total+1
   local hash=get("ENTITY::GET_ENTITY_MODEL","h->u64",h)
   local entry=models[hashkey(hash)]
   if not entry then
    if get("ENTITY::GET_IS_ANIMAL","h->b",h)==true then
     info.unknown=info.unknown+1; info.unknownHash=string.sub(tostring(hash),1,64)
     V.log("Wildlife unknown animal model: "..info.unknownHash)
    end
    return
   end
   info.known=info.known+1
   local distance=dist(h,me)
   local reject=eligibility(h,me,entry)
   if reject then
    if distance<reasonDist then reason=reject; reasonDist=distance; info.model=entry.model end
    V.log("Wildlife scan rejected "..entry.model..": "..reject)
   else
    local c={h=h,model=entry.model,species=entry.species,untilTime=A.elapsed+20}
    c.distance=math.floor(distance*10+.5)/10
    table.insert(A.nearby,c)
    if distance<bestDist then best=c; bestDist=distance end
   end
  end
  visit(A.focus())
  local queryOK=itemset(x,y,z,visit,info)
  if not best then
   info.source=queryOK and "itemset+closest" or "closest"
   local offsets={{0,0},{3,0},{-3,0},{0,3},{0,-3},{4,4},{-4,4},{4,-4},{-4,-4}}
   for _,o in ipairs(offsets) do
    local b=buffer.create(16)
    local ok,found=call("PED::GET_CLOSEST_PED","v3,f32,b,b,buf,b,b,b,b->b",x+o[1],y+o[2],z,(o[1]==0 and o[2]==0) and C.tameRadius or 4,true,false,b,false,false,false,false)
    if ok then
     queryOK=true; info.probes=info.probes+1
     if found==true then visit(buffer.readstring(b,0,16)) end
    end
   end
  end
  if best then info.model=best.model end
  local msg=best and "animal_found" or reason or (info.unknown>0 and "animal_unknown") or (queryOK and "no_animal" or "scan_unavailable")
  V.log("Wildlife scan "..info.source.." total="..info.total.." known="..info.known.." unknown="..info.unknown.." itemset="..info.itemset.." probes="..info.probes.." result="..msg.." model="..tostring(info.model or info.unknownHash or "-"))
  if not best then return nil,msg end
  table.sort(A.nearby,function(a,b) return a.distance<b.distance end)
  A.candidate=best
  return {species=best.species,model=best.model}
 end
 function A.candidateNow()
  local c=A.candidate; local me=player()
  if not c or not me or A.elapsed>c.untilTime or not same(c.h,c.model) then return nil,"no_animal" end
  local reject=eligibility(c.h,me,{species=c.species})
  if reject then return nil,reject end
  if A.count()>=(A.limit or C.maxActive) then return nil,"active_limit" end
  if not has("TASK::TASK_FOLLOW_TO_OFFSET_OF_ENTITY") then return nil,"game_not_ready" end
  return c
 end
 function A.cancelCalming()
  local pending=A.calming
  A.calming=nil
  if pending then
   restore(pending.h,pending.old,pending.blocked,pending.model,pending.followAttempt)
  end
 end

 function A.beginCalming(c,p,profile)
  local me=player()
  if not me or not same(c.h,c.model) then return false,"no_animal" end
  if cargo[p.id] then return false,"unload_first" end
  local combat=get("PED::IS_PED_IN_COMBAT","h,h->b",c.h,me)
  if combat==false then return nil end
  if combat~=true or not all(reqs) then return false,"combat_unknown" end
  if get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",c.h)~=false then return false,"animal_protected" end
  trace("calm","begin model="..c.model)
  local old=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",c.h)
  local blocked=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",c.h)
  if type(old)~="number" or type(blocked)~="boolean" then return false,"combat_unknown" end
  A.calming={h=c.h,model=c.model,owner=me,old=old,blocked=blocked,
   profile=profile,pet=p,start=A.elapsed,nextCheck=A.elapsed+.25}
  A.candidate=nil
  if not friendly(c.h,me) then
   A.cancelCalming()
   return false,"calm_failed"
  end
  return true,"calming"
 end

 function A.checkCalming()
  local t=A.calming
  if not t or A.elapsed<t.nextCheck then return end
  t.nextCheck=A.elapsed+.25
  local me=player()
  local reason
  if not me or t.owner~=me then reason="hero_changed"
  elseif not same(t.h,t.model) then reason="target_lost"
  elseif A.elapsed-t.start>3 then reason="timeout"
  elseif A.count()>=(A.limit or C.maxActive) then reason="active_limit"
  elseif get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",t.h)~=false then reason="protected"
  else reason=eligibility(t.h,me,t.pet) end
  if reason then
   trace("calm","abort="..reason.." last="..(t.lastIssue or "-").." model="..t.model)
   A.cancelCalming()
   return false
  end
  local combat=get("PED::IS_PED_IN_COMBAT","h,h->b",t.h,me)
  local group=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",me)
  local blocked=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",t.h)
  if combat~=false or type(group)~="number" or group==0 or get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",t.h)~=group or blocked~=true then
   t.lastIssue=combat~=false and "combat" or blocked~=true and "events" or "group"
   t.calmSince=nil
   return
  end
  t.calmSince=t.calmSince or A.elapsed
  if A.elapsed-t.calmSince<.5 then return end
  t.followAttempt=true
  if not follow(t.h,me,t.pet) then trace("calm","follow_failed"); A.cancelCalming(); return false end
  local id=t.pet.id
  A.active[id]={h=t.h,model=t.model,ambient=true,wasHostile=true,old=t.old,blocked=t.blocked,
   mode="follow",last=A.elapsed,owner=me}
  A.status[id]="active"
  A.calming=nil
  return true
 end

 function A.adopt(c,p)
  local h=c.h; local me=player(); if not me or not same(h,c.model) then return false end
  if cargo[p.id] then return false end
  if not A.visible(h) or get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)~=false then return false end
  if restoring[h] or get("ENTITY::IS_ENTITY_DEAD","h->b",h)~=false then return false end
  local managed=get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)
  if managed~=false then
   -- Preserve the original script's ownership and AI settings. Let the order expire on release.
   if not follow(h,me,p,true) then return false end
   A.active[p.id]={h=h,model=p.model,ambient=true,temporary=true,mode="follow",last=A.elapsed,owner=me}
   A.status[p.id]="active"
   A.candidate=nil
   V.log("Wildlife temporary follow: "..p.model.." managed="..tostring(managed))
   return true
  end
  if not all(reqs) then return false end
  local old=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",h)
  local blocked=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",h)
  if type(old)~="number" or type(blocked)~="boolean" then return false end
  if not friendly(h,me) then restore(h,old,blocked,p.model);return false end
  if not follow(h,me,p) then restore(h,old,blocked,p.model,true); return false end
  -- Adopted ambient animals are not grabbed from other scripts; release their AI if adoption cannot be saved.
  A.active[p.id]={h=h,model=p.model,ambient=true,old=old,blocked=blocked,mode="follow",last=0,owner=me}
  A.status[p.id]="active"; A.candidate=nil; return true
 end
 local function remove(h,model)
  if exists(h)==false then return true end
  if not same(h,model) then return false end
  local mission=get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)
  if mission~=false and (mission~=true or get("ENTITY::DOES_ENTITY_BELONG_TO_THIS_SCRIPT","h->b",h)~=true) then return false end
  local b=buffer.create(16); buffer.writestring(b,0,h)
  local ok=call("ENTITY::DELETE_ENTITY","buf->",b)
  return ok and exists(h)==false
 end
 A.removeSpawn=remove
 local aquatic={dolphin=true,whale=true,manatee=true,lobster=true,crawfish=true}
 function A.waterOnly(p) return aquatic[p.species]==true or p.model=="crr_turtle_seagreen_m_00" or p.model=="crc_crab_stoneflorida_m_00" end
 -- "Home" ends following without returning a nearby predator to its wild AI.
 -- Keep the original settings for rollback/unload, never capture our own override.
 local function relation(h,me)
  local mine=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",me)
  local group=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",h)
  local blocked=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",h)
  local combat=get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)
  return type(mine)=="number" and mine~=0 and mine==group and blocked==true and combat==false,
   " group="..tostring(group).." heroGroup="..tostring(mine).." blocked="..tostring(blocked).." combat="..tostring(combat)
 end
 local function lifecycle(id,a,stage,me)
  local details=" unavailable"
  if me and same(a.h,a.model) then local _,d=relation(a.h,me); details=d end
  trace("lifecycle","id="..id.." path="..(a.ambient and "alive" or "spawn").." stage="..stage.." hash="..V.mm3_64(a.model)..details)
 end
 local function forgetHome(id,why)
  trace("recall","id="..id.." unlink="..why)
  A.home[id]=nil;missingHome[id]=nil;guarded[id]=nil
 end
 local function park(id,a,me)
  clearMark(id)
  a.mode="stay";a.enemy=nil;a.pauseAt=nil;a.recalling=nil;a.verifying=nil
  a.firstAI=nil;a.calmAt=nil;a.followAt=nil;a.nextRepair=nil
  a.owner=me;a.nextWatch=A.elapsed+.25;a.homeFirst=true
  A.active[id]=nil;A.home[id]=a.h;guarded[id]=a;missingHome[id]=nil
  A.status[id]="home"
 end
 local function watchHome(id,a,me)
  if not me or A.elapsed<a.nextWatch or not same(a.h,a.model) then return end
  a.nextWatch=A.elapsed+1
  if get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)~=false then return end
  if a.homeFirst then lifecycle(id,a,"home_first_ai",me);a.homeFirst=nil end
  if me~=a.owner or not relation(a.h,me) then
   lifecycle(id,a,"home_repair",me)
   if friendly(a.h,me) then a.owner=me end
  end
 end
 function A.releaseHome()
  for id,a in pairs(guarded) do
   if same(a.h,a.model) and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)==false then
    restore(a.h,a.old,a.blocked,a.model,false)
   end
   forgetHome(id,"unload")
  end
 end
 local function startRecall(p,a,me)
  local id=p.id
  if not A.visible(a.h) or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)~=false then return false,"unavailable" end
  if not friendly(a.h,me) then return false,"recall_retry" end
  guarded[id]=nil;A.home[id]=nil;missingHome[id]=nil
  a.restoreHealth=true;a.owner=me;a.verifying=true;a.recalling=true;a.untilTime=A.elapsed+3
  a.firstAI=true;a.nextRepair=A.elapsed+.75
  A.active[id]=a;A.status[id]="verifying"
  return true,"recall_check"
 end
 local function checkRecall(id,a,p,me)
  local function abort(why)
   lifecycle(id,a,"abort_"..why,me)
   if me and same(a.h,a.model) and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false
    and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)==false then
    friendly(a.h,me)
   end
   park(id,a,me or a.owner)
   A.recallNote="recall_failed"
  end
  if me~=a.owner or not me then return abort("hero") end
  if not same(a.h,a.model) or not A.visible(a.h) or dist(a.h,me)>100 then return abort("lost") end
  if get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)~=false then return abort("protected") end
  if A.elapsed>a.untilTime then return abort("timeout") end
  if not relation(a.h,me) then
   a.calmAt=nil;a.followAt=nil
   if A.elapsed>=a.nextRepair then
    friendly(a.h,me);a.nextRepair=A.elapsed+.75
   end
   return
  end
  if not a.followAt then
   a.calmAt=a.calmAt or A.elapsed
   if A.elapsed-a.calmAt<.5 then return end
   if not follow(a.h,me,p) then return abort("follow") end
   a.followAt=A.elapsed;a.firstAI=true
   lifecycle(id,a,"follow_sent",me)
   return
  end
  if A.elapsed-a.followAt<.5 then return end
  a.mode="follow";a.last=A.elapsed;a.verifying=nil;a.recalling=nil;a.nextRepair=nil
  A.status[id]="active";A.recallNote="called";lifecycle(id,a,"confirmed",me)
 end
 function A.summon(p)
  if A.storyBusy then return false,"story_busy" end

  if A.blocked(p.species) then return false,"predator_locked" end
  if A.pending[p.id] or A.active[p.id] or cargo[p.id] then return false,"already_active" end
  if A.count()>=(A.limit or C.maxActive) then return false,"active_limit" end
  if A.ready<C.minimumReady or not all(reqs) then return false,"game_not_ready" end
  local original=A.home[p.id]
  if original and exists(original)==true then
   missingHome[p.id]=nil
   if knownDifferent(original,p.model) or (same(original,p.model) and get("ENTITY::IS_ENTITY_DEAD","h->b",original)==true) then
    trace("recall","stale id="..p.id)
    forgetHome(p.id,"dead_or_reused");original=nil
   elseif restoring[original] then return false,"cleanup" end
  end
  if original then
   if exists(original)~=false then
    if not same(original,p.model) then return false,"unavailable" end
    local me=player()
    if not me then return false,"game_not_ready" end
    local distance=dist(original,me)
    if distance==math.huge then return false,"unavailable" end
    if distance>100 then
     if A.waterOnly(p) then return false,"water_only" end
     local old=guarded[p.id]
     if old and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",original)==false then
      restore(original,old.old,old.blocked,old.model,true)
      if restoring[original] then return false,"cleanup" end
     end
     forgetHome(p.id,"released_distant")
    else
    local held=guarded[p.id]
    lifecycle(p.id,held or {ambient=true,h=original,model=p.model},"recall_before",me)
    if held then return startRecall(p,held,me) end
    if not A.adopt({h=original,model=p.model},p) then return false,"unavailable" end
    A.active[p.id].firstAI=true
    A.home[p.id]=nil
    return true,"called"
    end
   elseif not missingHome[p.id] then missingHome[p.id]=A.elapsed end
   if A.home[p.id] then
   if A.elapsed-missingHome[p.id]<(guarded[p.id] and 20 or 2) then return false,"recall_retry" end
   forgetHome(p.id,"unloaded")
   end
  end
  if A.waterOnly(p) then trace("recall","water_only id="..p.id);return false,"water_only" end
  if not all({"ENTITY::DELETE_ENTITY","ENTITY::SET_ENTITY_AS_MISSION_ENTITY","ENTITY::SET_ENTITY_VISIBLE","ENTITY::RESET_ENTITY_ALPHA"}) or not all({"VISE::_CREATE_PED_TRACKED","VISE::_CREATE_RESULT","VISE::_CREATE_RELEASE","STREAMING::IS_MODEL_A_PED"}) then return false,"spawn_unavailable" end
  local me=player(); if not me then return false,"game_not_ready" end
  local x,y,z=coords(me); if not x then return false,"game_not_ready" end
  local model=p.modelHash
  if not model or model~=V.mm3_64(p.model) then return false,"model_unavailable" end
  if get("STREAMING::IS_MODEL_A_PED","u64->b",model)~=true then return false,"model_unavailable" end
  local id=get("VISE::_CREATE_PED_TRACKED","u64,v3,f32->u32",model,x+3+(p.id%3),y+3,z+.5,0)
  if type(id)~="number" or id==0 then return false,"spawn_unavailable" end
  trace("recall","path=spawn request="..id.." id="..p.id.." model="..p.model.." hash="..model)
  A.pending[p.id]={request=id,start=A.elapsed,model=p.model,owner=me}
  A.status[p.id]="pending"; return true
 end
 function A.undoAdopt(id,unloading)
  clearMark(id)
  local current=A.active[id]
  if current and current.trick then A.stopTrick(current,"cleanup") end
  if current and current.ride and not A.releaseAttachedRide(current,true,unloading and "unload" or "cleanup") then
   current.cleanup=true; A.status[id]="cleanup"
   return
  end
  if cargo[id] and not drop(id) then
   if current then current.cleanup=true; A.status[id]="cleanup" end
   return
  end
  if current and current.baseHP then A.applyVitality({id=id,model=current.model},true) end
  if current and current.despawning then
   local h=current.h
   if exists(h)==false then
    if not current.missing then current.missing=A.elapsed;return end
    if A.elapsed-current.missing<.25 then return end
    A.active[id]=nil;A.status[id]="home";trace("despawn","confirmed id="..id)
    return
   end
   current.missing=nil
   if A.elapsed<(current.retryDelete or 0) then return end
   current.retryDelete=A.elapsed+1
   if not same(h,current.model) or get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)~=true
    or get("ENTITY::DOES_ENTITY_BELONG_TO_THIS_SCRIPT","h->b",h)~=true
    or get("PED::IS_PED_A_PLAYER","h->b",h)~=false or get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then
    if not current.warned then trace("despawn","ownership unconfirmed id="..id);current.warned=true end
    return
   end
   if remove(h,current.model) then current.missing=A.elapsed
   elseif not current.pendingLogged then current.pendingLogged=true;trace("despawn","pending id="..id) end
   return
  end
  if current and not current.ambient then
   if remove(current.h,current.model) then A.active[id]=nil; A.status[id]="home"
   else current.cleanup=true; A.status[id]="cleanup" end
   return
  end
  local a=A.active[id]
  if a and a.temporary then
   A.active[id]=nil
   A.status[id]="home"
   return
  end
  if a and a.ambient then
   restore(a.h,a.old,a.blocked,a.model,true)
   A.active[id]=nil; A.status[id]="home"
  end
 end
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
  if not A.waterOnly(p) then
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
 local social={dog=true,cat=true,pig=true}
 function A.socialSample(p,walk)
  if not N.available() or not p or not social[p.species] then return nil,"unavailable" end
  local a=A.active[p.id]
  local me=player()
  if not a or not me or a.owner~=me or a.ride or a.cleanup or a.verifying or a.pauseAt or not same(a.h,p.model)
   or not A.visible(a.h) or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false
   or get("ENTITY::IS_ENTITY_DEAD","h->b",me)~=false or a.mode=="attack"
   or get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)~=false
   or (not a.temporary and not relation(a.h,me)) then return nil,"social_unsafe" end
  if walk and a.mode~="follow" then return nil,"walk_follow" end
  if dist(me,a.h)>(walk and 8 or 2) then return nil,walk and "walk_far" or "attention_far" end
  local x,y=coords(me);local px,py=coords(a.h)
  if not x or not px then return nil,"unavailable" end
  return {owner=me,pet=a.h,x=x,y=y,px=px,py=py}
 end
 function A.guarded(id) return guarded[id]~=nil end
 function A.report(p)
  local a=A.active[p.id] or guarded[p.id]
  local info="id="..p.id.." species="..p.species.." model="..p.model.." hash="..p.modelHash.." appearance=model_only"
  trace("report",info)
  trace("report","state="..(A.status[p.id] or "home").." mark="..tostring(marks[p.id]~=nil).." bag="..A.bagState(p.id).." collarPaid="..tostring(p.collar).." stockCollar=unsupported")
  local me=player()
  if me and a and same(a.h,p.model) then
   local group=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",a.h)
   local mine=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",me)
   local combat=get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)
   local events=get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",a.h)
   trace("report",string.format("mode=%s temporary=%s ownerMatch=%s distance=%.1f group=%s heroGroup=%s combat=%s blocked=%s",
    a.mode,tostring(a.temporary==true),tostring(a.owner==me),dist(me,a.h),tostring(group),tostring(mine),tostring(combat),tostring(events)))
   for i,bag in ipairs(cargo[p.id] or {}) do
    trace("report","bag="..i.." bagMatch="..tostring(matches(bag)).." attached="..tostring(attached(bag)))
   end
  end
  return true,"reported"
 end
 local aimBuffer=buffer.create(16)
 function A.aimTarget()
  local free=has("PLAYER::IS_PLAYER_FREE_AIMING") and get("PLAYER::IS_PLAYER_FREE_AIMING","i32->b",0)==true
  if not free and not (V.input and optional(V.input.is_down,0x02)==true) then return nil end
  local rejected
  for _,native in ipairs({"PLAYER::GET_ENTITY_PLAYER_IS_FREE_AIMING_AT","PLAYER::GET_PLAYER_TARGET_ENTITY"}) do
   if has(native) and get(native,"i32,buf->b",0,aimBuffer)==true then
    local h=buffer.readstring(aimBuffer,0,16)
    if A.canAttack(h) then return h end
    if exists(h) then rejected=h end
   end
  end
  if V.input and optional(V.input.is_down,0x02)==true and (not free or not rejected) then return A.focus() or rejected end
  return rejected
 end
 function A.canAttack(h,pursuing)
  local me=player()
  if not me or not exists(h) or me==h or dist(me,h)>(pursuing and 45 or 25) then return false end
  if get("ENTITY::IS_ENTITY_A_PED","h->b",h)~=true or get("PED::IS_PED_A_PLAYER","h->b",h)~=false then return false end
  if get("ENTITY::IS_ENTITY_DEAD","h->b",h)~=false then return false end
  if h==get("PLAYER::_GET_PARTNER_PED","->h") then return false end
  for _,v in pairs(A.active) do if v.h==h then return false end end
  for _,original in pairs(A.home) do if original==h then return false end end
  local managed=get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",h)
  if A.storyBusy or (managed~=false and not (managed==true and get("PED::IS_PED_IN_COMBAT","h,h->b",h,me)==true)) then return false,"protected" end
  return get("ENTITY::GET_IS_ANIMAL","h->b",h)==false
 end
 local function scanCombat(me,match)
  if not me then return end
  local x,y,z=coords(me)
  if not x then return end
  local found
  itemset(x,y,z,function(h)
   if not found and A.canAttack(h) and match(h) then found=h end
  end,{},25)
  return found
 end
 local function orderCombat(a,target)
  return has("TASK::TASK_COMBAT_PED") and call("TASK::TASK_COMBAT_PED","h,h,u32,i32,i32,i32->",a.h,target,0,16,0,0)
 end
 local function damageFlag(a,target)
  local name="ENTITY::HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY"
  if has(name) then return get(name,"h,h,b,b->b",target,a.h,false,false) end
 end
 local function startAttack(p,target,guard)
  local a=A.active[p.id]
  if a and a.ride then return false,a.ride.method=="carry" and "put_down_first" or "pet_in_car" end
  if not a then return false,"attack_home" end
  if not target then return false,"aim_lost" end
  if a.temporary then return false,"attack_scripted" end
  local valid,reason=A.canAttack(target)
  if not valid then
   trace("attack","rejected="..(reason or "invalid").." distance="..tostring(exists(target) and dist(player(),target)))
   return false,"aim_invalid"
  end
  if a.owner~=player() or a.verifying or a.cleanup or a.pauseAt or a.storyReturn or a.recalling
   or A.fetching(p.id) or A.blocked(p.species) or A.waterOnly(p) or not same(a.h,p.model)
   or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false then return false,"unavailable" end
  if a.trick then A.stopTrick(a,"attack") end
  call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",a.h,true,false)
  local charge="TASK::TASK_COMBAT_ANIMAL_CHARGE_PED"
  if not has(charge) then charge="0x30660C9711C55BEB" end
  local gap=dist(a.h,target)
  local clear=get("ENTITY::HAS_ENTITY_CLEAR_LOS_TO_ENTITY","h,h,b,b->b",a.h,target,true,false)
  local charging=gap>(p.species=="bear" and 3.2 or 2.5) and clear==true and has(charge) and call(charge,"h,h,b,i32->",a.h,target,false,0)
  if not charging and not orderCombat(a,target) then return false,"unavailable" end
  a.mode="attack"
  a.enemy=target
  a.endCombat=A.elapsed+30
  a.fight={ownerHit=damageFlag(a,a.owner),charging=charging,lastGap=gap,approaches=0,switchAt=A.elapsed+(clear==false and 0 or 1.5),checkAt=A.elapsed+.2,retryAt=A.elapsed+2,previous=damageFlag(a,target)}
  if (p.species=="dog" and M.carrierEligible(p)) or longBody[p.species] then
   a.fight.gripRange=longBody[p.species] and 3.2 or 2.6
   a.fight.checkAt=A.elapsed
  end
  A.status[p.id]="active"
  trace("attack","pet="..p.id.." start="..(charging and "charge" or "combat").." distance="..gap)
  return true
 end

 function A.attack(p,target)
  if not A.canAttack(target) and has("PLAYER::IS_PLAYER_FREE_AIMING_AT_ENTITY") then
   target=scanCombat(player(),function(h)
    return get("PLAYER::IS_PLAYER_FREE_AIMING_AT_ENTITY","i32,h->b",0,h)==true
   end) or target
  end
  return startAttack(p,target,false)
 end
 -- Sample health every frame, but only query the damage source on a new loss.
 -- Do not clear the game's shared damage history or write player health.
 local scanAt=0
 local guardHero,guardHP,guardUntil
 function A.guardOwner(findPet)
  if A.storyBusy or not next(A.active) or not N.available() then guardHero=nil;guardHP=nil;guardUntil=nil;return end
  local me=player()
  local hp=me and get("ENTITY::GET_ENTITY_HEALTH","h->i32",me)
  local loss=me and me==guardHero and type(hp)=="number" and hp>0 and guardHP and hp<guardHP
  if me~=guardHero then guardUntil=nil end
  guardHero=me;guardHP=type(hp)=="number" and hp or nil
  if loss then guardUntil=A.elapsed+.6;scanAt=0 end
  if not guardUntil then return end
  if A.elapsed>guardUntil then guardUntil=nil;trace("guard","no confirmed shot or strike");return end
  if get("ENTITY::IS_ENTITY_DEAD","h->b",me)~=false then return end
  local h,reason
  local function threat(source)
   if get("PED::IS_PED_IN_COMBAT","h,h->b",source,me)~=true then return end
   if get("ENTITY::HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY","h,h,b,b->b",me,source,false,false)~=true then return end
   if get("PED::IS_PED_SHOOTING","h->b",source)==true then return "shot" end
   if dist(source,me)<=4 and get("PED::IS_PED_IN_MELEE_COMBAT","h->b",source)==true
    and get("PED::GET_MELEE_TARGET_FOR_PED","h->h",source)==me then return "strike" end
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
  guardUntil=nil
  for id,a in pairs(A.active) do
   local p=findPet(id)
   if p and a.mode=="follow" and a.owner==me and not a.ride and not a.storyReturn and not a.recalling
     and not a.temporary and not a.cleanup and not a.verifying and not a.pauseAt and not A.fetching(id)
     and not A.blocked(p.species) and not A.waterOnly(p) and same(a.h,p.model) and dist(a.h,me)<=25
     and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false and A.visible(a.h) then
    local ok=startAttack(p,h,true)
    if ok then
     a.fight.guard=true
     trace("guard","pet="..id.." reason="..reason)
    end
   end
  end
 end
 -- Scarlett 1.0.2.1 TASK_GRAPPLE argument layout documented in
 -- https://github.com/alborlin/gta6-companion-pets/blob/main/docs/K9.md
 local function grappleTick(a,p,fight,gap)
  if not fight.gripRange then return false end
  local target=a.enemy
  local held=get("PED::GET_PED_IS_BEING_GRAPPLED","h->b",target)
  if held==true and get("PED::_GET_PED_GRAPPLER","h->h",target)==a.h then
   if not fight.holdEnd then
    fight.holdEnd=A.elapsed+3
    trace("grapple","confirmed pet="..p.id.." species="..p.species)
   end
   if A.elapsed<fight.holdEnd then return true end
  end
  if fight.holdEnd then
   trace("grapple","released pet="..p.id)
   fight.holdEnd=nil
   fight.waitUntil=nil
   fight.retryAt=A.elapsed+2
   orderCombat(a,target)
   return true
  end
  if fight.waitUntil then
   if A.elapsed<fight.waitUntil then return true end
   fight.waitUntil=nil
   fight.charging=false
   fight.retryAt=A.elapsed+3
   local sent=orderCombat(a,target)
   trace("grapple","miss pet="..p.id.." resumed="..tostring(sent))
   return true
  end
  if fight.attempted or gap>fight.gripRange or held~=false then return false end
  fight.attempted=true
  if #a.h~=16 or #target~=16 or not has("TASK::TASK_GRAPPLE") then return false end
  local args=buffer.create(0x44)
  buffer.writestring(args,0,a.h)
  buffer.writestring(args,16,target)
  local sent,result=call("TASK::TASK_GRAPPLE","buf->i32",args)
  trace("grapple","pet="..p.id.." gap="..gap.." sent="..tostring(sent).." result="..tostring(result))
  if sent then fight.waitUntil=A.elapsed+1.1 end
  return sent
 end
 local function contactDamage(a,p,fight,gap,fighting)
  local target=a.enemy
  local flag=damageFlag(a,target)
  local fresh=flag==true and fight.previous==false
  fight.previous=flag
  local held=get("PED::GET_PED_IS_BEING_GRAPPLED","h->b",target)==true
  if held and get("PED::_GET_PED_GRAPPLER","h->h",target)~=a.h then return end
  local reach=longBody[p.species] and 2.8 or p.species=="bear" and 3.0 or 1.8
  if not held and not fresh then
   if gap>reach or fighting~=true or fight.charging then return end
   if get("ENTITY::HAS_ENTITY_CLEAR_LOS_TO_ENTITY","h,h,b,b->b",a.h,target,true,false)~=true then return end
  end
  if gap>4 or A.elapsed<(fight.nextBite or 0) then return end
  local before=get("ENTITY::GET_ENTITY_HEALTH","h->i32",target)
  if type(before)~="number" or before<=0 then return end
  local amount=20+5*p.levels.damage
  fight.nextBite=A.elapsed+1.25
  local sent=call("PED::APPLY_DAMAGE_TO_PED","h,i32,i32,h,b,u32->",target,amount,0,a.h,false,0)
  local after=get("ENTITY::GET_ENTITY_HEALTH","h->i32",target)
  trace("attack","pet="..p.id.." damage="..amount.." sent="..tostring(sent).." hp="..before.." -> "..tostring(after))
  if fresh or (type(after)=="number" and after<before) then fight.hit=true end
  return get("ENTITY::IS_ENTITY_DEAD","h->b",target)==true
 end
 local function updateAttack(a,p,me)
  local fight=a.fight
  if not fight or (fight.guard and get("ENTITY::IS_ENTITY_DEAD","h->b",me)~=false) or A.elapsed>=a.endCombat or not A.canAttack(a.enemy,true) then
   local dead=exists(a.enemy) and get("ENTITY::IS_ENTITY_DEAD","h->b",a.enemy)==true
   trace("attack","pet="..p.id.." finished targetDead="..tostring(dead).." hitObserved="..tostring(fight and fight.hit==true))
   call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",a.h,true,false)
   a.enemy=nil
   a.fight=nil
   a.mode="follow"
   a.last=A.elapsed
   if not follow(a.h,me,p) then a.last=A.elapsed-7 end
   return
  end
  if A.elapsed<fight.checkAt then return end
  local gap=dist(a.h,a.enemy)
  fight.checkAt=A.elapsed+(fight.gripRange and gap<6 and .05 or .2)
  local fighting=get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,a.enemy)
  local clear=get("ENTITY::HAS_ENTITY_CLEAR_LOS_TO_ENTITY","h,h,b,b->b",a.h,a.enemy,true,false)
  local reach=(longBody[p.species] or p.species=="bear") and 3.2 or 2.5
  if clear==true then
   if contactDamage(a,p,fight,gap,fighting) then
    a.endCombat=A.elapsed
    return
   end
   if grappleTick(a,p,fight,gap) then return end
  end
  if fighting~=fight.fighting then
   trace("attack","pet="..p.id.." combat="..tostring(fighting).." distance="..gap)
   fight.fighting=fighting
  end
  -- Let the engine finish a detour even if it temporarily increases distance.
  if clear==false or gap>reach then
   if A.elapsed<fight.switchAt then return end
   local stalled=gap>=fight.lastGap-.5
   fight.lastGap=gap
   fight.switchAt=A.elapsed+1.5
   if not stalled and clear~=false then return end
   local speed=3.0*(1+.10*p.levels.speed)
   local sent,route=false,"seek"
   if clear==false and fight.route~="seek" and has("TASK::TASK_SEEK_CLEAR_LOS_TO_ENTITY") then
    sent=call("TASK::TASK_SEEK_CLEAR_LOS_TO_ENTITY","h,h,f32,f32,f32->",a.h,a.enemy,1.0,12.0,speed)
   end
   if not sent and fight.route~="direct" and has("TASK::TASK_GO_TO_ENTITY") then
    route="direct"
    sent=call("TASK::TASK_GO_TO_ENTITY","h,h,i32,f32,f32->",a.h,a.enemy,6000,1.0,speed)
   end
   if not sent then
    route="flank"
    fight.side=-(fight.side or 1.5)
    sent=call("TASK::TASK_FOLLOW_TO_OFFSET_OF_ENTITY","h,h,v3,f32,i32,f32,b,b,b,b,b->",a.h,a.enemy,fight.side,0,0,speed,6000,.6,false,false,false,false,false)
   end
   fight.approaches+=1
   fight.charging=sent
   fight.route=route
   fight.switchAt=A.elapsed+3
   trace("attack","pet="..p.id.." route="..route.." attempt="..fight.approaches.." distance="..gap.." sent="..tostring(sent))
   return
  end
  fight.route=nil
  local transition=fight.charging and gap<=reach
  local retry=gap<=reach and not fight.charging and fighting==false and A.elapsed>=fight.retryAt
  if transition or retry then
   fight.charging=false
   fight.retryAt=A.elapsed+3
   local sent=orderCombat(a,a.enemy)
   trace("attack","pet="..p.id.." combatOrder="..tostring(sent).." retry="..tostring(retry).." distance="..gap)
  end
 end

 function A.command(p,mode)
  local a=A.active[p.id]; if not a or a.pauseAt or a.owner~=player() or a.cleanup or a.verifying or not same(a.h,a.model) then return false,"not_active" end
  local me=player(); if not me then return false,"game_not_ready" end
  if a.mode=="attack" then
   call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",a.h,true,false)
   a.fight=nil
   a.enemy=nil
   a.mode="stay"
  end
  if a.trick then A.stopTrick(a,"command changed") end
  if a.ride and (mode=="follow" or mode=="stay") then a.mode=mode; return true end
  if mode=="follow" then if not follow(a.h,me,p,a.temporary) then return false,"unavailable" end
  elseif mode=="stay" then if not a.temporary and not call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",a.h,true,false) then return false,"unavailable" end
  else return false,"invalid" end
  if mode=="follow" then a.rejectedRide=nil; a.retryRide=nil end
  a.mode=mode; a.last=A.elapsed; A.status[p.id]=mode=="stay" and "stay" or "active"; return true
 end
 -- Only a validated active animal may be a health target.
 function A.petHealth(p)
  local a=A.active[p.id]
  if not a or a.cleanup or a.pauseAt or a.verifying or a.model~=p.model then return end
  local h=a.h
  local me=player()
  if not me or h==me or not same(h,p.model) then return end
  if get("PED::IS_PED_A_PLAYER","h->b",h)~=false or get("ENTITY::GET_IS_ANIMAL","h->b",h)~=true then return end
  local hp=get("ENTITY::GET_ENTITY_HEALTH","h->i32",h)
  local max=get("ENTITY::GET_ENTITY_MAX_HEALTH","h,b->i32",h,false)
  if type(hp)~="number" or type(max)~="number" or max<1 or max>65535 or hp<1 then return end
  local percent=math.clamp(math.floor(100*hp/max+.5),1,hp<max and 99 or 100)
  return percent,hp,max
 end
 function A.setPetHealth(p,target)
  local percent,hp,max=A.petHealth(p)
  local a=A.active[p.id]
  if not percent or a.temporary or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false then return end
  local desired=math.clamp(math.floor(max*target/100+.5),1,max)
  if target==percent or desired==hp then return percent end
  local zero="0x0000000000000000"
  if not call("ENTITY::SET_ENTITY_HEALTH","h,i32,u64,u64,b,b->",a.h,desired,zero,zero,false,false) then return end
  local actual,after=A.petHealth(p)
  if after==desired then return actual end
  trace("health","write unconfirmed id="..p.id.." target="..desired.." read="..tostring(after))
 end
 function A.applyVitality(p,reset)
  local a=A.active[p.id]
  if not a or a.temporary or (not a.baseHP and (reset or p.levels.vitality==0)) then return end
  local percent,hp,max=A.petHealth(p)
  if not percent or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false then return end
  a.baseHP=a.baseHP or max
  local level=reset and 0 or p.levels.vitality
  local wanted=math.min(65535,math.floor(a.baseHP*(1+.1*level)+.5))
  if wanted==max or (not reset and a.attemptedHP==wanted) then return end
  a.attemptedHP=wanted
  if not call("ENTITY::SET_ENTITY_MAX_HEALTH","h,i32->",a.h,wanted) then return end
  local _,_,actual=A.petHealth(p)
  if actual and actual~=max then A.setPetHealth(p,percent) end
  trace("vitality","pet="..p.id.." base="..a.baseHP.." requested="..wanted.." actual="..tostring(actual))
  if reset and actual==wanted then a.baseHP=nil;a.attemptedHP=nil end
 end
 function A.recoverPet(p)
  local a=A.active[p.id]
  if not a or a.mode=="attack" or p.bond<25 then return end
  local hp=A.petHealth(p)
  if not hp or hp>=100 or get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,a.owner)~=false then return end
  local gain=math.floor(p.bond/25)+math.floor(p.levels.stamina/2)
  p.condition=A.setPetHealth(p,math.min(100,hp+gain)) or hp
 end
 local function updateDogReaction(a)
  local health=get("ENTITY::GET_ENTITY_HEALTH","h->i32",a.h)
  if type(health)~="number" or health<=0 or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==true then
   a.lastHealth=nil
   a.reactionEnds=nil
   return
  end
  if a.lastHealth and health<a.lastHealth then
   a.reactionEnds=a.reactionEnds or A.elapsed+C.dogReactionSeconds
  end
  a.lastHealth=health
  if a.reactionEnds and A.elapsed>=a.reactionEnds then
   a.reactionEnds=nil
   local supported=has("AUDIO::STOP_CURRENT_PLAYING_SPEECH")
   local sent=supported and call("AUDIO::STOP_CURRENT_PLAYING_SPEECH","h,i32->",a.h,0)
   trace("dog","model="..a.model.." speech_stop="..(sent and "requested" or "unavailable"))
  end
 end
 -- Vehicle model keys from the 1.0.2.1 catalog. No trunk slot count is exposed.
 local cargoModels={}
 for _,name in ipairs({
  "benson","mule","boxville","burrito","rumpo","speedo","yougaxl","youga2",
  "bison","bison1800","bison3800","bison900","bison4","bobcatxl","caracara4x4",
  "contender","declasse500","montagnepu","rebel","sandking_4dr","sandkingxt",
  "walton","yosemite","yosemite1500","guardiantx2","kamacho"
 }) do
  cargoModels[hashkey(V.mm3_64(name))]=true
 end
 local function cargoVehicle(model)
  return cargoModels[hashkey(model)]==true
 end

 -- Cabin hitch and carry adapted from gta6-companion-pets v1.0.4 (MIT).
 -- See LICENSES.txt for the source and full notice.
 local openBeds={}
 for _,name in ipairs({"bison","bobcatxl","caracara4x4","sandking_4dr","sandkingxt"}) do
  openBeds[hashkey(V.mm3_64(name))]=true
 end
 local largeRide={bear=true,cattle=true,horse=true,deer=true,goat=true,pig=true,sheep=true,boar=true,tiger=true,cougar=true}
 local carrySpecies={cat=true,rabbit=true,raccoon=true,skunk=true,opossum=true,armadillo=true}
 -- Only land-capable pets can enter the cabin. Large reptiles keep hidden transport.
 local cabinSpecies={dog=true,cat=true,rabbit=true,fox=true,raccoon=true,skunk=true,opossum=true,armadillo=true,otter=true,
  frog=true,toad=true,crab=true,tarantula=true,fly=true,bat=true,bobcat=true,chimpanzee=true,macaque=true,
  monkey=true,mouse=true,muskrat=true,nutria=true,chicken=true,rat=true,squirrel=true,iguana=true,monitor=true,
  snake=true,tortoise=true,turtle=true,coyote=true}
 function A.portable(p)
  return carrySpecies[p.species]==true or (p.species=="dog" and not M.carrierEligible(p))
 end
 local function vehicleOf(ped)
  return get("PED::GET_VEHICLE_PED_IS_USING","h,b->h",ped,false)
 end
 local function slow(vehicle,limit)
  local speed=get("ENTITY::GET_ENTITY_SPEED","h->f32",vehicle)
  return type(speed)=="number" and speed>=0 and speed<=limit
 end
 local function onFoot(ped)
  local vehicle=vehicleOf(ped)
  return vehicle~=nil and not N.handle_valid(vehicle) and get("PED::IS_PED_ON_FOOT","h->b",ped)==true
 end
 local function parentMatches(ride)
  return exists(ride.parent)==true and hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",ride.parent))==ride.parentModel
 end
 local function passengerSeatFree(car,seat)
  return get("0x355B131B1FAD3E4E","h,i32->b",car,seat)==true
 end
 local function boneValid(b)
  return type(b)=="number" and b>=0 and b<1024
 end
 local function vector(name,sig,...)
  local ok,x,y,z=call(name,sig,...)
  if ok and type(x)=="number" and type(y)=="number" and type(z)=="number"
   and math.abs(x)<32768 and math.abs(y)<32768 and math.abs(z)<32768 then return x,y,z end
 end
 local function boneWorld(h,index)
  if boneValid(index) then return vector("ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE","h,i32->v3",h,index) end
 end
 local function localPoint(h,x,y,z)
  if x then return vector("ENTITY::GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS","h,v3->v3",h,x,y,z) end
 end
 local function worldPoint(h,x,y,z)
  return vector("ENTITY::GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS","h,v3->v3",h,x,y,z)
 end
 local function vehicleBone(car,name)
  local index=boneIndex(car,name)
  local x,y,z=localPoint(car,boneWorld(car,index))
  if x and math.abs(x)<1.8 and math.abs(y)<4 and math.abs(z)<2 then return index,x,y,z end
 end
 local function groundNear(parent,dx,dy,maxDrop)
  local x,y,z=worldPoint(parent,dx,dy,0)
  if not x then return end
  local outZ,outNormal=buffer.create(4),buffer.create(16)
  if get("MISC::GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD","v3,buf,buf->b",x,y,z+2,outZ,outNormal)~=true then return end
  local ground=buffer.readf32(outZ,0)
  if math.abs(z-ground)<=maxDrop then return {x,y,ground+.12} end
 end
 local function exitPoint(car,seat)
  local side=seat==1 and -2.6 or 2.6
  return groundNear(car,side,-1.25,2) or groundNear(car,-side,-1.25,2)
 end
 local function unattached(h)
  return get("ENTITY::IS_ENTITY_ATTACHED","h->b",h)==false
 end
 local function visibleAndSolid(h)
  return get("ENTITY::IS_ENTITY_VISIBLE","h->b",h)==true
   and get("ENTITY::GET_ENTITY_COLLISION_DISABLED","h->b",h)==false
 end
 local function transportReady(a,p,me)
  if a.temporary or a.cleanup or a.verifying or a.recalling or a.storyReturn or a.pauseAt or a.owner~=me
    or a.mode~="follow" and a.mode~="stay" or cargo[p.id] or A.fetching(p.id) then return false end
  local current=vehicleOf(a.h)
  return current~=nil and not N.handle_valid(current) and visibleAndSolid(a.h) and unattached(a.h)
   and get("ENTITY::IS_ENTITY_DEAD","h->b",me)==false
   and get("ENTITY::GET_IS_ANIMAL","h->b",a.h)==true
   and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false
   and get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)==false
 end
 -- Stock GTA VI scenario dictionaries. Only the bird pairs below have
 -- offline clip metadata. Other "base" clips must prove playback in game.
 do
  local mammal="ambient@scenarios@creatures@land@mammal@"
  local bird="ambient@scenarios@creatures@air@bird@"
  local basic={sit="sitting",rest="resting",sleep="sleeping"}
  local medium={sit="sitting",rest="resting",sleep="sleeping",howl="howling",
   beg="begging",hind="stand_hind_legs"}
  local groups={
   cat={rest="cat@resting",sleep="cat@sleeping"},
   rabbit={rest="rabbit@rest"}, bear={rest="bear@rest",sleep="bear@sleep"},
   boar={rest="boar@resting",sleep="boar@sleep"}, bobcat={rest="bobcat@rest"},
   cattle={rest="cow@rest",sleep="cow@sleep"}, deer={rest="deer@rest",sleep="deer@sleep"},
   fox={rest="fox@rest",sleep="fox@sleep"}, horse={rest="horse@rest",sleep="horse@sleep"},
   nutria={rest="nutria@rest"}, otter={rest="otter@rest"}, sheep={rest="sheep@rest",sleep="sheep@sleep"},
   pig={roll="pig@roll_mud"}
  }
  local birds={
   chicken={rest="rest",sleep="sleep"},
   duck={rest="rest"},
   flamingo={rest="rest",sleep="sleep@ground"}
  }
  local order={"sit","rest","sleep","howl","beg","hind","roll"}
  local small={"chihuahua","dachshund","maltese"}
  local mediumBreeds={"retrieverlabrador","boxer","carolina","collieborder","rottweiler",
   "shepherdgerman","catahoulacur","foxhoundamerican","malinoisbelgian","pinscherdoberman","poodlestandard"}
  local function dictionary(p,key)
   if p.species=="dog" then
    for _,breed in ipairs(small) do
     if p.model:find("crm_dog_"..breed,1,true)==1 and basic[key] then
      return mammal.."dog@small@"..basic[key].."@base"
     end
    end
    for _,breed in ipairs(mediumBreeds) do
     if p.model:find("crm_dog_"..breed,1,true)==1 and medium[key] then
      return mammal.."dog@medium@"..medium[key].."@base"
     end
    end
   elseif p.species=="alligator" and key=="rest" then
    return "ambient@scenarios@creatures@land@reptile@alligator@rest@head_down@base"
   elseif birds[p.species] and birds[p.species][key] then
    return bird..p.species.."@land@"..birds[p.species][key].."@base"
   elseif groups[p.species] and groups[p.species][key] then
    return mammal..groups[p.species][key].."@base"
   end
  end
  function A.trickOptions(p)
   local options={}
   for _,key in ipairs(order) do
    if dictionary(p,key) then options[#options+1]=key end
   end
   return #options>0 and options or nil
  end
  local playing="ENTITY::IS_ENTITY_PLAYING_ANIM"
  local loaded="STREAMING::HAS_ANIM_DICT_LOADED"
  local current
  local function result(r,event)
   trace("trick",event.." action="..r.key.." dict="..r.name.." clip=base")
  end
  function A.stopTrick(a,reason)
   local r=current
   if not r or a and r.pet~=a then return end
   current=nil
   r.pet.trick=nil
   if r.sent and same(r.pet.h,r.pet.model) then
    call("ENTITY::STOP_ENTITY_ANIM","h,u32,u32,f32->",r.pet.h,r.dict,r.clip,.2)
    r.pet.last=A.elapsed-8
   end
   if r.requested then call("STREAMING::REMOVE_ANIM_DICT","u32->",r.dict) end
   result(r,reason)
   A.trickNote="done"
  end
  function A.trick(p,key)
   if type(key)~="string" then return false,"invalid" end
   local a,me=A.active[p.id],player()
   if key=="stop" and a and a.trick then A.stopTrick(a,"stopped");return true,"done" end
   local name=dictionary(p,key)
   if not name then return false,"trick_unavailable" end
   if current then return false,"trick_busy" end
   if A.storyBusy or not me or not a or a.ride or not onFoot(me) or dist(a.h,me)>6
    or not same(a.h,a.model) or not transportReady(a,p,me) then return false,"trick_near" end
   if not all({"STREAMING::DOES_ANIM_DICT_EXIST","STREAMING::REQUEST_ANIM_DICT",loaded,
    "STREAMING::REMOVE_ANIM_DICT","TASK::PLAY_ENTITY_SCRIPTED_ANIM",playing,"ENTITY::STOP_ENTITY_ANIM"}) then
    return false,"trick_unavailable"
   end
   local r={pet=a,key=key,name=name,dict=V.joaat(name),clip=V.joaat("base"),
    expires=A.elapsed+3,loop=key=="sit" or key=="rest" or key=="sleep"}
   if get("STREAMING::DOES_ANIM_DICT_EXIST","u32->b",r.dict)~=true then
    result(r,"dictionary unavailable");return false,"trick_unavailable"
   end
   if get(loaded,"u32->b",r.dict)~=true then
    if not call("STREAMING::REQUEST_ANIM_DICT","u32->",r.dict) then return false,"trick_unavailable" end
    r.requested=true
   end
   current=r
   a.trick=key
   return true,"trick_requested"
  end
  local function playTrick(r)
   -- VISE 1.2.6 §5.2. OpenSix StartClip uses -1 for natural duration
   -- and eAnimFlags bit 0 for the engine's loop.
   local params=buffer.create(0x90)
   buffer.writeu32(params,0x08,r.dict)
   buffer.writeu32(params,0x0C,r.clip)
   buffer.writef32(params,0x14,1)
   buffer.writef32(params,0x18,1)
   buffer.writef32(params,0x20,.20)
   buffer.writef32(params,0x24,.20)
   buffer.writei32(params,0x28,-1)
   if r.loop then buffer.writeu32(params,0x38,1) end
   buffer.writef32(params,0x50,-1)
   if not call("TASK::PLAY_ENTITY_SCRIPTED_ANIM","h,buf->",r.pet.h,params) then
    A.stopTrick(r.pet,"native failed")
    A.trickNote="trick_unavailable"
    return false
   end
   r.sent=A.elapsed
   r.confirmed=false
   r.missingAt=nil
   return true
  end
  function A.tickTrick(a,p,me)
   local r=current
   if not r or r.pet~=a then return false end
   if not me or a.ride or not onFoot(me) or not transportReady(a,p,me) then
    A.stopTrick(a,"interrupted")
    return false
   end
   if not r.sent then
    if get(loaded,"u32->b",r.dict)==true then return playTrick(r) end
    if A.elapsed<r.expires then return true end
    A.stopTrick(a,"dictionary timeout")
    A.trickNote="trick_unavailable"
    return false
   end

   local live=get(playing,"h,u32,u32,i32->b",a.h,r.dict,r.clip,1)
   if live==true then
    r.confirmed=true
    r.missingAt=nil
    if not r.logged then
     result(r,"confirmed")
     r.logged=true
     A.trickNote="trick_playing"
    end
    return true
   end
   if r.confirmed and live==false then
    -- Confirm that the previous cycle really stopped. A short gap in
    -- the query must not restart a running loop or double-submit a trick.
    if not r.missingAt then
     r.missingAt=A.elapsed
     return true
    end
    if A.elapsed-r.missingAt<.24 then return true end
    if get(loaded,"u32->b",r.dict)==true then return playTrick(r) end
   elseif not r.confirmed and A.elapsed-r.sent<1.25 then return true end
   A.stopTrick(a,"clip not confirmed")
   A.trickNote="trick_unavailable"
   return false
  end
 end
 local function movePet(h,x,y,z)
  return call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET","h,v3,b,b,b,f32->",h,x,y,z,false,false,false,0)
 end
 local function attachedToParent(a,ride)
  return get("ENTITY::IS_ENTITY_ATTACHED_TO_ENTITY","h,h->b",a.h,ride.parent)
 end
 local function transportLog(ride,event,extra)
  trace(ride.method=="carry" and "carry" or "ride",
   "id="..ride.id.." method="..ride.method.." "..event..(extra and " "..extra or ""))
 end
 -- Pose writes are scoped to this script and expire if the update loop stops.
 -- All calculations below use entity-local metres (right, forward, up).
 local Posture=(function()
  local pose=V.anim and V.anim.pose
  local P={}
  local function add(a,b) return {a[1]+b[1],a[2]+b[2],a[3]+b[3]} end
  local function sub(a,b) return {a[1]-b[1],a[2]-b[2],a[3]-b[3]} end
  local function mul(a,k) return {a[1]*k,a[2]*k,a[3]*k} end
  local function dot(a,b) return a[1]*b[1]+a[2]*b[2]+a[3]*b[3] end
  local function cross(a,b)
   return {a[2]*b[3]-a[3]*b[2],a[3]*b[1]-a[1]*b[3],a[1]*b[2]-a[2]*b[1]}
  end
  local function length(a) return math.sqrt(dot(a,a)) end
  local function unit(a)
   local size=length(a)
   if size>.0001 then return mul(a,1/size) end
  end
  local function turn(q,v)
   local t=mul(cross(q,v),2)
   return add(v,add(mul(t,q[4]),cross(q,t)))
  end
  local function combine(a,b)
   local v=add(add(mul(a,b[4]),mul(b,a[4])),cross(a,b))
   return {v[1],v[2],v[3],a[4]*b[4]-dot(a,b)}
  end
  local function aim(a,b)
   local u,v=unit(a),unit(b)
   if not u or not v then return end
   local w=1+math.clamp(dot(u,v),-1,1)
   if w<.005 then return end
   local axis=mul(cross(u,v),1/math.sqrt(2*w))
   return {axis[1],axis[2],axis[3],math.sqrt(w/2)}
  end
  local function point(h,index)
   local x,y,z=localPoint(h,boneWorld(h,index))
   if x and math.abs(x)<2 and math.abs(y)<2 and math.abs(z)<2 then return {x,y,z} end
  end
  local function tagOf(name)
   local hash=V.joaat("SKEL_"..name)
   return hash>=0x80000000 and hash-0x100000000 or hash
  end
  local function joint(h,name,legacy)
   local tag=tagOf(name)
   local index=boneIndex(h,"SKEL_"..name)
   if not boneValid(index) or index==0 then
    index=get("PED::GET_PED_BONE_INDEX","h,i32->i32",h,tag)
   end
   if legacy and (not boneValid(index) or index==0) then
    index=get("PED::GET_PED_BONE_INDEX","h,i32->i32",h,legacy)
   end
   if not boneValid(index) or index==0 then return end
   local pos=point(h,index)
   if pos then return {index=index,pos=pos,tag=tag,legacy=legacy} end
  end
  -- Probe two local axes. Reject tags which silently resolve to the root.
  local function frame(h,j)
   if not j then return end
   if j.axes then return j.axes end
   for _,tag in ipairs({j.tag,j.legacy}) do
    local function sample(x,y)
     local px,py,pz=localPoint(h,vector("PED::GET_PED_BONE_COORDS","h,i32,v3->v3",h,tag,x,y,0))
     if px then return {px,py,pz} end
    end
    local origin=sample(0,0)
    if origin and length(sub(origin,j.pos))<.035 then
     local x,y=sample(.15,0),sample(0,.15)
     if x and y then
      local right,forward=unit(sub(x,origin)),unit(sub(y,origin))
      if right and forward and math.abs(dot(right,forward))<.06 then
       local up=unit(cross(right,forward))
       j.axes={right,cross(up,right),up}
       return j.axes
      end
     end
    end
   end
  end
  local function inFrame(basis,v)
   return {dot(basis[1],v),dot(basis[2],v),dot(basis[3],v)}
  end
  -- Express an entity-space correction in the live joint's own axes.
  local function rotate(rows,h,j,q)
   if not q then return false end
   local axes=frame(h,j)
   if not axes then return false end
   local v=inFrame(axes,q)
   rows[#rows+1]={bone=j.index,rot={x=v[1],y=v[2],z=v[3],w=q[4]}}
   return true
  end
  local function limb(h,side,rear)
   local left=side==-1
   local prefix=left and "L_" or "R_"
   local upper,lower,tip
   if rear then
    upper=joint(h,prefix.."Thigh",left and 58271 or 51826)
    lower=joint(h,prefix.."Calf",left and 63931 or 36864)
    tip=joint(h,prefix.."Foot",left and 14201 or 52301)
   else
    upper=joint(h,prefix.."UpperArm",left and 45509 or 40269)
    lower=joint(h,prefix.."Forearm",left and 61163 or 28252)
    tip=joint(h,prefix.."Hand",left and 18905 or 57005)
   end
   if not upper or not lower or not tip then return end
   local a,b=sub(lower.pos,upper.pos),sub(tip.pos,lower.pos)
   if length(a)<.035 or length(b)<.035 or length(a)>.65 or length(b)>.65 then return end
   return {upper=upper,lower=lower,tip=tip,a=a,b=b}
  end
  -- Two-link IK. The pole chooses the outward/downward bend of the elbow
  -- or the forward fold of the knee. Keep both segment lengths intact.
  local function solve(rows,h,chain,goal,pole,parent)
   local axis=unit(goal)
   if not axis then return false end
   local bend=unit(sub(pole,mul(axis,dot(axis,pole))))
   if not bend then return false end
   local a,b=length(chain.a),length(chain.b)
   local reach=math.clamp(length(goal),math.abs(a-b)+.01,a+b-.005)
   local along=(a*a+reach*reach-b*b)/(2*reach)
   local elbow=add(mul(axis,along),mul(bend,math.sqrt(math.max(0,a*a-along*along))))
   local wrist=sub(mul(axis,reach),elbow)
   local upper=aim(chain.a,turn(parent,elbow))
   -- Keep the shoulder inside its bend cone. Aim the lower link from
   -- the actual elbow after limiting the swing, preserving segment length.
   if upper and chain.swingLimit and upper[4]<math.cos(chain.swingLimit*.5) then
    local v=unit(upper)
    if not v then return false end
    local u=mul(v,math.sin(chain.swingLimit*.5))
    upper={u[1],u[2],u[3],math.cos(chain.swingLimit*.5)}
    local actual=turn(upper,chain.a)
    wrist=sub(turn(parent,mul(axis,reach)),actual)
    wrist=turn({-parent[1],-parent[2],-parent[3],parent[4]},wrist)
    -- Slide the paw along the cushion instead of lifting it.
    local dz=math.clamp(wrist[3],-b,b)
    local horizontal=math.sqrt(math.max(0,b*b-dz*dz))
    local lateral=math.clamp(wrist[1],-horizontal,horizontal)
    wrist={lateral,(wrist[2]<0 and -1 or 1)*math.sqrt(math.max(0,horizontal^2-lateral^2)),dz}
   end
   if not upper then return false end
   local undoUpper={-upper[1],-upper[2],-upper[3],upper[4]}
   local lower=aim(chain.b,turn(undoUpper,turn(parent,wrist)))
   if not lower or not frame(h,chain.upper) or not frame(h,chain.lower) then return false end
   rotate(rows,h,chain.upper,upper)
   rotate(rows,h,chain.lower,lower)
   return combine(upper,lower)
  end
  -- Convert the measured relative rotation into a quaternion. Capturing
  -- a full local pose keeps phone and walking animations from swinging the arms.
  local function relative(parent,child)
   local x,y,z=inFrame(parent,child[1]),inFrame(parent,child[2]),inFrame(parent,child[3])
   local t=x[1]+y[2]+z[3]
   if t>0 then
    local k=2*math.sqrt(1+t)
    return {(y[3]-z[2])/k,(z[1]-x[3])/k,(x[2]-y[1])/k,k/4}
   elseif x[1]>y[2] and x[1]>z[3] then
    local k=2*math.sqrt(1+x[1]-y[2]-z[3])
    return {k/4,(y[1]+x[2])/k,(z[1]+x[3])/k,(y[3]-z[2])/k}
   elseif y[2]>z[3] then
    local k=2*math.sqrt(1+y[2]-x[1]-z[3])
    return {(y[1]+x[2])/k,k/4,(z[2]+y[3])/k,(z[1]-x[3])/k}
   end
   local k=2*math.sqrt(1+z[3]-x[1]-y[2])
   return {(z[1]+x[3])/k,(z[2]+y[3])/k,k/4,(x[2]-y[1])/k}
  end
  local function holdStill(rows,rest)
   for _,row in ipairs(rows) do if not rest[row.bone] then return false end end
   for _,row in ipairs(rows) do
    local delta=row.rot
    local q=combine(rest[row.bone],{delta.x,delta.y,delta.z,delta.w})
    row.rot={x=q[1],y=q[2],z=q[3],w=q[4]}
   end
   return true
  end
  local function supportPalm(rows,h,arm,rot,side,prefix)
   local index=joint(h,prefix.."Finger10")
   local little=joint(h,prefix.."Finger40")
   local middle=joint(h,prefix.."Finger20")
   if not middle and not (index and little) then return end
   local knuckle=middle and middle.pos or mul(add(index.pos,little.pos),.5)
   local direction=sub(knuckle,arm.tip.pos)
   local inverse={-rot[1],-rot[2],-rot[3],rot[4]}
   local desired=unit(turn(inverse,{-side,.36,.15}))
   local hand=aim(direction,desired)
   if not hand then return end
   -- Keep both palms supporting the pet even if a relaxed wrist starts far off.
   if hand[4]<.76 then
    local axis=unit(hand)
    if not axis then return end
    local v=mul(axis,math.sqrt(1-.76*.76))
    hand={v[1],v[2],v[3],.76}
    desired=unit(turn(hand,direction))
   end
   if index and little then
    -- The hand skeleton is mirrored. Roll the palm toward the belly while
    -- keeping the fingers aimed inward, without overtwisting the wrist.
    local normal=unit(mul(cross(sub(index.pos,arm.tip.pos),sub(little.pos,arm.tip.pos)),side))
    if normal then
     local from=turn(hand,normal)
     local up=turn(inverse,{0,0,1})
     local twist=math.atan2(dot(desired,cross(from,up)),dot(from,up))
     local half=math.clamp(twist,-1.2,1.2)*.5
     local v=mul(desired,math.sin(half))
     hand=combine({v[1],v[2],v[3],math.cos(half)},hand)
    end
   end
   return rotate(rows,h,arm.tip,hand)
  end
  local function ready()
   return pose and pose.set_many and pose.clear and optional(pose.is_available)==true
  end
  local function bind(ride,h,rows,absolute)
   local seen={}
   for _,row in ipairs(rows) do
    if seen[row.bone] then return false end
    seen[row.bone]=true
   end
   ride.rig={ped=h,rows=rows,nextUpdate=0,absolute=absolute}
   return true
  end
  -- Only use stock animation dictionaries. Their clip keys must be verified
  -- by is_playing: a successful play call merely dispatches the task.
  local anim=V.anim
  local refs,known={},{}
  local function releaseClip(n,stop)
   if not n.dict then return end
   if stop and n.clip then optional(anim.stop,n.h,n.dict,n.clip) end
   refs[n.dict]=refs[n.dict]-1
   if refs[n.dict]==0 then
    refs[n.dict]=nil
    optional(anim.release_dict,n.dict)
   end
   n.dict,n.clip=nil,nil
  end
  -- Species-specific dictionary paths from the game animation index.
  -- Never retarget a dog pose onto an unrelated skeleton.
  local rest={
   cat={"cat@sit","cat@resting","cat@sleeping"},bobcat={"bobcat@sit","bobcat@rest"},
   fox={"fox@sit","fox@rest","fox@sleep"},rabbit={"rabbit@rest"},otter={"otter@rest"},nutria={"nutria@rest"},
   monkey={"capuchin@sitting","capuchin@sleeping"},
   chimpanzee={"chimpanzee@sit@ground@happy@pose_a","chimpanzee@rest@ground@pose_a","chimpanzee@sleep@ground@happy@pose_a"},
   chicken={"air@bird@chicken@land@rest","air@bird@chicken@land@sleep"},
   iguana={"land@reptile@iguana@bask"}
  }
  local neutral={frog="land@amphibian@frog",monitor="land@reptile@monitor",iguana="land@reptile@iguana",
   bat="air@mammal@bat@land@idle",crab="land@arthropod@crab@normal@left@idle",cat="land@mammal@cat@sit"}
  for _,kind in ipairs({"raccoon","skunk","opossum","armadillo","rat","squirrel","rabbit","otter","nutria","bobcat"}) do
   neutral[kind]="land@mammal@"..kind
  end
  local function wildlifeClips(kind,model)
   local tries={}
   local function base(path)
    if not path:match("^air@") and not path:match("^land@") then path="land@mammal@"..path end
    tries[#tries+1]={"ambient@scenarios@creatures@"..path.."@base","base"}
   end
   for _,path in ipairs(rest[kind] or {}) do base(path) end
   local idle=neutral[kind]
   if kind=="turtle" then
    local shell=model:match("turtle_(%a+)florida_")
    if shell=="box" or shell=="snapping" or shell=="softshell" then idle="land@reptile@"..shell.."turtle" end
   elseif kind=="snake" then
    if model:find("_coraleastern_") then base("land@reptile@coraleastern@terrarium@rest")
    elseif model:find("_corn_") then base("land@reptile@corn_snake@terrarium@jason_safehouse@rest") end
    idle="land@reptile@snake@"..(model:find("_coraleastern_") and "small" or "medium")
   end
   if idle then
    local dict="gameplay@creatures@"..idle..(idle:match("@idle$") and "" or "@normal@idle")
    tries[#tries+1]={dict,"idle"}
    tries[#tries+1]={dict,"idle_a"}
   end
   return tries
  end
  function P.nativeSeat(a,p,ride)
   local supported=anim and anim.request_dict and anim.has_dict_loaded and anim.play and anim.is_playing and anim.stop
   if p.species~="dog" then
    local model=p.model or a.model or ""
    local key=p.species..":"..model
    local tries=supported and wildlifeClips(p.species,model) or {}
    if supported and known[key] then
     for i,pair in ipairs(tries) do
      if pair[1]==known[key][1] and pair[2]==known[key][2] then table.insert(tries,1,table.remove(tries,i));break end
     end
    end
    ride.stock={h=a.h,model=a.model,breed=key,tries=tries,i=1,at=0,wildlife=true}
    transportLog(ride,"stock sit","species="..key.." candidates="..#tries)
    return true
   end
   if not supported then return false end
   local breed=string.match(p.model or a.model or "","crm_dog_([^_]+)") or ""
   breed=string.gsub(breed,"stray$","")
   local big=({rottweiler=true,boxer=true,malinoisbelgian=true,pinscherdoberman=true,shepherdgerman=true,terrierbullpitamerican=true})[breed]
   local sizes=A.portable(p) and {"small"} or big and {"x-large","medium"} or {"medium"}
   local tries={}
   if known[breed] then tries[1]=known[breed] end
   for _,size in ipairs(sizes) do
    local suffix="creatures@land@mammal@dog@"..size
    local base="ambient@scenarios@"..suffix.."@sitting@base"
    local idle="gameplay@"..suffix.."@generic@sit@normal@idle"
    for _,pair in ipairs({{base,"base"},{idle,"idle"},{base,"base_a"},{idle,"idle_a"},{base,"sitting"},{idle,"sit"}}) do
     tries[#tries+1]=pair
    end
   end
   ride.stock={h=a.h,model=a.model,breed=breed,tries=tries,i=1,at=0}
   transportLog(ride,"stock sit","breed="..breed)
   return true
  end
  function P.updateStock(ride)
   local n=ride.stock
   if not n or n.neutral or not ride.confirmed or ride.exiting or A.elapsed<n.at or not same(n.h,n.model) then return end
   n.at=A.elapsed+.12
   if n.clip then
    if optional(anim.is_playing,n.h,n.dict,n.clip,3)==true then
     if not n.live then
      transportLog(ride,"stock sit confirmed",n.dict.." / "..n.clip)
      known[n.breed]={n.dict,n.clip}
     end
     n.live=true
     n.at=A.elapsed+.65
     return
    end
    if n.live and not n.retried then
     n.retried=true
     n.live=false
    elseif A.elapsed<n.deadline then return
    else n.i=n.i+1;n.live=false end
    optional(anim.stop,n.h,n.dict,n.clip)
    n.clip=nil
   end
   local pair=n.tries[n.i]
   if not pair then
    releaseClip(n,false)
    if n.wildlife then
     n.neutral=true
     transportLog(ride,"stock sit unavailable","natural pose "..n.breed)
    else
     ride.stock=nil
     transportLog(ride,"stock sit unavailable","using unmodified dog skeleton")
    end
    return
   end
   local dict,clip=pair[1],pair[2]
   if dict~=n.dict then
    releaseClip(n,false)
    if not refs[dict] and optional(anim.request_dict,dict)~=true then n.i=n.i+1;return end
    refs[dict]=(refs[dict] or 0)+1
    n.dict=dict
    n.untilLoaded=A.elapsed+2
   end
   if optional(anim.has_dict_loaded,dict)~=true then
    if A.elapsed>=n.untilLoaded then
     transportLog(ride,"stock sit load timeout",dict)
     local remaining={}
     for i=n.i+1,#n.tries do if n.tries[i][1]~=dict then remaining[#remaining+1]=n.tries[i] end end
     n.tries=remaining;n.i=1;releaseClip(n,false)
    end
    return
   end
   local result=optional(anim.play,n.h,dict,clip,{duration_ms=-1,loop=true,rate=.05,start_phase=.5,block_ik=true,auto_request=false,timeout=.25})
   n.clip=clip;n.deadline=A.elapsed+.5
   transportLog(ride,"stock sit try",dict.." / "..clip.." status="..tostring(result and result.status))
  end
  function P.clear(ride)
   if ride.stock then
    releaseClip(ride.stock,same(ride.stock.h,ride.stock.model))
    ride.stock=nil
   end
   local rig=ride.rig
   if not rig then return end
   if rig.live then
    for _,row in ipairs(rig.rows) do pcall(pose.clear,rig.ped,row.bone) end
    transportLog(ride,"pose cleared","bones="..#rig.rows)
   end
   ride.rig=nil
  end
  -- Log the measured pose once, after the FK pass has had time to run.
  local function measure(ride,rig)
   local left=joint(rig.ped,"L_Hand",18905)
   local right=joint(rig.ped,"R_Hand",57005)
   if not left or not right then return end
   if ride.method=="carry" then
    local goals=rig.goals
    transportLog(ride,"grip check",string.format("left_error=%.3f right_error=%.3f",
     length(sub(left.pos,goals[-1])),length(sub(right.pos,goals[1]))))
   else
    local hip=joint(rig.ped,"Pelvis",11816)
    local neck=joint(rig.ped,"Neck_1",39317) or joint(rig.ped,"Head",31086)
    if not hip or not neck then return end
    local back=sub(neck.pos,hip.pos)
    local head=joint(rig.ped,"Head",31086) or neck
    if ride.headLimit then
     local _,_,z=localPoint(ride.parent,boneWorld(rig.ped,head.index))
     if z then
      local cushionZ=ride.target[3]+rig.cushion
      local errors={}
      for i,leg in ipairs(rig.contacts) do
       local _,_,paw=localPoint(ride.parent,boneWorld(rig.ped,leg.contact.index))
       errors[i]=paw and string.format("%.3f",paw-cushionZ-leg.pad) or "?"
      end
      transportLog(ride,"dog check",string.format("head_margin=%.3f paw_error=%s",
       ride.headLimit-(z-cushionZ),table.concat(errors,",")))
     end
    end
    transportLog(ride,"seat check",string.format("back_angle=%.1f front_z=%.3f,%.3f head_z=%.3f",
     math.deg(math.atan2(back[3],back[2])),left.pos[3]-rig.cushion,right.pos[3]-rig.cushion,head.pos[3]-rig.cushion))
   end
  end
  function P.update(a)
   local ride=a.ride
   local rig=ride and ride.rig
   if not rig or ride.exiting or A.elapsed<rig.nextUpdate then return end
   rig.nextUpdate=A.elapsed+(rig.stabilize and .055 or .18)
   if not parentMatches(ride) or not same(a.h,a.model) or attachedToParent(a,ride)~=true then return end
   if rig.stabilize and rig.live and ride.confirmed and not ride.missedAt then rig.stabilize() end
   if rig.adjust and rig.live and ride.confirmed and not ride.missedAt and A.elapsed>=rig.sampleAt then
    rig.sampleAt=A.elapsed+.35
    rig.adjust()
   end
   local ok,sent=pcall(pose.set_many,rig.ped,rig.rows,{additive=not rig.absolute,weight=1,ttl_ms=650})
   if not ok or sent~=true then
    -- A streamed-out dog may briefly reject a batch. Keep the existing
    -- bones under their original TTL and retry without detaching the pet.
    if rig.contacts and (rig.refused or 0)<2 then
     rig.refused=(rig.refused or 0)+1
     return
    end
    transportLog(ride,"pose unavailable","batch refused")
    P.clear(ride)
    return
   end
   rig.refused=nil
   if not rig.live then
    transportLog(ride,"pose applied","bones="..#rig.rows.." absolute="..tostring(rig.absolute==true))
    rig.live=true
    rig.checkAt=A.elapsed+1
    rig.sampleAt=A.elapsed+.5
   elseif rig.checkAt and A.elapsed>=rig.checkAt then
    rig.checkCount=(rig.checkCount or 0)+1
    rig.checkAt=rig.contacts and rig.checkCount<3 and A.elapsed+3 or nil
    measure(ride,rig)
   end
  end
  function P.carry(a,p,ride)
   local h=ride.parent
   local root=point(h,0)
   if not root or math.abs(root[1])>.4 or math.abs(root[2])>.4 or math.abs(root[3])>1.3 then return end
   local spine=joint(h,"Spine3",24818)
   local chest=spine and spine.pos[3] or .31
   local small=p.species=="rabbit" or p.species=="skunk"
   local spread=small and .095 or .15
   local forward=small and .29 or .34
   local support=math.clamp(chest-.115,.12,.27)
   local belly=small and .065 or .11
   local pelvis=joint(a.h,"Pelvis",11816)
   local shoulder=joint(a.h,"Spine3",24818) or joint(a.h,"Spine2",24817)
   local center=0
   if pelvis and shoulder then
    local body=sub(shoulder.pos,pelvis.pos)
    center=math.clamp((pelvis.pos[2]+shoulder.pos[2])*.5,-.15,.15)
    belly=belly-math.clamp((pelvis.pos[3]+shoulder.pos[3])*.5,-.18,.32)
    spread=math.clamp(math.abs(body[2])*.45,.08,.19)
   end
   -- Keep the pet level in the player's root frame. A quarter turn puts
   -- its head over the left hand and its pelvis over the right.
   ride.target={center,forward,support+belly}
   local rows,rest,goals={},{},{}
   if ready() then
    for _,side in ipairs({-1,1}) do
     local arm=limb(h,side,false)
     if not arm then break end
     local palm={side*(spread+.025),forward-.025,support-.012}
     goals[side]=palm
     local goal=sub(palm,arm.upper.pos)
     local rot=solve(rows,h,arm,goal,{side*.65,-.25,-1},{0,0,0,1})
     if not rot then break end
     local prefix=side<0 and "L_" or "R_"
     local collar=frame(h,joint(h,prefix.."Clavicle",side<0 and 64729 or 10706))
     if collar then
      rest[arm.upper.index]=relative(collar,arm.upper.axes)
      rest[arm.lower.index]=relative(arm.upper.axes,arm.lower.axes)
     end
     if supportPalm(rows,h,arm,rot,side,prefix) then
      rest[arm.tip.index]=relative(arm.lower.axes,arm.tip.axes)
     end
     if side==1 and bind(ride,h,rows,holdStill(rows,rest)) then ride.rig.goals=goals end
    end
   end
   if not ride.rig then transportLog(ride,"pose unavailable","arm frames") end
   local off=sub(ride.target,root)
   local basis=frame(h,{pos=root,tag=tagOf("Root"),legacy=0})
   if basis and basis[3][3]>.95 then
    ride.yaw=math.pi/2-math.atan2(basis[1][2],basis[1][1])
    return inFrame(basis,off)
   end
   return off
  end
  local function pitchRotation(rad)
   return {math.sin(rad*.5),0,0,math.cos(rad*.5)}
  end

  -- A dog's carpus/hock can be well above the pad. Only use a distal
  -- landmark when it is on the expected side of a verified wrist/ankle.
  -- No toe override is needed; it follows the rotation of its parent.
  local function footContact(h,leg,size)
   leg.contact=leg.tip
   leg.pad=math.clamp(size*.07,.018,.042)
   leg.forward,leg.drop=0,0
   if not frame(h,leg.tip) then return end
   local prefix=leg.side<0 and "L_" or "R_"
   local names=leg.rear and {"Toe0","Toe"} or {"Finger10","Finger20","Finger00"}
   for _,name in ipairs(names) do
    local toe=joint(h,prefix..name)
    if toe and toe.index~=leg.upper.index and toe.index~=leg.lower.index then
     local d=sub(toe.pos,leg.tip.pos)
     local span=math.sqrt(d[2]^2+d[3]^2)
     if span>.018 and span<math.min(.24,size*.55) and math.abs(d[1])<span*.52
      and d[2]>-.01 and d[3]<.02 and d[3]<span*.25 then
      local slope=math.rad(leg.rear and 24 or 48)
      leg.contact=toe
      leg.pad=math.clamp(size*.036,.009,.023)
      leg.drop=span*math.sin(slope)
      leg.forward=span*math.cos(slope)
      leg.footRot=pitchRotation(-slope-math.atan2(d[3],d[2]))
      return
     end
    end
   end
  end

  -- Intersect the permitted reach of both links with the cushion plane.
  -- Moving a target along the seat avoids hyperextending the elbow or
  -- crushing a folded knee against the hock on unequal-length limbs.
  local function pawGoal(leg,base,height,hipY)
   local dz=leg.pad+leg.drop+(leg.trim or 0)-height-base[3]
   local a,b=length(leg.a),length(leg.b)
   local reach=leg.reach
   local minimum=math.max(math.abs(a-b)+.01,math.sqrt(a*a+b*b-2*a*b*math.cos(math.rad(33))))
   local width=math.sqrt(math.max(0,reach*reach-dz*dz))
   local dx=leg.side*math.min(width*.35,leg.rear and .025 or .008)
   local near=math.sqrt(math.max(0,minimum^2-dz*dz-dx*dx))
   local far=math.sqrt(math.max(0,width*width-dx*dx))
   local dy=leg.pawY+(leg.foreTrim or 0)-leg.forward-base[2]
   if math.abs(dy)<near then
    -- Fold the hocks back; forefeet prefer the forward solution if it fits.
    local frontEdge=hipY+base[2]+near+leg.forward
    dy=(leg.rear and base[2]-near+leg.forward>-.025 or frontEdge>.29) and -near or near
   end
   return {dx,math.clamp(dy,-far,far),math.clamp(dz,-reach,reach)}
  end

  local function alignPaw(rows,h,leg,total)
   if leg.level==false then return true end
   local inverse={-total[1],-total[2],-total[3],total[4]}
   local up={0,0,1}
   local level
   if leg.footRot then
    -- Preserve the measured digit length and put the pad below the hock.
    level=combine(inverse,leg.footRot)
   else
    level=aim(up,turn(inverse,up))
   end
   local applied=level and math.abs(level[4])>.32 and rotate(rows,h,leg.tip,level)
   if not applied and (leg.level or leg.footRot) then return false end
   leg.level=applied==true
   return true
  end
  function P.seat(a,p,ride)
   local h=a.h
   if not ready() then ride.poseIssue="VISE pose service";return false end
   local pelvis=joint(h,"Pelvis",11816)
   local neck=joint(h,"Neck_1",39317) or joint(h,"Head",31086)
   if not pelvis or not neck then ride.poseIssue="pelvis or neck missing";return false end
   local back=sub(neck.pos,pelvis.pos)
   if back[2]<.085 or back[2]>1.1 then return false end
   local small=A.portable(p)
   local dog=p.species=="dog"
   local size=length(back)
   local height=math.clamp(size*.22,.055,.14)
   local hipY=small and -.055 or -.155
   local slope=math.atan2(back[3],back[2])
   local angle=math.clamp(math.rad(small and 45 or 42)-slope,0,math.rad(40))
   local head=joint(h,"Head",31086)
   local rise=head and math.clamp(head.pos[3]-neck.pos[3],0,.32) or .12
   local budget,nod=.59,0
   if dog then
    -- Bounds include roof accessories. Keep a margin for lining and ears.
    budget=math.clamp((ride.room or .76)-math.clamp(size*.27,.085,.19)-.075,.26,.61)
    -- Large dogs need room for the crown above the Head joint.
    local large=math.clamp((size-.47)/.18,0,1)
    budget=math.max(.26,budget-.055*large)
    angle=math.min(angle,math.rad(35-10*large))
    ride.headLimit=budget
    height=math.clamp(size*.19,.05,.125)-.024*large
    hipY=-math.clamp(size*.28,.055,.17)-.035*large
   end
   local legs={}
   local contacts=0
   for _,side in ipairs({-1,1}) do
    for _,rear in ipairs({false,true}) do
     local leg=limb(h,side,rear)
     if not leg then
      ride.poseIssue="missing "..(rear and "hind" or "front").." limb side="..side
      return false
     end
     leg.rear=rear
     if dog and size>.55 and not rear then leg.swingLimit=math.rad(52) end
     leg.side=side
     leg.origin=sub(leg.upper.pos,pelvis.pos)
     leg.reach=length(leg.a)+length(leg.b)-.009
     if dog then
      footContact(h,leg,size)
      if leg.footRot then contacts=contacts+1 end
     end
     legs[#legs+1]=leg
    end
   end
   -- Limit the chest pitch by both forelegs BEFORE choosing the neck
   -- angle. A short-legged dog need not bow its head in a tall cabin.
   for _,leg in ipairs(legs) do
    if not leg.rear then
     local y,z=leg.origin[2],leg.origin[3]
     local radius=math.sqrt(y*y+z*z)
     if radius>.01 then
      local tipZ=dog and leg.pad+leg.drop or .035
      local maxSlope=math.asin(math.clamp((leg.reach+tipZ-height)/radius,-1,1))
      angle=math.min(angle,math.max(0,maxSlope-math.atan2(z,y)))
     end
    end
   end
   if dog then
    local rotated=turn(pitchRotation(angle),back)
    local room=budget-height-rotated[3]
    if rise>room and head and head.index~=neck.index and head.pos[2]>neck.pos[2]+.025 then
     local dy=head.pos[2]-neck.pos[2]
     local span=math.sqrt(dy*dy+rise*rise)
     nod=math.clamp(math.atan2(rise,dy)-math.asin(math.clamp(room/span,-1,1)),0,math.rad(16))
     rise=rise*math.cos(nod)-dy*math.sin(nod)
    end
   end
   local radius=dog and math.sqrt(back[2]^2+back[3]^2) or size
   if dog then
    -- In a shallow cabin the original spine can already exceed the
    -- available height. Lower the hips before allowing a small crouch.
    local excess=height+back[3]+rise-budget
    if excess>0 then height=math.max(height*.72,height-excess) end
   end
   local limit=math.asin(math.clamp((budget-height-rise)/radius,-1,1))
   local minPitch=dog and math.max(-math.rad(10),math.min(0,-slope)) or 0
   angle=math.min(angle,math.max(minPitch,limit-slope))
   if dog then angle=math.min(angle,math.rad(27)-nod) end
   if dog then
    -- Both sides share a forefoot line. Don't copy the stride phase at pickup.
    local front=0
    for _,leg in ipairs(legs) do
     if not leg.rear then front=front+turn(pitchRotation(angle),leg.origin)[2]*.5 end
    end
    local fore=math.clamp(front+.024,.12,.29-hipY)
    for _,leg in ipairs(legs) do
     leg.pawY=leg.rear and math.min(fore*.48,height*.95) or fore
    end
   end
   local split=dog and head and head.index~=neck.index and frame(h,head)
   if split and angle>0 then
    -- Moving less at the collar raises the skull. Leave that space under the roof.
    local gain=length(sub(head.pos,neck.pos))*math.sin(math.min(angle+nod,math.rad(27))*.45)
    local room=budget-height-rise-turn(pitchRotation(angle),back)[3]
    if gain>room then angle=math.max(minPitch,angle-(gain-room)/math.max(.08,radius*.65)) end
   end
   local waist=dog and joint(h,"Spine0",23553)
   if waist and (waist.index==pelvis.index or waist.index==neck.index or not frame(h,waist)
    or length(sub(waist.pos,pelvis.pos))>size*.48) then waist=nil end
   local correction=0
   -- Rebuild from the original bone frames, never from an already bent pose.
   local function fit(pitch)
    local angle=pitch
    local sit={math.sin(angle/2),0,0,math.cos(angle/2)}
    local undo={-sit[1],0,0,sit[4]}
    local rows={}
    local neckPitch=dog and math.clamp(angle+nod,-.18,math.rad(27)) or angle+nod
    local skull=split and neckPitch*.45 or 0
    if split and skull>0 then
     local d=sub(head.pos,neck.pos)
     local r=math.sqrt(d[2]^2+d[3]^2)
     if r>.01 and d[2]>0 then
      local clearance=budget-height-turn(sit,back)[3]
      local limit=math.asin(math.clamp(clearance/r,-1,1))-math.atan2(d[3],d[2])
      skull=math.clamp(limit-angle+neckPitch,0,skull)
     else skull=0 end
    end
    local neckRot=pitchRotation(skull-neckPitch)
    if waist and not rotate(rows,h,waist,pitchRotation(correction)) then return false end
    if not rotate(rows,h,pelvis,sit) or not rotate(rows,h,neck,neckRot) then
     ride.poseIssue="pelvis or neck frame";return false
    end
    if split and not rotate(rows,h,head,pitchRotation(-skull)) then return false end
    for _,leg in ipairs(legs) do
     local base=turn(sit,leg.origin)
     local goal
     if dog then
      goal=pawGoal(leg,base,height,hipY)
      -- Reference the reachable contact, not an unreachable ideal stance.
      leg.restY=leg.restY or (base[2]+goal[2]+leg.forward)
     else
      local pawY=leg.rear and height*.55 or math.clamp(back[2]*.74,.16,.41)
      local dz=.035-height-base[3]
      local lateral=math.sqrt(math.max(0,leg.reach^2-dz^2))
      goal={0,math.clamp(pawY-base[2],-lateral,lateral),dz}
     end
     local pole=leg.rear and {leg.side*.2,1,.25} or {leg.side*.1,-1,0}
     local folded=solve(rows,h,leg,goal,pole,undo)
     if not folded then
      ride.poseIssue="joint frame side="..leg.side.." rear="..tostring(leg.rear)
      return false
     end
     if dog and not alignPaw(rows,h,leg,combine(sit,folded)) then
      -- A bad optional toe must not disable the four primary limb chains.
      if not leg.footRot or ride.rig then return false end
      leg.contact,leg.footRot=leg.tip,nil
      leg.pad,leg.forward,leg.drop=math.clamp(size*.07,.018,.042),0,0
      contacts=contacts-1
      return nil
     end
    end
    return rows
   end
   local rows=fit(angle)
   -- Each retry removes exactly one unusable distal landmark.
   for _=1,4 do
    if rows~=nil then break end
    rows=fit(angle)
   end
   if not rows then return false end
   if not bind(ride,h,rows) then return false end
   ride.rig.cushion=pelvis.pos[3]-height
   if dog then
    -- The underlying idle keeps animating beneath an additive VISE pose.
    -- Sample only the five contact/clearance points in the vehicle frame.
    local rig=ride.rig
    local floorZ=ride.target[3]
    local hipAnchor=ride.target[2]+hipY
    rig.contacts=legs
    if waist then
     local target=math.clamp(slope+angle,math.rad(12),math.rad(31))
     rig.stabilize=function()
      local _,hy,hz=localPoint(ride.parent,boneWorld(h,pelvis.index))
      local _,ny,nz=localPoint(ride.parent,boneWorld(h,neck.index))
      if not hy or not ny or ny-hy<size*.25 or ny-hy>size*1.3 then return end
      local err=target-math.atan2(nz-hz,ny-hy)
      if math.abs(err)<math.rad(2) then return end
      local nextAngle=math.clamp(correction+math.clamp(err*.52,-.065,.065),-.21,.24)
      if nextAngle==correction then return end
      correction=nextAngle
      -- Only the waist row changes; preserve the hind legs and the slower paw solver.
      local out={}
      if rotate(out,h,waist,pitchRotation(correction)) then rig.rows[1]=out[1] end
     end
     transportLog(ride,"spine control",string.format("bone=%d target=%.1f",waist.index,math.deg(target)))
    end
    local lean,previous=0,nil
    local function aboveSeat(j)
     local _,_,z=localPoint(ride.parent,boneWorld(h,j.index))
     if z then return z-floorZ end
    end
    rig.adjust=function()
     local changed=false
     local top=aboveSeat(head or neck)
     if top and top>-.2 and top<1.2 then
      local gap=budget-top
      local nextLean=lean
      if previous then
       if gap<-.012 and previous<-.012 then
        nextLean=math.min(angle-minPitch,math.rad(13),lean+math.min(math.rad(2),-gap/length(back)*.45))
       elseif not waist and gap>budget*.55 and previous>budget*.55 then
        nextLean=math.max(-math.rad(12),lean-math.rad(3))
       elseif lean<0 and gap<budget*.4 then
        nextLean=math.min(0,lean+math.rad(3))
       elseif lean>0 and gap>.055 and previous>.055 then
        nextLean=math.max(0,lean-math.rad(1))
       end
      end
      previous=gap
      if nextLean~=lean then lean=nextLean;changed=true end
     else previous=nil end
     for _,leg in ipairs(legs) do
      local _,y,z=localPoint(ride.parent,boneWorld(h,leg.contact.index))
      local err=z and leg.pad-(z-floorZ)
      -- Filter idle stride in vehicle space. Preserve toe length and reach limits.
      local slip=y and hipAnchor+leg.restY-y
      if slip and math.abs(slip)>.018 and math.abs(slip)<.12 then
       if leg.lastSlip and slip*leg.lastSlip>0 then
        local old=leg.foreTrim or 0
        leg.foreTrim=math.clamp(old+math.clamp(slip*.4,-.007,.007),-.035,.035)
        if old~=leg.foreTrim then changed=true end
       end
       leg.lastSlip=slip
      else leg.lastSlip=nil end
      -- Require two samples in the same direction. Ignore a missing
      -- skeleton, large jumps and short motions such as breathing.
      if err and math.abs(err)>.014 and math.abs(err)<.19 then
       if leg.lastErr and err*leg.lastErr>0 then
        local old=leg.trim or 0
        leg.trim=math.clamp(old+math.clamp(err*.4,-.009,.009),-.045,.045)
        if old~=leg.trim then changed=true end
       end
       leg.lastErr=err
      else leg.lastErr=nil end
     end
     if changed then
      local updated=fit(angle-lean)
      if updated and #updated==#rig.rows then
       rig.rows=updated
       if not rig.loggedTrim then
        transportLog(ride,"dog adjusted",string.format("lean=%.1f paw_trim=%.3f,%.3f,%.3f,%.3f",
         math.deg(lean),legs[1].trim or 0,legs[2].trim or 0,legs[3].trim or 0,legs[4].trim or 0))
        rig.loggedTrim=true
       end
      end
     end
    end
   end
   if dog and size>.55 then transportLog(ride,"shoulder guard", "limit=52 split="..tostring(split~=nil and split~=false)) end
   transportLog(ride,"seat fit",string.format("pitch=%.1f hip=%.3f nod=%.1f room=%.3f head_limit=%.3f toes=%d",
    math.deg(angle),height,math.deg(nod),ride.room or -1,budget,contacts))
   local target=ride.target
   if dog then target[1]=target[1]-math.clamp(pelvis.pos[1],-.075,.075) end
   target[2]=target[2]+hipY-pelvis.pos[2]
   target[3]=target[3]+height-pelvis.pos[3]
   return true
  end
  return P
 end)()
 function A.releaseAttachedRide(a,force,reason)
  local ride=a.ride
  if not ride then return true end
  Posture.clear(ride)
  if exists(a.h)==false or knownDifferent(a.h,a.model) then a.ride=nil;return true end
  if not same(a.h,a.model) then return false end
  if ride.dogIdle then
   call("PED::SET_PED_CAN_HEAD_IK","h,b->",a.h,true)
   call("PED::SET_PED_CAN_PLAY_AMBIENT_BASE_ANIMS","h,b->",a.h,true)
   call("PED::SET_PED_CAN_PLAY_AMBIENT_ANIMS","h,b->",a.h,true)
   ride.dogIdle=nil
  end
  ride.exiting=ride.exiting or reason or "cleanup"
  local valid=parentMatches(ride)
  local matches
  if ride.method~="hidden" and exists(ride.parent)==true and not valid
   and get("ENTITY::GET_ENTITY_MODEL","h->u64",ride.parent)==nil and not unattached(a.h) then return false end
  if ride.method~="hidden" and valid then
   matches=attachedToParent(a,ride)
   if matches==true then
    ride.wasAttached=true
    call("ENTITY::DETACH_ENTITY","h,b,b->",a.h,true,true)
   end
  end
  local loose=unattached(a.h)
  if matches==true and not loose then return false end
  if not ride.placed and loose and (ride.wasAttached or ride.confirmed or ride.method=="hidden") then
   local ground
   if valid then
    if ride.method=="carry" and onFoot(ride.parent) then
     ground=groundNear(ride.parent,0,.9,1.3) or groundNear(ride.parent,.8,0,1.3)
    elseif ride.method~="carry" and slow(ride.parent,1) then
     ground=exitPoint(ride.parent,ride.seat)
    end
   end
   ground=ground or ride.safe
   if not movePet(a.h,table.unpack(ground)) and not force then return false end
   ride.placed=true
  end
  call("ENTITY::SET_ENTITY_COLLISION","h,b,b,b->",a.h,true,true,false)
  call("ENTITY::SET_ENTITY_VISIBLE","h,b->",a.h,true)
  if not visibleAndSolid(a.h) or (valid and ride.method~="hidden" and attachedToParent(a,ride)~=false) then return false end
  a.ride=nil
  a.last=A.elapsed-7
  a.retryRide=A.elapsed+1
  transportLog(ride,"restored","reason="..ride.exiting)
  return true
 end
 local function beginTransport(a,ride,x,y,z,yaw)
  local sx,sy,sz=coords(a.h)
  if not sx or not all({"ENTITY::SET_ENTITY_COLLISION","ENTITY::SET_ENTITY_VISIBLE","ENTITY::SET_ENTITY_COORDS_NO_OFFSET"}) then return false end
  if ride.method~="hidden" and not all({"ENTITY::ATTACH_ENTITY_TO_ENTITY","ENTITY::DETACH_ENTITY","ENTITY::IS_ENTITY_ATTACHED_TO_ENTITY"}) then return false end
  if not (ride.method=="seat" and a.seatPrep and ride.rig and ride.rig.contacts)
   and not call("TASK::CLEAR_PED_TASKS_IMMEDIATELY","h,b,b->",a.h,true,false) then return false end
  if ride.method=="seat" and (ride.stock or (ride.rig and ride.rig.contacts)) then
   ride.dogIdle=true
   call("PED::SET_PED_CAN_HEAD_IK","h,b->",a.h,false)
   call("TASK::TASK_CLEAR_LOOK_AT","h->",a.h)
   call("PED::SET_PED_CAN_PLAY_AMBIENT_ANIMS","h,b->",a.h,false)
   call("PED::SET_PED_CAN_PLAY_AMBIENT_BASE_ANIMS","h,b->",a.h,false)
  end
  ride.safe={sx,sy,sz}
  ride.deadline=A.elapsed+1
  ride.nextGround=A.elapsed
  a.ride=ride
  local sent=call("ENTITY::SET_ENTITY_COLLISION","h,b,b,b->",a.h,false,true,false)
  if sent and get("ENTITY::GET_ENTITY_COLLISION_DISABLED","h->b",a.h)==true then
   if ride.method=="hidden" then
    sent=call("ENTITY::SET_ENTITY_VISIBLE","h,b->",a.h,false)
   else
    sent=call("ENTITY::SET_ENTITY_VISIBLE","h,b->",a.h,true)
    if sent then
     -- VISE 1.2.1: radians, no soft pin, no parent collision, child is a ped.
     sent=call("ENTITY::ATTACH_ENTITY_TO_ENTITY","h,h,i32,v3,v3,b,b,b,b,i32->",
      a.h,ride.parent,ride.bone,x,y,z,0,0,yaw or 0,false,false,false,true,0)
    end
   end
  else sent=false end
  if not sent then ride.exiting="native_error" end
  transportLog(ride,"requested",
   string.format("pet=%s model=%s anchor=%s bone=%s offset=(%.2f,%.2f,%.2f) sent=%s",
    a.model,tostring(ride.parentModel),tostring(ride.anchor),tostring(ride.bone),x or 0,y or 0,z or 0,tostring(sent)))
  return true
 end
 local seatBones={[0]="seat_pside_f","seat_dside_r","seat_pside_r"}
 local function dimensions(model)
  local low,high=buffer.create(16),buffer.create(16)
  if not call("MISC::GET_MODEL_DIMENSIONS","u64,buf,buf->",model,low,high) then return end
  local xl,yl,zl=buffer.readf32(low,0),buffer.readf32(low,4),buffer.readf32(low,8)
  local xh,yh,zh=buffer.readf32(high,0),buffer.readf32(high,4),buffer.readf32(high,8)
  if xh>xl and yh>yl and zh>zl and math.abs(xl)<8 and math.abs(yl)<8 and math.abs(zl)<8
   and math.abs(xh)<8 and math.abs(yh)<8 and math.abs(zh)<8 then return xl,yl,zl,xh,yh,zh end
 end
 -- Probe the actual occupied vehicle only, once per seating. Some vehicle
 -- hulls omit interior geometry, so reject floors, doors and exterior hits.
 function Posture.fitCabin(a,r)
  local fit=r.fit
  if not fit or not r.stock or not (r.stock.live or r.stock.neutral) or not r.confirmed or r.missedAt then return end
  if not fit.at then fit.at=A.elapsed+.55;return end
  if A.elapsed<fit.at then return end
  local car,h=r.parent,a.h
  if not parentMatches(r) or not same(h,a.model) or attachedToParent(a,r)~=true then return end
  local x,y,z=fit.x,fit.y,fit.z
  if not fit.rays then
   fit.rays={}
   fit.deadline=A.elapsed+.25
   local function probe(key,y0,z0,y1,z1)
    local ax,ay,az=worldPoint(car,x,y0,z0)
    local bx,by,bz=worldPoint(car,x,y1,z1)
    if not ax or not bx then return end
    local id=get("SHAPETEST::START_SHAPE_TEST_LOS_PROBE","v3,v3,i32,h,i32->i32",
     ax,ay,az,bx,by,bz,-1,h,4)
    if type(id)=="number" and id>0 then fit.rays[key]=id end
   end
   if slow(car,.3) then
    probe("pad",y+.06,z+.29,y+.06,z-.23)
    probe("back",y+.22,z+.18,y-.40,z+.18)
    probe("roof",y,z+.31,y,z+1.25)
   end
   if next(fit.rays) then return end
  end
  for key,id in pairs(fit.rays) do
   local hit,pos,norm,entity=buffer.create(16),buffer.create(32),buffer.create(32),buffer.create(16)
   local status=get("SHAPETEST::GET_SHAPE_TEST_RESULT","i32,buf,buf,buf,buf,b->i32",id,hit,pos,norm,entity,false)
   if status~=1 or A.elapsed>=fit.deadline then
    fit.rays[key]=nil
    if status==2 and slow(car,.3) and buffer.readi32(hit,0)~=0 and buffer.readstring(entity,0,16)==car then
     local px,py,pz=localPoint(car,buffer.readf32(pos,0),buffer.readf32(pos,4),buffer.readf32(pos,8))
     local nz=buffer.readf32(norm,8)
     if px and math.abs(px-x)<.06 then
      if key=="pad" and nz>.65 and math.abs(py-y-.06)<.07 and pz>z-.19 and pz<z+.08 then fit.pad=pz end
      if key=="back" and math.abs(nz)<.6 and py<y-.03 and py>y-.38 then fit.back=py end
      if key=="roof" and nz<-.6 and pz>z+.43 and pz<z+1.2 then fit.roof=pz end
     end
    end
   end
  end
  if next(fit.rays) then return end
  r.fit=nil
  local function marker(name)
   local i=boneIndex(h,"SKEL_"..name)
   if boneValid(i) and i>0 then return localPoint(h,boneWorld(h,i)) end
  end
  local function height(name)
   local _,_,z0=marker(name)
   return z0
  end
  local hx,hy=marker("Pelvis")
  local head=height("Head")
  local l,right=height("L_Finger10"),height("R_Finger10")
  if not l or not right then
   l,right=height("L_Hand"),height("R_Hand")
   if l and right then l=l-.055;right=right-.055 end
  end
  local pad=fit.pad or z
  local stable=hx and l and right and math.abs(l-right)<=.14 and math.abs(hx)<=.22 and math.abs(hy)<=.7
  if not stable and not r.stock.wildlife then
   transportLog(r,"seat fit skipped","unstable landmarks");return
  end
  local lift
  if r.stock.wildlife then
   -- Resting, perched and coiled animals may not have supporting forepaws.
   -- Use the lowest available contact, otherwise keep the model base offset.
   local lowest
   for _,name in ipairs({"L_Finger10","R_Finger10","L_Toe0","R_Toe0","L_Foot","R_Foot","Pelvis"}) do
    local v=height(name)
    if v and v>-.65 and v<.4 then
     if name=="Pelvis" then v=v-.045 end
     lowest=math.min(lowest or v,v)
    end
   end
   lift=lowest and pad+.012-lowest or r.target[3]+pad-z
   if not stable then hx,hy=0,0 end
  else
   lift=pad+.018-(l+right)*.5
  end
  local ceiling=fit.roof or (r.room and z+r.room-.055)
  if ceiling and head then lift=math.max(lift-.045,math.min(lift,ceiling-head-.09)) end
  local t=r.target
  local dx=math.clamp(-hx,-.045,.045)
  local goalY=fit.back and fit.back+fit.thickness-hy or y-fit.depth-math.clamp(hy*.25,-.065,.065)
  if r.stock.wildlife then
   goalY=fit.back and math.clamp(goalY,y-.07,y+.07) or y
  end
  local dy=math.clamp(goalY-t[2],-.11,.11)
  local dz=math.clamp(lift-t[3],-.14,.10)
  transportLog(r,"cabin fit",string.format("model=%s seat=%s pad=%s back=%s roof=%s delta=%.3f,%.3f,%.3f",
   tostring(r.parentModel),r.anchor,tostring(fit.pad),tostring(fit.back),tostring(fit.roof),dx,dy,dz))
  if math.max(math.abs(dx),math.abs(dy),math.abs(dz))<.012 then return end
  local sent=call("ENTITY::ATTACH_ENTITY_TO_ENTITY","h,h,i32,v3,v3,b,b,b,b,i32->",
   h,car,r.bone,t[1]+dx-fit.cx,t[2]+dy-fit.cy,t[3]+dz-fit.cz,0,0,0,false,false,false,true,0)
  if sent then r.target={t[1]+dx,t[2]+dy,t[3]+dz} end
 end
 local function requestAttachedRide(a,p,car,model,method,seat,anchor,tx,ty,tz)
  local bone,cx,cy,cz=vehicleBone(car,"chassis")
  if not bone then bone,cx,cy,cz=vehicleBone(car,"bodyshell") end
  if not bone or not exitPoint(car,seat) then return false end
  local ride={id=p.id,parent=car,parentModel=model,method=method,seat=seat,anchor=anchor,bone=bone,target={tx,ty,tz}}
  if method=="seat" then
   -- The model top includes roof trim and sometimes accessories. Treat it
   -- as an upper bound only, in the same vehicle frame as the seat.
   local _,_,_,_,_,top=dimensions(model)
   local room=top and top-tz
   if room and room>.38 and room<1.6 then ride.room=room end
  end
  if method=="seat" and Posture.nativeSeat(a,p,ride) then
   -- Stock clips use the root at ground level. Align the paws to the seat.
   local root=V.mm3_64(p.model or a.model)
   local _,_,bottom=dimensions(root)
   ride.target[3]=tz+((bottom and bottom<0 and bottom>-.7) and -bottom or 0)
   ride.target[2]=ty-.045
   if ride.stock.wildlife then
    ride.target[2]=ty
    ride.target[3]=tz+math.clamp(-(bottom or 0),0,.45)
   end
   local _,_,otherY=vehicleBone(car,seat==0 and "seat_pside_r" or "seat_pside_f")
   local pitch=otherY and math.abs(otherY-ty) or 0
   if pitch<.45 or pitch>1.65 then pitch=.84 end
   ride.fit={x=tx,y=ty,z=tz,cx=cx,cy=cy,cz=cz,depth=math.clamp(pitch*.135,.08,.17),
    thickness=A.portable(p) and .085 or .145}
  elseif method=="seat" and not Posture.seat(a,p,ride) then
   transportLog(ride,"pose unavailable",ride.poseIssue or "skeleton or pose service")
   if p.species=="dog" then return false end
  end
  return beginTransport(a,ride,ride.target[1]-cx,ride.target[2]-cy,ride.target[3]-cz)
 end
 local function seatTarget(p,car,name,seat)
  local index,x,y,z=vehicleBone(car,name)
  if not index or (seat==1 and x>=-.08) or (seat~=1 and x<=.08) then return end
  local small=A.portable(p)
  local inward,lift=small and .055 or .07,small and .045 or .015
  local centered=x<0 and math.min(-.08,x+inward) or math.max(.08,x-inward)
  return centered,y-(small and .015 or .075),z+lift
 end
 local function bedFits(p)
  local xl,yl,zl,xh,yh,zh=dimensions(V.mm3_64(p.model))
  if xl and xh-xl<=1.05 and yh-yl<=1.7 and zh-zl<=1.45 then
   return -(xl+xh)/2,-(yl+yh)/2,math.max(0,-zl)+.05
  end
 end
 local lastPickup,bedPoint
 function A.calibrateBed()
  local me=player()
  if not me or not lastPickup or lastPickup.owner~=me or not onFoot(me) or not slow(me,.25)
   or not parentMatches(lastPickup) or not slow(lastPickup.parent,.1) then return false,"bed_stand" end
  local car,model=lastPickup.parent,lastPickup.parentModel
  local foot1=get("PED::GET_PED_BONE_INDEX","h,i32->i32",me,14201)
  local foot2=get("PED::GET_PED_BONE_INDEX","h,i32->i32",me,52301)
  if not boneValid(foot1) or foot1==0 then foot1=boneIndex(me,"SKEL_L_Foot") end
  if not boneValid(foot2) or foot2==0 then foot2=boneIndex(me,"SKEL_R_Foot") end
  if foot1==foot2 or foot1==0 or foot2==0 then return false,"bed_stand" end
  local x1,y1,z1=localPoint(car,boneWorld(me,foot1))
  local x2,y2,z2=localPoint(car,boneWorld(me,foot2))
  local _,yl,zl,_,_,zh=dimensions(model)
  if not (x1 and x2 and yl and math.abs(z1-z2)<.15 and vehicleBone(car,"chassis")) then return false,"bed_stand" end
  local x,y,z=(x1+x2)/2,(y1+y2)/2,math.min(z1,z2)-.08
  if math.abs(x)>.3 or y<yl+.85 or y>-.7 or z<math.max(.15,zl+.5) or z>zh-.35 then
   trace("ride",string.format("bed calibration rejected model=%s point=(%.2f,%.2f,%.2f)",tostring(model),x,y,z))
   return false,"bed_stand"
  end
  bedPoint={parent=car,parentModel=model,owner=me,x=x,y=y,z=z}
  trace("ride",string.format("bed calibrated model=%s point=(%.2f,%.2f,%.2f)",tostring(model),x,y,z))
  return true,"bed_calibrated"
 end
 local function reserved(car,method,seat)
  for _,other in pairs(A.active) do
   local r=other.ride
   if r and r.parent==car and r.method==method and r.seat==seat then return true end
  end
  return false
 end
 local function phoneDrawn(me)
  if ui and ui.phone and optional(ui.phone.is_open)==true then return true end
  return me and has("PED::IS_PED_RUNNING_MOBILE_PHONE_TASK")
   and get("PED::IS_PED_RUNNING_MOBILE_PHONE_TASK","h,b->b",me,false)==true
 end
 local function updateCarry(a)
  local ride=a.ride
  if not ride or ride.exiting then return end
  if ride.method=="carry" and phoneDrawn(a.owner) then
   local released=A.releaseAttachedRide(a,false,"phone_open")
   A.transportNote=released and "carry_down" or "carry_returning"
  elseif ride.stock then Posture.updateStock(ride);Posture.fitCabin(a,ride)
  elseif ride.rig then Posture.update(a) end
 end
 function A.carry(p,release)
  local a,me=A.active[p.id],player()
  if not a or not me or a.owner~=me or not same(a.h,a.model) then return false,"not_active" end
  if release then
   if not a.ride or a.ride.method~="carry" then return false,"not_carrying" end
   local restored=A.releaseAttachedRide(a,false,"put_down")
   return true,restored and "carry_down" or "carry_returning"
  end
  if a.trick then A.stopTrick(a,"carry") end
  if phoneDrawn(me) or not A.portable(p) or a.ride or not transportReady(a,p,me) then return false,"carry_unavailable" end
  if not onFoot(me) or get("ENTITY::IS_ENTITY_DEAD","h->b",me)~=false or dist(a.h,me)>2.5
   or reserved(me,"carry",nil) then return false,"carry_near" end
  local model=hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",me))
  if not model then return false,"carry_unavailable" end
  local ride={id=p.id,parent=me,parentModel=model,method="carry",anchor="SKEL_ROOT",bone=0}
  local offset=Posture.carry(a,p,ride)
  if not offset or not beginTransport(a,ride,offset[1],offset[2],offset[3],ride.yaw or math.pi/2) then
   return false,"carry_unavailable"
  end
  a.mode="follow"
  return true,"carry_requested"
 end
 local function startHidden(a,p,car,model)
  local ride={id=p.id,parent=car,parentModel=model,method="hidden"}
  return beginTransport(a,ride)
 end
 local function verifyTransport(a,ride)
  local collision=get("ENTITY::GET_ENTITY_COLLISION_DISABLED","h->b",a.h)
  local visible=get("ENTITY::IS_ENTITY_VISIBLE","h->b",a.h)
  if ride.method=="hidden" then return collision==true and visible==false end
  local attached=attachedToParent(a,ride)
  if attached==true then
   ride.wasAttached=true
   if ride.method=="seat" then
    if visible==false then call("ENTITY::SET_ENTITY_VISIBLE","h,b->",a.h,true) end
    if collision==false then call("ENTITY::SET_ENTITY_COLLISION","h,b,b,b->",a.h,false,true,false) end
   end
  end
  if attached~=true or collision~=true or visible~=true or not A.visible(a.h) then return false end
  local x,y,z=coords(a.h)
  local u,v,w
  if ride.target then u,v,w=worldPoint(ride.parent,table.unpack(ride.target))
  else u,v,w=boneWorld(ride.parent,ride.bone) end
  if not x or not u then return false end
  local errorDistance=math.sqrt((x-u)^2+(y-v)^2+(z-w)^2)
  return errorDistance<=(ride.method=="carry" and .65 or .45),errorDistance
 end
 local function rideWithOwner(a,p,me)
  local ride=a.ride
  local car=vehicleOf(me)
  if ride then
   local reason=ride.exiting
   if not reason and (a.owner~=me or not parentMatches(ride) or get("ENTITY::IS_ENTITY_DEAD","h->b",me)==true) then
    reason="owner_or_parent_changed"
   elseif not reason and ride.method=="carry" then
    if not onFoot(me) or a.mode~="follow" or get("PED::IS_PED_RAGDOLL","h->b",me)==true
     or get("PED::IS_PED_SHOOTING","h->b",me)==true
     or get("PLAYER::IS_PLAYER_FREE_AIMING","i32->b",0)==true then reason="carry_interrupted" end
   elseif not reason and (car~=nil and car~=ride.parent or a.mode~="follow") then
    reason="exit"
   elseif not reason and ride.method=="seat" and not passengerSeatFree(ride.parent,ride.seat) then
    reason="seat_occupied"
   end
   if not reason then
    local confirmed,delta=verifyTransport(a,ride)
    -- Streaming and camera switches can briefly lose the drawable or a transform.
    -- A real occupant or an owner change still takes precedence above.
    if ride.method=="seat" then
     if confirmed then
      if ride.missedAt then transportLog(ride,"recovered") end
      ride.missedAt=nil
     elseif not ride.missedAt then
      ride.missedAt=A.elapsed
      transportLog(ride,"rechecking","position_error="..tostring(delta))
     end
    end
    if not confirmed and A.elapsed>=ride.deadline and (not ride.missedAt or A.elapsed-ride.missedAt>=1.5) then
     reason=ride.confirmed and "lost" or "unconfirmed"
     transportLog(ride,reason,"position_error="..tostring(delta))
    elseif confirmed and not ride.confirmed then
     ride.confirmed=true
     transportLog(ride,"confirmed","position_error="..tostring(delta))
     if ride.method=="carry" then A.transportNote="carry_on" end
    end
   end
   if reason then
    local released=A.releaseAttachedRide(a,false,reason)
    if not released then return true end
    if ride.method=="carry" then
     if reason=="phone_open" then A.transportNote="carry_down"
     elseif reason~="put_down" then A.transportNote=ride.confirmed and "carry_down" or "carry_unavailable" end
    elseif car==ride.parent and transportReady(a,p,me) and a.mode=="follow"
     and (reason=="lost" or reason=="unconfirmed" or reason=="native_error" or reason=="seat_occupied") then
     if ride.method=="seat" then
      a.retryRide=A.elapsed+.5
      a.failedSeat={car=car,seat=ride.seat,untilTime=A.elapsed+3}
      transportLog(ride,"retry when stopped","reason="..reason)
      return false
     end
     a.rejectedRide=car
     if ride.method~="hidden" then return startHidden(a,p,car,ride.parentModel) end
    end
    return false
   end
   if ride.method=="hidden" and ride.confirmed then
    local x,y,z=worldPoint(ride.parent,0,-3,1)
    if not x or not movePet(a.h,x,y,z) then ride.exiting="move_failed" end
   end
   if A.elapsed>=ride.nextGround then
    ride.nextGround=A.elapsed+1
    local safe
    if ride.method=="carry" then safe=groundNear(me,0,.9,1.3)
    else safe=exitPoint(ride.parent,ride.seat) end
    ride.safe=safe or ride.safe
   end
   return true
  end
  if a.seatPrep then
   if car~=a.seatPrep.car or a.mode~="follow" or A.elapsed>a.seatPrep.at+1 then
    a.seatPrep=nil
   elseif A.elapsed<a.seatPrep.at then return true end
  end
  if a.mode~="follow" or A.waterOnly(p) or A.elapsed<(a.retryRide or 0) then return false end
  a.retryRide=A.elapsed+1
  if car==nil then return false end
  if not N.handle_valid(car) then a.rejectedRide=nil;a.failedSeat=nil;a.waitingSeat=nil;return false end
  if car==a.rejectedRide or not exists(car) or not slow(car,1) or dist(a.h,car)>8 or not transportReady(a,p,me) then return false end
  local model=hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",car))
  if not model or not (cargoVehicle(model) or get("0x53852E42645E00E9","u64->b",model)==true) then return false end
  if largeRide[p.species] then
   -- Keep large animals invisible even if a pickup was calibrated.
   if cargoVehicle(model) then
    trace("ride","id="..p.id.." bed unavailable model="..tostring(model))
    return startHidden(a,p,car,model)
   end
   a.rejectedRide=car
   if A.elapsed>=(A.nextCargoNotice or 0) then
    A.nextCargoNotice=A.elapsed+4
    bagNotice("Крупному питомцу нужен грузовой транспорт.", "Large pets need a cargo vehicle.")
   end
   return false
  end
  if cabinSpecies[p.species] and not (p.species=="snake" and (p.model or ""):find("_python")) then
   local count=get("VEHICLE::GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS","h->i32",car)
   if type(count)=="number" and count>=1 and count<=15 then
    for seat=0,math.min(count-1,2) do
     local failed=a.failedSeat
     if failed and failed.car==car and failed.seat==seat and A.elapsed<failed.untilTime then continue end
     if reserved(car,"seat",seat) or not passengerSeatFree(car,seat) then continue end
     -- Sample a settled skeleton rather than a running stride.
     if p.species=="dog" and not a.seatPrep and call("TASK::TASK_STAND_STILL","h,i32->",a.h,800) then
      a.seatPrep={car=car,at=A.elapsed+.38}
      a.retryRide=a.seatPrep.at
      return true
     end
     local name=seatBones[seat]
     local x,y,z=seatTarget(p,car,name,seat)
     if x and requestAttachedRide(a,p,car,model,"seat",seat,name,x,y,z) then a.seatPrep=nil;a.waitingSeat=nil;return true end
     trace("ride","id="..p.id.." seat unavailable seat="..seat.." model="..tostring(model).." anchor="..name)
    end
   end
   if a.waitingSeat~=car then
    a.waitingSeat=car
    trace("ride","id="..p.id.." waiting for visible seat model="..tostring(model))
    bagNotice("Нет доступного места. Питомец остаётся снаружи.","No usable seat. Your pet stays outside.")
   end
   return false
  end
  return startHidden(a,p,car,model)
 end
 local function rememberPickup(me)
  if lastPickup and lastPickup.owner~=me then lastPickup=nil;bedPoint=nil end
  if not me then return end
  local car=vehicleOf(me)
  if not exists(car) or get("0x8F49AC9944BF22DD","h,i32->h",car,-1)~=me then return end
  local model=hashkey(get("ENTITY::GET_ENTITY_MODEL","h->u64",car))
  if openBeds[model] and (not lastPickup or lastPickup.parent~=car or lastPickup.parentModel~=model) then
   lastPickup={parent=car,parentModel=model,owner=me}
   bedPoint=nil
  end
 end
 function A.checkStory()
  if not N.available() then return end
  local mission=optional(V.story and V.story.is_mission_active)
  if type(mission)~="boolean" and has("VISE::_IS_MISSION_ACTIVE") then mission=get("VISE::_IS_MISSION_ACTIVE","->b") end
  local scene=get("ANIMSCENE::_IS_CUTSCENE_PLAYING","->b")
  if type(mission)=="boolean" then A.inMission=mission end
  if type(scene)=="boolean" then A.inScene=scene end
  local busy=A.inMission==true or A.inScene==true
  if busy then A.storyUntil=A.elapsed+.5 end
  busy=busy or A.elapsed<(A.storyUntil or 0)
  if busy==(A.storyBusy==true) then return end
  A.storyBusy=busy
  trace("story","paused="..tostring(busy).." mission="..tostring(mission).." scene="..tostring(scene))
  if not busy then return end
  wheel.open=false;wheel.choice=0;wheel.target=nil
  fetch=nil;A.candidate=nil;A.recallNote=nil
  for id,r in pairs(A.pending) do r.cancel=true;A.status[id]="returning" end
  for id,a in pairs(A.active) do a.storyReturn=true;A.status[id]="returning";clearMark(id) end
  A.hideInteraction()
  if A.calming then A.cancelCalming() end
 end
 local function storyReturn(id,a,p)
  clearMark(id)
  if cargo[id] and not drop(id) then return end
  if exists(a.h)==false or knownDifferent(a.h,a.model) then
   if a.ride then Posture.clear(a.ride) end
   A.active[id]=nil;A.status[id]="home";return
  end
  if not same(a.h,a.model) then return end
  if a.ride and not A.releaseAttachedRide(a,true,"story") then return end
  if a.cleanup or not p or not a.ambient then A.undoAdopt(id);return end
  if not player() then return end
  A.dismiss(p)
 end
 function A.tick(dt,findPet)
  A.elapsed=A.elapsed+math.max(0,math.min(1,dt or 0))
  if not N.available() then
   A.ready=0
   for id,r in pairs(A.pending) do r.cancel=true;A.status[id]="returning" end
   return
  end
  retryRestore()
  A.ready=A.ready+math.max(0,math.min(1,dt or 0))
  for id,r in pairs(A.pending) do
   if not r.cancel and (A.elapsed-r.start>C.spawnTimeout or player()~=r.owner) then
    r.cancel=true; A.status[id]="returning";trace("recall","cancel id="..id.." waiting for result")
   end
   if r.cancel and r.poll and A.elapsed<r.poll then continue end
   r.poll=A.elapsed+.25
   local ok,state,h=call("VISE::_CREATE_RESULT","u32->i32,h",r.request)
   if ok and (state==2 or state==3 or state==0) then
    -- Hold the request while the ready handle cannot yet be identified.
    local identified=state==2 and same(h,r.model)
    if state==2 and exists(h)==true then
     trace("recall","model_check id="..id.." expected="..V.mm3_64(r.model).." actual="..tostring(get("ENTITY::GET_ENTITY_MODEL","h->u64",h)).." match="..tostring(identified))
    end
    if state==2 and not identified and not (exists(h)==true and knownDifferent(h,r.model)) then
     if not r.warned then trace("recall","handle unconfirmed id="..id);r.warned=true end
     if exists(h)~=false or A.elapsed-r.start<C.spawnTimeout+5 then continue end
     trace("recall","ready entity gone id="..id)
    end
    trace("recall","state="..state.." id="..id.." cancel="..tostring(r.cancel==true))
    call("VISE::_CREATE_RELEASE","u32->",r.request); A.pending[id]=nil
    local p=findPet(id); local me=player()
    if identified then
     local a={restoreHealth=true,h=h,model=r.model,owner=r.owner,mode="follow",last=0,untilTime=A.elapsed+2,verifying=true}
     lifecycle(id,a,"created",me);a.firstAI=true
     A.active[id]=a; A.status[id]="verifying"
     if r.cancel or not p or not me or me~=r.owner or not friendly(h,me) or not call("ENTITY::SET_ENTITY_AS_MISSION_ENTITY","h,b,b->",h,true,false) then a.cleanup=true; A.status[id]="cleanup"
     else call("ENTITY::SET_ENTITY_VISIBLE","h,b->",h,true); call("ENTITY::RESET_ENTITY_ALPHA","h->",h) end
    else A.status[id]="failed" end
   end
  end
  if A.storyBusy then
   A.stopTrick(nil,"story")
   for id,a in pairs(A.active) do
    a.storyReturn=true
    if A.elapsed>=(a.storyRetry or 0) then a.storyRetry=A.elapsed+.25;storyReturn(id,a,findPet(id)) end
   end
   return
  end
  for _,a in pairs(A.active) do
   if a.ride then updateCarry(a) end
  end
  if A.elapsed-(A.lastSweep or -10)<.25 then return end; A.lastSweep=A.elapsed
  local me=player()
  rememberPickup(me)
  for id,h in pairs(A.home) do
   local p=findPet(id)
   local present=exists(h)
   if present==true then
    missingHome[id]=nil
    if not p or knownDifferent(h,p.model) or get("ENTITY::IS_ENTITY_DEAD","h->b",h)==true then
     forgetHome(id,"dead_or_reused")
    elseif guarded[id] then watchHome(id,guarded[id],me) end
   elseif present==false then
    missingHome[id]=missingHome[id] or A.elapsed
    if A.elapsed-missingHome[id]>=20 then
     forgetHome(id,"expired")
    end
   end
  end
  for id,a in pairs(A.active) do
   local p=findPet(id)
   local present=exists(a.h)
   if a.storyReturn then storyReturn(id,a,p);continue end
   if a.ride and (not me or a.owner~=me or not present or (p and A.blocked(p.species))
    or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==true or get("ENTITY::IS_ENTITY_DEAD","h->b",me)==true) then
    if not A.releaseAttachedRide(a,true,"owner_or_pet_unavailable") then continue end
   end
   if a.firstAI then
    lifecycle(id,a,a.followAt and "after_follow" or "first_ai",me);a.firstAI=nil
   end
   if p and p.species=="dog" and present and me==a.owner and not a.pauseAt and not a.cleanup and not a.verifying and same(a.h,a.model) then
    updateDogReaction(a)
   end
   local function pause()
    if a.trick then A.stopTrick(a,"unavailable") end
    a.pauseAt=a.pauseAt or A.elapsed
    A.status[id]="verifying"
    if A.elapsed-a.pauseAt>20 then
     if a.ambient and same(a.h,a.model) then
      if not a.temporary and (a.wasHostile or C.species[p.species].predator) then
       if not cargo[id] or drop(id) then
        if me and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)==false then friendly(a.h,me) end
        park(id,a,me or a.owner)
       end
       return
      end
      A.home[id]=a.h
     end
     A.undoAdopt(id)
    end
   end
   if a.cleanup or not p then A.undoAdopt(id)
   elseif A.blocked(p.species) then
    if a.ambient and not a.temporary and present and same(a.h,p.model) and get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==false then
     if not cargo[id] or drop(id) then
      if me and get("ENTITY::IS_ENTITY_A_MISSION_ENTITY","h->b",a.h)==false then friendly(a.h,me) end
      park(id,a,me or a.owner)
     end
    else A.undoAdopt(id) end
   elseif a.recalling then checkRecall(id,a,p,me)
   elseif a.verifying then
    if A.elapsed>=a.untilTime then
     if not same(a.h,a.model) or not me or me~=a.owner or get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)~=false
      or not A.visible(a.h) or not relation(a.h,me) or (not a.followAt and not follow(a.h,me,p)) then
      lifecycle(id,a,"failed",me)
      A.undoAdopt(id)
      if not A.active[id] then A.status[id]="failed" end
     elseif not a.followAt then
      a.followAt=A.elapsed;a.firstAI=true
      lifecycle(id,a,"follow_sent",me)
     else
      a.verifying=false;a.last=A.elapsed
      A.status[id]="active";lifecycle(id,a,"confirmed",me)
     end
    end
   elseif not present or not me then pause()
   elseif not same(a.h,a.model) then
    local model=get("ENTITY::GET_ENTITY_MODEL","h->u64",a.h)
    if model and hashkey(model)~=hashkey(V.mm3_64(a.model)) then
     if a.trick then A.stopTrick(a,"model changed") end
     if a.ride then Posture.clear(a.ride) end
     clearMark(id);drop(id);A.active[id]=nil;A.status[id]="home"
    else pause() end
   elseif get("ENTITY::IS_ENTITY_DEAD","h->b",a.h)==true then
    trace("inactive","dead id="..id); A.undoAdopt(id)
   elseif a.trick and A.tickTrick(a,p,me) then
    -- Keep the existing follow/stay mode; resume it when the clip ends.
   elseif rideWithOwner(a,p,me) then
    A.status[id]="active"
   elseif a.temporary then
    if get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)~=false then
     A.undoAdopt(id)
    elseif dist(a.h,me)>100 or not A.visible(a.h) then
     pause()
    elseif a.mode=="stay" then
     a.owner=me; a.pauseAt=nil; A.status[id]="stay"
    elseif a.owner~=me or a.pauseAt or (not A.fetching(id) and A.elapsed-a.last>=2) then
     if follow(a.h,me,p,true) then
      a.owner=me; a.last=A.elapsed; a.pauseAt=nil; A.status[id]="active"
     else pause() end
    end
   else
    local d=dist(a.h,me)
    local mine=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",me)
    local group=get("PED::GET_PED_RELATIONSHIP_GROUP_HASH","h->u32",a.h)
    local combat=get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)
    local ordered=a.mode=="attack" and a.fight and a.owner==me and not a.pauseAt
    if ordered then
     local ownerHit=damageFlag(a,me)
     combat=ownerHit==true and a.fight.ownerHit==false
     a.fight.ownerHit=ownerHit
    end
    if d>100 or not A.visible(a.h) or not mine or mine==0 or combat==nil then pause()
    elseif ordered and not combat then
     updateAttack(a,p,me)
    elseif me~=a.owner or a.pauseAt or combat or group~=mine or get("PED::_GET_BLOCKING_OF_NON_TEMPORARY_EVENTS","h->b",a.h)~=true then
     if a.nextRepair and A.elapsed<a.nextRepair then pause();continue end
     a.nextRepair=A.elapsed+1
     trace("rebind","id="..id.." switch="..tostring(me~=a.owner).." combat="..tostring(combat).." group="..tostring(group).." target="..mine)
     if a.mode=="attack" then a.mode="follow"; a.enemy=nil end
     if friendly(a.h,me) and get("PED::IS_PED_IN_COMBAT","h,h->b",a.h,me)==false
       and (a.mode=="stay" or follow(a.h,me,p)) then
      a.owner=me; a.last=A.elapsed; a.pauseAt=nil; a.nextRepair=nil
      trace("rebind","ok id="..id.." mode="..a.mode)
      A.status[id]=a.mode=="stay" and "stay" or "active"
     else pause() end
    elseif a.mode=="attack" then
     updateAttack(a,p,me)
    elseif a.mode=="follow" and not A.fetching(id) and A.elapsed-a.last>=math.max(1.5,7-p.levels.obedience-.2*p.levels.special-.5*(A.packBonus or 0)) then
     if follow(a.h,me,p) then a.last=A.elapsed; A.status[id]="active" end
    end
   end
  end
  local ok,err=pcall(gear,findPet); if not ok and not A.gearError then A.gearError=true; V.log(tostring(err)) end
 end
 return A
end

end)()
local start = (function()
return function(C,M,A,V)
 local KEY="wildlife_phone_v2"
 local readOK,saved=pcall(V.storage.get,KEY)
 if readOK and saved==nil and V.storage.keys then
  local ok,keys=pcall(V.storage.keys)
  readOK=ok and type(keys)=="table" and table.find(keys,KEY)==nil
 end
 -- Versions without predatorChoice already stored the user's boolean.
 local s=saved==nil and M.new() or M.copy(saved)
 if type(s)=="table" and s.version==2 and s.predatorChoice==nil then s.predatorChoice=true end
 if type(s)=="table" and type(s.pets)=="table" then
  for _,pet in ipairs(s.pets) do
   if type(pet)=="table" then M.importTraining(pet) end
  end
 end
 if not readOK or not M.valid(s) then
  V.log("Wildlife save LOCKED: invalid or unreadable wildlife_phone_v2; zero writes. Restore scripts/.data/wildlife_companion.json")
  V.events.on("phone_kit.call",function(c)
   if type(c)=="table" and c.app=="wildlife" and c.fn=="wildlife.action" and type(c.id)=="number" then
    V.events.emit("phone_kit.reply",{id=c.id,ok=false,v=type(s)=="table" and s.lang=="ru" and "Wildlife: сохранение недоступно. Запись отключена. См. README-RU." or "Wildlife: save unavailable. Writes are disabled. See README.md."})
   end
  end)
  return
 end
 -- Older v2 profiles already have the canonical model name. Defer disk changes.
 for _,p in ipairs(s.pets) do p.modelHash=p.modelHash or V.mm3_64(p.model) end
 A.trace("save","v2 profiles="..#s.pets.." revision="..s.revision.." journal="..tostring(s.journal~=nil))
 A.predatorTest=s.predatorTest
 A.lang=s.lang
 local note="ready"
 local queue={}
 local seen={}
  local retryAt=0
  local handoverProbe
 local function persist(nextState)
  if not M.valid(nextState) then return false end
  local ok,result=pcall(V.storage.set,KEY,nextState)
  if not ok or result~=true then
   A.trace("save","unconfirmed revision="..nextState.revision)
   return false
  end
  s=nextState; A.predatorTest=s.predatorTest; A.lang=s.lang; return true
 end
 local function commit(nextState)
  nextState.revision=s.revision+1
  return persist(nextState)
 end
 function A.dartCredits(hero) return s.dartCredits and s.dartCredits[hero] or 0 end
 local function pay(nextState,cost,op)
  if cost==0 then if commit(nextState) then return true end; return false,"save_failed" end
  if s.journal then return false,"payment_locked" end
  -- Both the intent and result must fit schema bounds before invoking cash.
  if s.revision>999999998 or s.spent+cost>1000000000000 or not M.valid(nextState) then return false,"save_failed" end
  local before,wallet,bank=A.balance()
  if before==nil then return false,"money_unavailable" end
  if before<cost then return false,"insufficient" end
  -- Save intent before spending. A crash/ambiguous native response locks further purchases rather than re-debiting.
  local intent=M.copy(s); intent.journal={cost=cost,before=before,op=op,wallet=wallet,bank=bank}
  if not commit(intent) then return false,"save_failed" end
  local cash=math.min(cost,wallet)
  local remainder=cost-cash
  if cash>0 and A.money(-cash)~=wallet-cash then
   V.log("Wildlife: wallet debit uncertain; transaction locked")
   return false,"payment_locked"
  end
  if remainder>0 then
   local taken=A.bankDebit(remainder)
   -- Only a definitive refusal permits a refund. Never replay an ambiguous debit.
   if taken==0 then
    if cash>0 and A.money(cash)~=wallet then return false,"payment_locked" end
    local cancelled=M.copy(s); cancelled.journal=nil
    if not commit(cancelled) then return false,"payment_locked" end
    return false,"insufficient"
   end
   if taken~=remainder then
    V.log("Wildlife: BuckMe debit uncertain; transaction locked")
    return false,"payment_locked"
   end
  end
  nextState.journal=nil; nextState.spent=s.spent+cost
  if not commit(nextState) then V.log("Wildlife: debit confirmed but save failed; transaction locked"); return false,"payment_locked" end
  return true
 end
 local tameNotice
 local debugRoll=false
 local streak
 local function failedHint(c,key,item,chance)
  if not streak or streak.h~=c.h or streak.model~=c.model or streak.hero~=key then
   streak={h=c.h,model=c.model,hero=key,count=0}
  end
  streak.count+=1
  if streak.count%6~=0 then return "tame_failed" end
  local skill=M.progress(s,key)
  if item~="elite" and chance<.95 then
   if skill.taming<5 then return "tame_tip_both" end
   return "tame_tip_food"
  end
  if skill.taming<5 and chance<.95 then return "tame_tip_skill" end
  return "tame_tip_max"
 end
 local function tame(c,chance,profile,key,item)
  retryAt=A.elapsed+C.retrySeconds
  local roll=math.random()
  A.lastTarget=c.model
  A.trace("attempt",string.format("species=%s model=%s hash=%s chance=%.5f roll=%.5f",c.species,c.model,V.mm3_64(c.model),chance,roll))
  if debugRoll then A.trace("debug","DEBUG 100% roll bypass model="..c.model)
  elseif roll>=chance then
   local failed=M.copy(s)
   M.earn(failed,key,"taming",5)
   if not commit(failed) then return false,"save_failed" end
   A.showFailedChance(chance)
   return false,failedHint(c,key,item,chance)
  end
  streak=nil
  local n=M.copy(s); local p=profile and M.pet(n,profile) or M.add(n,c.species,c.model)
  if p.model~=c.model or A.active[p.id] or A.pending[p.id] or A.home[p.id] then return false,"invalid" end
  A.endDart(c.h)
  local started,reason=A.beginCalming(c,p,profile)
  if started~=nil then
   if started and A.calming then A.calming.skillKey=key end
   return started,reason
  end
  if not A.adopt(c,p) then return false,"tame_api_failed" end
  M.earn(n,key,"taming",25)
  if not commit(n) then A.undoAdopt(p.id); return false,"save_failed" end
  return true,A.active[p.id].temporary and "tamed_managed" or "tamed"
 end
 -- Opt-in phone actions. No animation, task, item or cash natives.
 local affectionAt,walkAt,walk={},{},nil
 local function reward(p,points)
  if not p or s.journal or s.socialEnabled==false or p.bond>=100 then return false,"unavailable" end
  local n=M.copy(s)
  local edited=M.pet(n,p.id)
  M.bondGain(n,edited,A.heroKey(),points,points*5)
  if not commit(n) then return false,"save_failed" end
  return true
 end
 local function socialAction(op,id)
  if op=="walk_cancel" and walk and walk.id==id then walk=nil;return true,"walk_stopped" end
  if s.socialEnabled==false or walk then return false,"unavailable" end
  local p=M.pet(s,id)
  if not p or p.bond>=100 then return false,"unavailable" end
  local sample,why=A.socialSample(p,op=="walk")
  if not sample then return false,why end
  if op=="attention" then
   if A.elapsed<(affectionAt[id] or 0) then return false,"wait" end
   local ok,err=reward(p,1)
   if not ok then return false,err end
   affectionAt[id]=A.elapsed+60
   return true,"attention_"..p.temperament
  end
  if op~="walk" or A.elapsed<(walkAt[id] or 0) then return false,"wait" end
  walk={id=id,last=sample,meters=0,at=A.elapsed,deadline=A.elapsed+120}
  return true,"walk_started"
 end
 local function updateWalk()
  if not walk then return end
  local w=walk
  local p=M.pet(s,w.id)
  local sample
  if not s.journal and s.socialEnabled~=false and A.elapsed<=w.deadline then sample=A.socialSample(p,true) end
  local prev=w.last
  if not sample or sample.owner~=prev.owner or sample.pet~=prev.pet then
   walk=nil;note="walk_stopped";A.trace("walk","cancel id="..w.id)
   return
  end
  local dt=A.elapsed-w.at
  if dt<.5 then return end
  local heroStep=math.sqrt((sample.x-prev.x)^2+(sample.y-prev.y)^2)
  local petStep=math.sqrt((sample.px-prev.px)^2+(sample.py-prev.py)^2)
  w.last=sample;w.at=A.elapsed
  if heroStep>5*dt or petStep>9*dt or math.min(heroStep,petStep)<.1 then return end
  w.meters+=math.min(heroStep,petStep)
  if w.meters<30 then return end
  walk=nil
  local ok,why=reward(p,2)
  note=ok and "walk_done" or why
  if ok then
   walkAt[w.id]=A.elapsed+120
   if V.gameui and V.gameui.notice then
    pcall(V.gameui.notice,"toast","Wildlife",s.lang=="en" and "Walk complete. Bond increased." or "Прогулка завершена. Привязанность выросла.",nil,3)
   end
  end
  A.trace("walk","id="..w.id.." result="..note)
 end
 local function state(view)
  local result=M.copy(s); result.journal=s.journal~=nil
  result.handlers=nil
  result.rifleLicenses=nil; result.dartCredits=nil
  if view=="shop" or view=="supplies" then result.rifle=A.rifleState(s.rifleLicenses,true) end
  result.skillsHero=M.progress(s,A.heroKey())
  result.walkId=walk and walk.id
   result.cash,result.wallet,result.bank=A.balance(); result.note=note; result.ready=A.ready>=C.minimumReady
   if result.note=="rifle_pending" or result.note=="rifle_retry" or result.note=="rifle_owned" then
    local r=result.rifle
    result.note=r and (r.owned and "rifle_owned" or r.pending and "rifle_pending" or r.paid and "rifle_retry") or "ready"
   end
   result.handoverProbe=handoverProbe
  result.candidate=nil; result.scanInfo=A.scanInfo
  if A.candidate and A.elapsed<=A.candidate.untilTime then result.candidate={species=A.candidate.species,model=A.candidate.model} end
  result.nearby={}
  if result.candidate then
   local species=result.candidate.species
   result.candidate.treats={}
   for _,item in ipairs({"ordinary","premium","elite"}) do
    if M.acceptsTreat(species,item,result.candidate.model) then result.candidate.treats[item]=M.chance(species,item,result.skillsHero.bonus) end
   end
   for i,c in ipairs(A.nearby) do
    result.nearby[i]={species=c.species,distance=c.distance,selected=c==A.candidate}
   end
  end
  result.debugRoll=debugRoll; result.calming=A.calming~=nil
  result.preferredTreat=s.preferredTreat or "ordinary"
  result.retry=math.max(0,math.ceil(retryAt-A.elapsed))
  result.species={}; result.items={}; result.bags=C.bags; result.carrierPrices=M.carrierPrices; result.skills=C.skills; result.maxLevel=C.maxLevel; result.collarPrice=C.collarPrice
  for k,d in pairs(C.species) do
   result.species[k]={chance=M.chance(k,M.minimumTreat(k),result.skillsHero.bonus),minimumTreat=M.minimumTreat(k),bag=d.bag,locked=A.blocked(k)==true}
  end
  for k,d in pairs(C.treats) do result.items[k]=d.price end
  result.treatMultipliers={premium=C.treats.premium.mul,elite=C.treats.elite.mul}
  result.items.care=C.carePrice
  for _,p in ipairs(result.pets) do
   if p.species=="dog" or p.species=="cat" or p.species=="pig" then
    p.attentionWait=math.max(0,math.ceil((affectionAt[p.id] or 0)-A.elapsed))
    p.walkWait=math.max(0,math.ceil((walkAt[p.id] or 0)-A.elapsed))
    if walk and walk.id==p.id then p.walkMeters=math.floor(walk.meters) end
   end
   p.guarded=A.guarded(p.id);p.waterOnly=A.waterOnly(p);p.temporary=A.active[p.id]~=nil and A.active[p.id].temporary==true; p.linked=A.home[p.id]~=nil; p.carrierEligible=M.carrierEligible(p);p.bagLimit=M.bagLimit(p);p.carrierLevel=M.carrierLevel(p);p.canCarry=A.canCarry(p);p.state=A.status[p.id] or "home"; p.used=M.used(p.bag); p.capacity=M.capacity(p.bag)
   local active=A.active[p.id]
   local ride=active and active.ride
   p.transport=ride and (ride.exiting and "returning" or ride.confirmed and ride.method or "boarding") or nil
   p.carrying=ride and ride.method=="carry" or nil
   p.tricks=A.trickOptions(p)
   p.trick=active and active.trick or nil
   p.poseMissing=ride and ride.confirmed and (ride.method=="seat" or ride.method=="carry") and not ride.rig and not ride.stock or nil
   p.portable=A.portable(p) and (p.state=="active" or p.state=="stay") and not p.temporary or nil
   p.levels={damage=p.levels.damage,speed=p.levels.speed,vitality=p.levels.vitality}
   p.costs={}; for _,k in ipairs(C.skills) do p.costs[k]=M.cost(p,k) or 0 end
   p.vetCost=C.vetBase+math.floor(C.species[p.species].lo*.15)
  end
  return result
 end
  local function syncHealth()
   if s.journal or not next(A.active) then return end
   local n
   for _,p in ipairs(s.pets) do
    local active=A.active[p.id]
    if active and active.model then A.applyVitality(p,false) end
    local percent=active and A.petHealth(p)
    if percent and active.restoreHealth then
     active.restoreHealth=nil
     if p.condition>0 and p.condition~=percent then
      percent=A.setPetHealth(p,p.condition) or percent
     end
    end
    if percent and p.condition~=percent then
     n=n or M.copy(s)
     M.pet(n,p.id).condition=percent
    end
   end
   if n then commit(n) end
  end
  local function tameInWorld()
   if s.journal then return false,"payment_locked" end
   if A.calming then return false,"unavailable" end
   if A.elapsed<retryAt then return false,"wait" end
   if #s.pets>=C.maxPets then return false,"pet_limit" end
   local c,msg=A.candidateNow()
   if not c then return false,msg end
   if A.distance(c)>3 then return false,"closer" end
   local preferred=s.preferredTreat or "ordinary"
   local order={preferred}
   for _,item in ipairs({"ordinary","premium","elite"}) do
    if item~=preferred then table.insert(order,item) end
   end
   for _,item in ipairs(order) do
    if (s.supplies[item] or 0)>0 and M.acceptsTreat(c.species,item,c.model) then
     local nextState=M.copy(s)
     if not M.take(nextState.supplies,item) or not commit(nextState) then return false,"save_failed" end
     A.showTreatCount(item,nextState.supplies[item] or 0)
     local key=A.heroKey()
     A.trace("feed","used "..item.." species="..c.species)
     return tame(c,M.chance(c.species,item,M.progress(s,key).bonus),nil,key,item)
    end
   end
   local minimum=M.minimumTreat(c.species,c.model)
   return false,minimum=="elite" and "need_vip" or minimum=="premium" and "need_premium" or "no_supply"
  end
  local function action(op,a)
   if op=="state" then return true,"ready" end
   if A.storyBusy and (op=="calibrate_bed" or op=="summon" or op=="dismiss" or op=="follow" or op=="stay" or op=="walk" or op=="attention" or op=="handover_probe") then return false,"story_busy" end
   if op=="tame" then return false,"invalid" end
   if op=="debug_roll" and type(a.enabled)=="boolean" then
    debugRoll=a.enabled;A.trace("debug","DEBUG 100% enabled="..tostring(debugRoll));return true,"done"
   end
   if op=="report" then
    local p=M.pet(s,a.id)
    if not p then return false,"no_pet" end
    return A.report(p)
   end
  if A.calming and op~="walk_cancel" and not (op=="pet_trick" and a.trick=="stop") then
   return false,"calming"
  end

  if op=="buy_darts" then
   if A.storyBusy or A.ready<C.minimumReady then return false,"unavailable" end
   if s.journal then return false,"payment_locked" end
   local r=A.rifleState(s.rifleLicenses,true)
   if not r.owned or not r.darts or r.hero~=a.hero or r.darts+r.dartPack>999 then return false,"unavailable" end
   local nextState=M.copy(s)
   nextState.dartCredits=nextState.dartCredits or {}
   nextState.dartCredits[r.hero]=A.dartCredits(r.hero)+r.dartPack
   local ok,why=pay(nextState,r.dartPrice,op)
   if not ok then return false,why end
   return true,"done"
  end
  if op=="buy_rifle" then
   if A.storyBusy then return false,"story_busy" end
   if s.journal then return false,"payment_locked" end
   local r=A.rifleState(s.rifleLicenses)
   if not r.hero or a.hero~=r.hero then return false,"refresh" end
   if r.owned then return true,"rifle_owned" end
   if r.pending then return true,"rifle_pending" end
   if not r.available or A.ready<C.minimumReady then return false,"rifle_offline" end
   if not r.paid then
    local nextState=M.copy(s)
    nextState.rifleLicenses=nextState.rifleLicenses or {}
    nextState.rifleLicenses[r.hero]=true
    local ok,reason=pay(nextState,r.price,op)
    if not ok then return false,reason end
    A.trace("rifle","paid hero="..r.hero.." price="..r.price)
   end
   return A.issueRifle(s.rifleLicenses,r.hero)
  end
  if op=="pet_trick" then
   local p=M.pet(s,a.id)
   if not p then return false,"no_pet" end
   return A.trick(p,a.trick)
  end
  if op=="calibrate_bed" then return A.calibrateBed() end
  if op=="collar" or op=="toggle_collar" then return false,"unavailable" end
  if op=="upgrade" or (op=="buy" and a.item~="care" and a.item~="ordinary" and a.item~="premium" and a.item~="elite") or (op=="transfer" and a.direction=="in" and a.item~="care") then return false,"invalid" end
  if op=="handover_probe" then
    local pet=M.pet(s,a.id)
    handoverProbe=nil
    if not pet then return false,"invalid" end
    local result,message=A.probeHandover(pet)
    if not result then return false,message end
    handoverProbe=result
    return true,"handover_checked"
   end
  if op=="summon" or op=="dismiss" or op=="follow" or op=="stay" then
   local p=M.pet(s,a.id); if not p then return false,"no_pet" end
   if op=="summon" then return A.summon(p)
   elseif op=="dismiss" then syncHealth();return A.dismiss(p)
   else return A.command(p,op) end
  end
  if s.journal then return false,"payment_locked" end
  if op=="attention" or op=="walk" or op=="walk_cancel" then return socialAction(op,a.id) end
  local n=M.copy(s); local cost,msg=M.apply(n,op,a,A.heroKey())
  if cost==nil then return false,msg end
  if (op=="vet" or op=="care") and A.active[a.id] then
   local old=M.pet(s,a.id)
   local edited=M.pet(n,a.id)
   local live=A.petHealth(old)
   if live~=old.condition then return false,"unavailable" end
   if edited.condition>live then
    if cost>0 and (A.balance() or 0)<cost then return false,"insufficient" end
    local actual=A.setPetHealth(old,edited.condition)
    if not actual or actual<=live then return false,"unavailable" end
    edited.condition=actual
    local ok,reason=pay(n,cost,op)
    if not ok and A.petHealth(old)==actual then A.setPetHealth(old,live) end
    return ok,reason
   end
  end
  return pay(n,cost,op)
 end
 tameNotice=function(code)
  local messages={
   animal_protected={"Животным управляет сценарий. Нельзя прерывать бой.","Protected animal in combat."},
   save_failed={"Не удалось сохранить. Проверь vise.log.","Save failed. Check vise.log."},
   calming={"Животное успокаивается…","Animal calming down…"},
   calm_failed={"Животное не успокоилось. Попробуй ещё раз.","Animal did not settle. Try again."},
   combat_unknown={"Игра не вернула состояние животного.","Animal state unavailable."},
   predator_locked={"Включи хищников в настройках Wildlife.","Enable predators in Wildlife settings."},
   tamed={"Питомец теперь с тобой","Companion joined"},
   tamed_managed={"Питомец сохранён. Сценарий игры может прервать следование.","Pet saved. Game scripts may interrupt following."},
   no_supply={"Нет лакомств. Купи их в Wildlife → Магазин.","No treats available. Buy them in Wildlife → Shop."},
   need_premium={"Для этого животного нужно премиальное или VIP-лакомство из магазина Wildlife.","This animal needs a Premium or VIP treat from the Wildlife shop."},
   need_vip={"Это животное приручается только VIP-лакомством из магазина Wildlife.","This animal needs a VIP treat from the Wildlife shop."},
   tame_failed={"Приручить не удалось. Попробуйте ещё раз.","Taming failed. Try again."},
   tame_tip_both={"Попробуйте лакомство получше или развивайте мастерство на других животных.","Try a better treat or build your taming skill with other animals."},
   tame_tip_food={"Попробуйте лакомство более высокого класса.","Try a higher-tier treat."},
   tame_tip_skill={"Повысьте мастерство приручения на других животных.","Build your taming skill with other animals."},
   tame_tip_max={"Шанс уже максимальный. Попробуйте ещё раз.","Your chance is already at its maximum. Try again."},
   ambiguous={"Рядом несколько животных. Выбери одно в iFruit.","Several animals nearby. Select one in iFruit."},
   no_animal={"Подойди к животному ближе.","Move closer to an animal."},
   closer={"Подойди на 3 метра.","Move within 3 m."},
   animal_unknown={"Модель животного пока не поддерживается.","This animal model is unsupported."},
   animal_dead={"Животное погибло.","This animal is dead."},
   already_owned={"Это уже твой питомец.","This is already your companion."},
   wait={"Подожди, прежде чем повторить попытку.","Wait before trying again."},
   active_limit={"Все места для активных питомцев заняты.","Active companion limit reached."},
   pet_limit={"Все места для питомцев заняты.","Companion limit reached."}
  }
  local text=messages[code] or {"Приручение сейчас недоступно.","Taming is unavailable right now."}
  V.log("Wildlife taming result: "..tostring(code).." model="..tostring(A.lastTarget or "-").." revision="..s.revision)
  if code~="calming" then A.lastTarget=nil end
  if V.gameui and V.gameui.notice then pcall(V.gameui.notice,"toast","Wildlife",text[s.lang=="en" and 2 or 1],nil,string.sub(code or "",1,9)=="tame_tip_" and 6 or 3) end
 end
 -- VISE 1.2.1: max_data_nodes=512 per event, including the phone-kit envelope.
 -- Return immutable pages from one state() call, never rerun the original action.
 local pageCache,pageSeq=nil,0
 local function weight(v)
  if type(v)~="table" then return 1 end
  local n=1
  for _,item in pairs(v) do n+=weight(item) end
  return n
 end
 local function reply(id,ok,v)
  local sent,why=pcall(V.events.emit,"phone_kit.reply",{id=id,ok=ok,v=v})
  if not sent then
   A.trace("phone","emit failed "..tostring(why))
   pcall(V.events.emit,"phone_kit.reply",{id=id,ok=false,v="Wildlife 1.0.2e: reply failed. See vise.log"})
  end
 end
 local function sendHome(id)
  -- A single small response, independent of how many profiles the save has.
  local active,speciesCount=0,0
  for _ in pairs(C.species) do speciesCount+=1 end
  for _,p in ipairs(s.pets) do
   local mode=A.status[p.id]
   if mode=="active" or mode=="stay" or mode=="pending" or mode=="verifying" then active+=1 end
  end
  local cash,wallet,bank=A.balance()
  local home={brief=true,lang=s.lang,revision=s.revision,journal=s.journal~=nil,
   petCount=#s.pets,activeCount=active,speciesCount=speciesCount,debugRoll=debugRoll,
   supplies=s.supplies,rank=M.progress(s,A.heroKey()).rank,cash=cash,wallet=wallet,bank=bank}
  A.trace("phone","home profiles="..#s.pets.." values="..weight(home))
  reply(id,true,home)
 end

 -- Read only transient fields while a detail view is open. No model,
 -- weapon, inventory, balance or catalog queries on an idle refresh.
 local function viewKey(view,id)
  local key={tostring(s.revision),tostring(A.ready>=C.minimumReady)}
  if view=="tricks" or view=="pet" or view=="pets" or view=="care" or view=="equipment" or view=="transfer" then
   for _,p in ipairs(s.pets) do
    if view=="pets" or id==p.id then
     local a=A.active[p.id]
     local ride=a and a.ride
     local mode=ride and (ride.exiting and "exit" or ride.confirmed and ride.method or "boarding") or "-"
     key[#key+1]=(A.status[p.id] or "home").."/"..mode.."/"..A.bagState(p.id)
     if view=="tricks" or view=="pet" then key[#key+1]=a and a.trick or "-" end
     if view=="pet" then
      key[#key+1]=tostring(walk and walk.id==p.id and math.floor(walk.meters) or 0)
      key[#key+1]=tostring(math.max(0,math.ceil((affectionAt[p.id] or 0)-A.elapsed)))
      key[#key+1]=tostring(math.max(0,math.ceil((walkAt[p.id] or 0)-A.elapsed)))
     end
    end
   end
  elseif view=="treatChoice" then
   key[#key+1]=tostring(A.calming~=nil).."/"..math.max(0,math.ceil(retryAt-A.elapsed))
  end
  return table.concat(key,"|")
 end
 local firstReply=true
 local function sendState(id,view,petId)
  local v=state(view)
  v.viewKey=viewKey(view,petId)
  local pets=v.pets
  v.pets={}
  v.backend="1.0.2e"
  v.petCount=#pets
  local size=weight(v)
  local pages={v}
  for _,pet in ipairs(pets) do
   local cost=weight(pet)
   if size+cost>450 then
    table.insert(pages,{pets={}})
    size=2
   end
   table.insert(pages[#pages].pets,pet)
   size+=cost
  end
  pageCache=nil
  if #pages>1 then
   pageSeq+=1
   pageCache={untilTime=A.elapsed+10,parts={}}
   for i=2,#pages do
    local token="page/"..pageSeq.."/"..i
    pages[i-1].more=token
    pageCache.parts[token]=pages[i]
   end
  end
  if firstReply then
   firstReply=false
   A.trace("phone","profiles="..#pets.." pages="..#pages.." firstValues="..weight(v))
  end
  reply(id,true,v)
 end
 V.events.on("phone_kit.call",function(c)
  if type(c)~="table" or c.app~="wildlife" or type(c.id)~="number" or c.fn~="wildlife.action" then return end
  if #queue>=8 then reply(c.id,false,"busy"); return end
  local args=c.args; if type(args)~="table" or type(args[1])~="string" or type(args[2])~="table" then reply(c.id,false,"invalid"); return end
  queue[#queue+1]={id=c.id,op=args[1],args=args[2],at=A.elapsed}
 end)
  local wear=0
  local healthAt=0
  local retryMap,retryDraw=0,0
  local function profileFor(id) return M.pet(s,id) end
  V.on_tick(function(dt)
   A.checkStory()
   A.updateRifle()
   local guardOK,guardErr=pcall(A.guardOwner,profileFor)
   if not guardOK and not A.guardError then A.guardError=true;V.log("Wildlife guard: "..tostring(guardErr)) end
   if not A.storyBusy and A.elapsed>=healthAt and V.native.available() then
    healthAt=A.elapsed+.5
    local stats=M.progress(s,A.heroKey())
    A.limit=stats.limit
    A.packBonus=stats.pack-1
    syncHealth()
   end
   A.tick(dt,function(id) return M.pet(s,id) end)
   if A.storyBusy then walk=nil;return end
   if A.lootNote then note=A.lootNote;A.lootNote=nil end
   if A.trickNote then note=A.trickNote;A.trickNote=nil end
   if A.transportNote then note=A.transportNote;A.transportNote=nil end
   updateWalk()
   if A.recallNote then
    note=A.recallNote;A.recallNote=nil
    local yes=note=="called"
    local text=s.lang=="en" and (yes and "Companion recalled" or "Recall failed. Keep your distance.") or (yes and "Питомец снова рядом" or "Вызов не подтверждён. Держи дистанцию.")
    if V.gameui and V.gameui.notice then pcall(V.gameui.notice,"toast","Wildlife",text,nil,3) end
   end
   if A.calming and not V.native.available() then
    A.cancelCalming();note="calm_failed";tameNotice(note)
   end
   if A.calming then
    local pending=A.calming
    local ok,settled=pcall(A.checkCalming)
    if not ok then
     V.log("Wildlife calming error: "..tostring(settled))
     A.cancelCalming()
     settled=false
    end
    if settled~=nil then
     note="calm_failed"
     if settled then
      local n=M.copy(s)
      local pet=pending.profile and M.pet(n,pending.profile) or M.add(n,pending.pet.species,pending.model)
      M.earn(n,pending.skillKey,"taming",25)
      if pet.id==pending.pet.id and commit(n) then
       note="tamed"
      else
       A.undoAdopt(pending.pet.id)
       note="save_failed"
      end
     end
     tameNotice(note)
    end
   end
   local wheelOK,op,pet,enemy=pcall(A.wheelTick,s.pets,s.lang,A.calming~=nil or #queue>0)
   if not wheelOK then
    A.wheel.open=false
    if not A.wheelError then A.wheelError=true; V.log("Wildlife wheel: "..tostring(op)) end
   elseif op and pet and M.pet(s,pet.id)==pet then
    local ran,done,msg
    if op=="carry_pet" or op=="put_down" then
     if A.storyBusy then ran,done,msg=true,false,"story_busy"
     else ran,done,msg=pcall(A.carry,pet,op=="put_down") end
    elseif op=="fetch_bag" then ran,done,msg=pcall(A.fetchBag,pet)
    elseif op=="drop_bag" then
     ran,done,msg=pcall(A.returnBag,pet)
     if ran and done and V.gameui and V.gameui.notice then pcall(V.gameui.notice,"toast","Wildlife",s.lang=="en" and "Pick up the bag by your pet." or "Подбери сумку рядом с питомцем.",nil,3) end
    elseif op=="attack" then ran,done,msg=pcall(A.attack,pet,enemy)
    elseif op=="pet_trick" then ran,done,msg=pcall(action,op,{id=pet.id,trick=enemy})
    else ran,done,msg=pcall(action,op,{id=pet.id}) end
    note=ran and (msg or (done and "done" or "unavailable")) or "error"
    if ran and done then pcall(A.whistle,op) end
    A.trace("wheel","op="..op.." id="..pet.id.." result="..note)
    local messages={no_ground={"Надень сумку и сбрось рядом. Нужна свободная сумка.","Wear and drop a free bag nearby."},busy_fetch={"Передача уже идёт.","Transfer busy."},no_carrier={"Нужен спокойный питомец рядом.","Bring your pet closer, out of combat."},bag_error={"Проверь сумку рядом с питомцем.","Check the bag by your pet."},water_only={"Нужен исходный водный питомец рядом.","Original aquatic pet required."},recall_retry={"Проверяем питомца. Повтори через 2 с.","Checking pet. Retry in 2 s."}}
    messages.trick_near={"Подойди к свободному питомцу пешком.","Approach your free companion on foot."}
    messages.trick_unavailable={"Клип недоступен для питомца.","This clip is unavailable for the companion."}
    messages.trick_busy={"Сначала останови текущее действие.","Stop the current action first."}
    messages.put_down_first={"Сначала опусти питомца через G + 9.","Use G + 9 to put the pet down first."}
    messages.carry_near={"Подойди пешком на 2,5 м. Нести можно одного.","Approach within 2.5 m on foot. Carry one pet at a time."}
    messages.carry_unavailable={"Закрой телефон и подойди к свободному питомцу.","Close the phone and approach a free pet."}
    messages.pet_in_car={"Останови машину и выйди вместе с питомцем.","Stop the car and exit together."}
    messages.attack_home={"Питомец дома. Сначала G + 1.","Pet at home. Use G + 1 first."}
    messages.aim_lost={"Удерживай ПКМ на цели и нажми G + 4.","Hold aim on the target and press G + 4."}
    messages.aim_invalid={"Нужен доступный NPC в пределах 25 м.","Aim at a valid NPC within 25 m."}
    messages.attack_scripted={"Сценарному питомцу команда недоступна.","Story-controlled pet cannot attack."}
    if note=="protected_release" and V.gameui and V.gameui.notice then
     pcall(V.gameui.notice,"toast","Wildlife",s.lang=="en" and "Scripted animal released in place." or "Сценарное животное осталось в мире.",nil,3)
    end
    local msg=messages[note] or {"Команда недоступна","Command unavailable"}
    if ran and done and (note=="home_guarded" or note=="recall_check") and V.gameui and V.gameui.notice then
     local checking=note=="recall_check"
     local text=s.lang=="en" and (checking and "Checking companion. Keep your distance." or "Waiting here while loaded.") or (checking and "Проверяю питомца. Держи дистанцию." or "Питомец ждёт на месте, пока он в мире.")
     pcall(V.gameui.notice,"toast","Wildlife",text,nil,3)
    end
    if not (ran and done) and V.gameui and V.gameui.notice then pcall(V.gameui.notice,"toast","Wildlife",msg[s.lang=="en" and 2 or 1],nil,2) end
   end
   local blocked
   if A.calming then blocked="calming"
   elseif s.journal or A.wheel.open or op or #queue>0 then blocked="unavailable"
   elseif A.elapsed<retryAt then blocked="wait"
   elseif A.count()>=(A.limit or C.maxActive) then blocked="active_limit"
   elseif #s.pets>=C.maxPets then blocked="pet_limit" end
   local ok,pressed,rejection=pcall(A.interact,not blocked,s.lang,blocked)
   if not ok then
    A.hideInteraction()
    if not A.promptError then A.promptError=true; V.log("Wildlife interaction: "..tostring(pressed)) end
   elseif pressed then
    local success,_,message=pcall(tameInWorld)
    A.candidate=nil
    note=success and message or "error"
    tameNotice(note)
   elseif rejection then
    note=rejection
    tameNotice(note)
   end

  if not s.journal then
   if not V.native.available() then return end
   wear=wear+math.max(0,math.min(1,dt or 0))
   if wear>=180 then
    local key=A.heroKey()
    if not key then return end
    wear=0; local n=M.copy(s); local changed=false
    local loss=M.progress(n,key).loss
    local companions=0
    for _,p in ipairs(n.pets) do
     if A.status[p.id]=="active" or A.status[p.id]=="stay" then
      companions+=1
      A.recoverPet(p)
      M.bondGain(n,p,key,1)
      changed=true
     elseif p.bond>0 and not A.active[p.id] and not A.pending[p.id] and (not A.status[p.id] or A.status[p.id]=="home") then
      M.homeDecay(p,loss)
      changed=true
     end
    end
    if companions>0 then M.earn(n,key,"pack",5*math.min(companions,3)) end
    if changed then commit(n) end
   end
  end
 end)
 -- Radar and world labels have independent recovery paths.
 V.on_tick(function(dt)
  if not V.native.available() then return end
  if A.storyBusy then return end
  if A.elapsed>=retryMap then
   local ok,err=pcall(A.updateMap,profileFor,s.dotColor,s.showMapDots)
   if not ok then retryMap=A.elapsed+2;A.trace("map","retry "..tostring(err)) end
  end
  if A.elapsed>=retryDraw then
   local ok,err=pcall(A.presentation,dt,profileFor,s.showNames,s.nameColor,s.dotColor,s.showWorldDots)
   if not ok then retryDraw=A.elapsed+2;A.trace("labels","retry "..tostring(err)) end
  end
 end)
 -- Keep the phone available even if a game tick or drawing handler fails.
 local function serve(c)
  if c.op=="page" then
   local part=pageCache and A.elapsed<=pageCache.untilTime and pageCache.parts[c.args.nonce]
   if part then reply(c.id,true,part) else reply(c.id,false,"Wildlife: refresh") end
   return
  end
  if A.elapsed-c.at>4 then reply(c.id,false,"expired"); return end
  local view=c.args.view
  if c.op=="home" then sendHome(c.id);return end
  if c.op=="pulse" then
   local v={key=viewKey(view,c.args.petId),revision=s.revision,ready=A.ready>=C.minimumReady}
   if (view=="shop" or view=="supplies") and c.args.delivery==true then
    v.rifle=A.rifleState(s.rifleLicenses,true)
   end
   reply(c.id,true,v)
   return
  end
  local nonce=c.args.nonce
  if c.op~="state" then
   if type(nonce)~="string" or #nonce>80 or #nonce<1 then reply(c.id,false,"invalid"); return end
   if seen[nonce] then sendState(c.id,view,c.args.petId); return end
   if c.args.revision~=s.revision and c.op~="dismiss" and c.op~="scan" then note="refresh"; sendState(c.id,view,c.args.petId); return end
  end
  local ok,done,msg=pcall(action,c.op,c.args)
  if ok and done and (c.op=="summon" or c.op=="dismiss" or c.op=="follow" or c.op=="stay") then
   pcall(A.whistle,c.op)
  end
  if not ok then V.log("Wildlife action failed: "..tostring(done)); note="error"
  elseif c.op~="state" then note=msg or (done and "done" or "unavailable") end
  if c.op~="state" then
   if c.op~="tame" then A.trace("action",c.op:sub(1,32).." id="..tostring(c.args.id or "-").." result="..note) end
   seen[nonce]=true; local count=0; for _ in pairs(seen) do count=count+1 end; if count>256 then seen={[nonce]=true} end
  end
  sendState(c.id,view,c.args.petId)
 end
 V.on_tick(function()
  local c=table.remove(queue,1);if not c then return end
  local clock=os and os.clock
  local started=clock and clock()
  local ok,err=pcall(serve,c)
  if started then
   local ms=(clock()-started)*1000
   if ms>=50 then
    A.trace("phone",string.format("slow op=%s view=%s ms=%.1f",tostring(c.op):sub(1,24),tostring(c.args.view or "-"):sub(1,24),ms))
   end
  end
  if not ok then
   A.trace("phone","request failed "..tostring(err))
   reply(c.id,false,"Wildlife 1.0.2e: request failed. See vise.log")
  end
 end)
  V.log("Wildlife collar: stock API unverified, retained purchases only")
  V.log("Wildlife Companion 1.0.2e phone-kit backend ready; open iFruit Wildlife tile")
end

end)()
local M=makeCore(C,vise.mm3_64)
local A=makeGame(C,M,vise)
start(C,M,A,vise)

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
startBagDiagnostics(vise)

