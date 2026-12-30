(()=>{"use strict";
const root=document.querySelector("#screen");
let data=null, busy=false, err="", stack=[{page:"home"}], serial=0, lang="ru";
const session=Date.now().toString(36)+Math.random().toString(36).slice(2,8);
const t=(ru,en)=>lang==="ru"?ru:en;
const labels={
 chicken:["Курица","Chicken","🐔"],

 turtle:["Черепаха","Turtle","🐾"],
 tortoise:["Сухопутная черепаха","Tortoise","🐾"],
 snake:["Змея","Snake","🐾"],
 monitor:["Варан","Monitor","🐾"],
 iguana:["Игуана","Iguana","🐾"],
 crocodile:["Крокодил","Crocodile","🐾"],
 caiman:["Кайман","Caiman","🐾"],
 whale:["Кит","Whale","🐾"],
 tiger:["Тигр","Tiger","🐾"],
 squirrel:["Белка","Squirrel","🐾"],
 skunk:["Скунс","Skunk","🐾"],
 sheep:["Овца","Sheep","🐾"],
 rat:["Крыса","Rat","🐾"],
 pig:["Свинья","Pig","🐾"],
 otter:["Выдра","Otter","🐾"],
 opossum:["Опоссум","Opossum","🐾"],
 nutria:["Нутрия","Nutria","🐾"],
 muskrat:["Ондатра","Muskrat","🐾"],
 mouse:["Мышь","Mouse","🐾"],
 monkey:["Обезьяна","Monkey","🐾"],
 manatee:["Ламантин","Manatee","🐾"],
 macaque:["Макака","Macaque","🐾"],
 horse:["Лошадь","Horse","🐾"],
 goat:["Коза","Goat","🐾"],
 dolphin:["Дельфин","Dolphin","🐾"],
 chimpanzee:["Шимпанзе","Chimpanzee","🐾"],
 cattle:["Корова","Cattle","🐾"],
 bobcat:["Рысь","Bobcat","🐾"],
 bear:["Медведь","Bear","🐾"],
 bat:["Летучая мышь","Bat","🐾"],
 armadillo:["Броненосец","Armadillo","🐾"],
 fly:["Муха","Fly","🐾"],
 tarantula:["Птицеед","Tarantula","🐾"],
 lobster:["Лангуст","Lobster","🐾"],
 crawfish:["Рак","Crawfish","🐾"],
 crab:["Краб","Crab","🐾"],
 toad:["Жаба","Toad","🐾"],
 frog:["Лягушка","Frog","🐾"],
 cat:["Кошка","Cat","🐈"],dog:["Собака","Dog","🐕"],rabbit:["Кролик","Rabbit","🐇"],raccoon:["Енот","Raccoon","🦝"],fox:["Лиса","Fox","🦊"],deer:["Олень","Deer","🦌"],boar:["Кабан","Boar","🐗"],coyote:["Койот","Coyote","🐺"],cougar:["Пума","Cougar","🐆"],alligator:["Аллигатор","Alligator","🐊"],
 ordinary:["Обычные","Basic"],premium:["Премиальное лакомство","Premium treat"],elite:["VIP-лакомство","VIP treat"],care:["Набор ухода","Care kit"],
 damage:["Урон","Damage"],speed:["Скорость","Speed"],vitality:["Максимальное HP","Max HP"],
 calm:["Спокойный","Calm"],curious:["Любопытный","Curious"],loyal:["Преданный","Loyal"],shy:["Осторожный","Shy"],
 home:["Дома","Home"],pending:["В пути","On the way"],active:["Рядом","Active"],stay:["Ожидает","Waiting"],verifying:["Проверка…","Checking…"],returning:["Отмена / возврат","Returning"],cleanup:["Безопасное удаление","Cleanup"],failed:["Не удалось","Failed"]
};
const msgs={calming:["Животное успокаивается…","Animal calming down…"],calm_failed:["Животное не успокоилось. Повтори попытку.","Animal did not settle. Try again."],combat_unknown:["Игра не вернула состояние животного.","Animal state unavailable."],animal_dead:["Животное погибло.","This animal is dead."],tamed_managed:["Питомец сохранён. Сценарий игры может прервать следование.","Pet saved. Game scripts may interrupt following."],sent_home:["Питомец дома","Companion home"],called:["Питомец идёт к тебе","Companion is coming"],unload_first:["Сначала сними сумку","Unload first"],water_only:["Водный питомец вне зоны загрузки","Aquatic companion unloaded"],too_far:["Питомец дальше 100 м","Companion over 100 m away"],spawn_unavailable:["Вызов сейчас недоступен","Recall unavailable"],
 feed_wait:["Закрой iFruit и покорми выбранное животное за 25 секунд.","Close iFruit and feed the selected animal within 25 seconds."],
 feed_cancel:["Расход одной порции на выбранное животное не подтверждён.","One snack spent on the selected animal could not be confirmed."],closer:["Подойди на 3 м.","Move within 3 m."],
 released:["Животное отпущено.","Animal released."],marked:["Положи эту сумку на землю рядом с питомцем за 60 секунд.","Put this bag down near your pet within 60 seconds."],
 carried:["Сумка закреплена. Перед уходом сними её.","Bag attached. Unload before leaving."],dropped:["Сумка снята. Подбери её в игре.","Bag detached. Pick it up in game."],
 bag_missing:["Надень игровую сумку на спину.","Wear a duffle bag on your back."],bag_rig:["Крепление на спине не найдено.","Spine attachment unavailable."],
 bag_error:["Не удалось подтвердить объект или инвентарь сумки.","Could not verify the bag or inventory."],bag_busy:["Сумка занята, защищена или слишком далеко.","Bag in use, protected or too far away."],
 no_treat:["Это лакомство закончилось.","That treat is out of stock."],
 need_premium:["Требуется премиальное или VIP-лакомство.","A Premium or VIP treat is required."],
 need_vip:["Требуется VIP-лакомство.","A VIP treat is required."],
 bag_near:["Подойди с сумкой к питомцу на 3 м.","Bring the bag within 3 m of your companion."],done:["Готово","Done"],animal_found:["Выбери способ приручения.","Choose a taming method."],tamed:["Новый питомец!","New companion!"],tame_failed:["Животное пока не доверяет тебе.","The animal is still wary."],tame_api_failed:["Игра не приняла команду приручения.","Game refused taming."],no_animal:["Подойди к обычному видимому животному и повтори поиск.","Approach a visible ambient animal and scan again."],game_not_ready:["Мир ещё не готов или API отсутствует.","World not ready or native API missing."],scan_unavailable:["API поиска недоступен.","Scan API unavailable."],predator_locked:["Хищник заблокирован до проверки дружелюбного AI.","Predator locked pending AI validation."],already_owned:["Этот питомец уже с тобой.","Already your pet."],active_limit:["Лимит одновременно активных питомцев.","Active companion limit."],pet_limit:["Лимит питомцев.","Pet limit."],already_active:["Питомец уже активен или призывается.","Already active or pending."],model_unavailable:["Игра не подтвердила модель.","Model not validated by game."],not_active:["Сначала приручи животное рядом.","Tame a nearby animal first."],cleanup:["Удаление не подтверждено; повторная проверка.","Removal unconfirmed; retrying."],money_unavailable:["Кошелёк игры недоступен.","Game wallet unavailable."],insufficient:["Недостаточно игровых денег.","Not enough game cash."],payment_locked:["Операция оплаты не подтверждена. Новые покупки заблокированы; см. README.","Payment uncertain. Purchases locked; see README."],save_failed:["Не удалось сохранить.","Save failed."],wait:["Подожди немного.","Wait a moment."],no_supply:["Нет расходника.","Supply unavailable."],capacity:["Нет места или предмета.","No space or item."],max_level:["Максимальный уровень.","Maximum level."],unavailable:["Действие недоступно.","Action unavailable."],invalid:["Недопустимое действие.","Invalid action."],refresh:["Данные обновились. Повтори действие.","State changed. Try again."],error:["Ошибка; см. vise.log.","Error; see vise.log."]};
Object.assign(msgs,{
 raptor_missing:["VISE не видит модель раптора. Проверь локальный импорт.","VISE cannot see the raptor model. Check the local import."],
 raptor_ground:["Для вызова встань на ровную открытую площадку.","Stand on open, level ground to summon."],
 physical_prompt:["Игра не показывает содержимое. Сумка пока у тебя.","Contents unavailable. You still have the bag."],
 physical_carried:["Сумка закреплена. Содержимое не проверено.","Bag attached. Contents unverified."],
 physical_drop:["Подбери сумку и проверь вещи.","Pick up the bag and check its contents."],
 loot_wait:["Закрой телефон и положи сумку на землю рядом с питомцем. Подожди подтверждения.","Close the phone and drop the bag beside the pet. Wait for confirmation."],
 loot_cancelled:["Передача отменена. Проверь, где сумка.","Transfer cancelled. Check your bag."],
 loot_unsafe:["Дождись окончания боя.","Wait until combat ends."],
 home_guarded:["Питомец ждёт на месте, пока он в мире.","Waiting here while loaded."],
 recall_check:["Проверяем поведение. Держи дистанцию.","Checking behavior. Keep your distance."],
 recall_failed:["Вызов не подтверждён. Держи дистанцию.","Recall failed. Keep your distance."],
 attention_calm:["♥ Тихая минутка вместе. Привязанность выросла.","♥ A quiet moment together. Bond increased."],
 attention_curious:["♥ Знакомство продолжается! Привязанность выросла.","♥ Getting to know each other. Bond increased."],
 attention_loyal:["♥ Снова вместе! Привязанность выросла.","♥ Together again! Bond increased."],
 attention_shy:["♥ Терпение помогает. Привязанность выросла.","♥ Patience pays off. Bond increased."],
 social_unsafe:["Питомец должен быть рядом, на виду и вне боя.","Your pet must be nearby, visible and out of combat."],
 attention_far:["Подойди к питомцу на 2 м.","Move within 2 m."],
 walk_follow:["Сначала выбери «За мной» в колесе G.","Choose Follow on the G wheel first."],
 walk_far:["Для прогулки подойди на 8 м.","Move within 8 m to start."],
 walk_started:["Закрой телефон и пройди вместе 30 м за 2 минуты.","Close the phone and walk 30 m together in 2 minutes."],
 walk_stopped:["Прогулка прервана. Можно попробовать снова.","Walk stopped. You can try again."],
 walk_done:["Прогулка завершена. Привязанность выросла.","Walk complete. Bond increased."],
 reported:["Состояние записано в vise.log. Ищи Wildlife 0.8 и report.","Status logged. Look for Wildlife 0.8 and report in vise.log."],
 recall_retry:["Проверяем питомца. Повтори через 2 с.","Checking pet. Retry in 2 s."],
 bag_unverified:["Не удалось сверить содержимое. Сумка не закреплена.","Cannot verify contents. Bag was not attached."],
 returning:["Ждём завершения вызова перед отменой.","Waiting for spawn before cancellation."],
 animal_protected:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u043f\u0440\u0438\u043d\u0430\u0434\u043b\u0435\u0436\u0438\u0442 \u0438\u0433\u0440\u043e\u0432\u043e\u043c\u0443 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u044e. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0434\u0440\u0443\u0433\u043e\u0435.","Animal found, but protected by a game script. Try another."],
 animal_not_visible:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u0434\u0432\u0438\u0436\u043e\u043a \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u043b \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u044c.","Animal found, but the engine did not confirm visibility."],
 animal_outside:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0434\u0430\u043b\u0435\u043a\u043e. \u041f\u043e\u0434\u043e\u0439\u0434\u0438 \u0431\u043b\u0438\u0436\u0435.","Animal outside range. Move closer."],
 animal_unknown:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u0435\u0433\u043e \u043c\u043e\u0434\u0435\u043b\u044c \u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0441\u044f.","Animal found; its model is not supported yet."]
});
function scanStatus(){
 const d=data.scanInfo;
 if(!d)return "";
 return '<div class="status"><strong>'+t("\u0420\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442 \u043f\u043e\u0438\u0441\u043a\u0430","Scan result")+'</strong><p>'+esc(t("\u0420\u0430\u0434\u0438\u0443\u0441: ","Range: ")+d.radius+' m \u00b7 '+t("\u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e: ","Checked: ")+d.total+' \u00b7 '+t("\u0416\u0438\u0432\u043e\u0442\u043d\u044b\u0445: ","Animals: ")+d.known)+'</p><p>'+esc(d.source+' \u00b7 '+t("\u0421\u043f\u0438\u0441\u043e\u043a: ","List: ")+d.itemset+' \u00b7 '+t("\u0422\u043e\u0447\u043a\u0438: ","Probes: ")+d.probes)+'</p>'+((d.model||d.unknownHash)?'<small>'+esc(d.model||d.unknownHash)+'</small>':'')+'</div>';
}
const label=k=>typeof k==="string"&&k.startsWith("spec:")?t("Спец. ","Special ")+label(k.slice(5)):labels[k]?labels[k][lang==="ru"?0:1]:String(k??"");
const symbol=k=>labels[k]?.[2]||"✦";
const money=x=>typeof x==="number"?"$"+x.toLocaleString("en-US"):"—";
const esc=x=>String(x??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const counts=k=>data.supplies[k]||0;
const sum=()=>Object.values(data.supplies).reduce((a,b)=>a+b,0);
const current=()=>stack[stack.length-1];
const getPet=()=>data.pets.find(x=>x.id===current().id);
const actions=[];
function button(title,fn,{sub="",icon="",right="›",disabled=false,cls="row"}={}){
 const id=actions.push(fn)-1;
 return '<button class="'+cls+'" data-action="'+id+'" '+(disabled?"disabled":"")+'><span class="left">'+(icon?'<span class="symbol">'+esc(icon)+'</span>':"")+'<span><strong>'+esc(title)+'</strong>'+(sub?'<small>'+esc(sub)+'</small>':"")+'</span></span>'+(right?'<span class="price">'+esc(right)+'</span>':"")+'</button>';
}
function push(page,id){stack.push({page,id,offset:0});render(true)}
function back(){if(stack.length>1){stack.pop();render(true);return true}return false}
function close(){closed=true;reset();if(window.phone?.close)phone.close()}
function heading(title,body){return '<h1>'+esc(title)+'</h1>'+(body?'<p>'+esc(body)+'</p>':"")}
function status(){
 if(err)return '<div class="status bad">'+esc(err)+'</div>';
 if(data?.journal)return '<div class="status bad">'+esc(msgs.payment_locked[lang==="ru"?0:1])+'</div>';
 if(data?.note&&msgs[data.note])return '<div class="status">'+esc(msgs[data.note][lang==="ru"?0:1])+'</div>';
 return "";
}
function meter(name,num,max){return '<div class="kpi"><small>'+esc(name)+'</small><strong>'+num+'<small> / '+max+'</small></strong><div class="meter"><span style="width:'+Math.min(100,num/max*100)+'%"></span></div></div>'}
function heroSkills(){
 const h=data.skillsHero;
 if(!h?.available)return heading(t("Навыки персонажа","Character skills"),t("Ожидание персонажа…","Waiting for character…"));
 function skill(name,level,xp){
  return '<h2>'+name+' · '+level+'/5</h2>'+(level===5?'<p>MAX</p>':meter(t("Опыт","XP"),xp%100,100));
 }
 const page=current();
 const index=page.offset||0;
 const turn=step=>{page.offset=index+step;render(true)};
 const panels=[
  skill(t("Мастерство приручения","Taming mastery"),h.taming,h.tameXP)+
  '<p>'+t("Шанс приручения +","Taming chance +")+h.bonus+t(" п. п. (до 95%). Успех +25 опыта, неудача +5."," pp (95% cap). Success +25 XP, failure +5.")+'</p>',
  skill(t("Вожак стаи","Pack leader"),h.pack,h.packXP)+
  '<p>'+t("Спутников до ","Companion limit ")+h.limit+t(". Каждые 3 минуты по 5 опыта за спутника, максимум 15. С уровнем питомцы быстрее возвращаются к следованию.",". Every 3 minutes earn 5 XP per companion, up to 15. Higher levels refresh following faster.")+'</p>',
  skill(t("Любимец питомцев","Pet favorite"),h.affinity,h.friendXP)+
  '<p>'+t("Привязанность растёт на ","Bond gain +")+h.gain+t("% быстрее, дома снижается на ","%, home decay −")+h.loss+'%.</p>'+
  '<p>'+t("Внимание +5 опыта. Прогулка, тренировка или набор ухода +10. На первом уровне дома теряется 1 балл за 30 минут игры.","Attention +5 XP. Walk, training or care kit +10. At level 1 pets at home lose 1 point per 30 minutes of play.")+'</p>'];
 return heading(t("Навыки персонажа","Character skills"),t("Ранг ","Rank ")+h.rank+"/13 · "+(index+1)+"/3")+
  '<div class="pair">'+button(t("Назад","Previous"),()=>turn(-1),{disabled:index===0,cls:"plain"})+
  button(t("Далее","Next"),()=>turn(1),{disabled:index===2,cls:"plain"})+'</div>'+panels[index];
}
function home(){
 const active=data.pets.filter(p=>["active","stay","pending","verifying"].includes(p.state)).length;
 return '<div class="hero"><div class="eyebrow">'+t("ТВОЯ ПРИРОДА","YOUR WILDLIFE")+'</div><h1>'+t("Мир ближе, когда вдвоём.","Every trail is better together.")+'</h1><div class="balance">'+money(data.cash)+'</div><div class="count"><span>'+t("Игровой кошелёк","Game wallet")+'</span><span>'+data.pets.length+' '+t("питомцев","pets")+' · '+active+' '+t("в мире","out")+'</span></div></div>'+
 button(t("Мои питомцы","My companions"),()=>push("pets"),{icon:"♥",sub:t("Команды и уход","Commands and care"),right:String(data.pets.length)})+
 button(t("Навыки персонажа","Character skills"),()=>push("heroSkills"),{icon:"★",right:t("Ранг ","Rank ")+(data.skillsHero?.rank||1)})+
 button(t("Приручить","Tame nearby"),()=>push("tame"),{icon:"◎",sub:t("Найди животное рядом","Scan for a nearby animal")})+
 button(t("Каталог животных","Animal catalog"),()=>push("catalog"),{icon:"🐾",right:String(Object.keys(data.species).length)})+
 button(t("Магазин","Shop"),()=>push("shop"),{icon:"▣",sub:t("Лакомства и уход","Treats and care")})+
 button(t("Рюкзак","Supplies"),()=>push("supplies"),{icon:"◆",right:String(sum())})+
 button(t("Настройки","Settings"),()=>push("settings"),{icon:"⚙"})+status()
}
function raptorLink(){
 return button(t("Раптор · эксперимент","Raptor · experiment"),()=>push("raptor"),{sub:t("Визуальная модель","Visual model")});
}
function pets(){
 const ordinary=data.pets.map(p=>button(p.name,()=>push("pet",p.id),{icon:symbol(p.species),sub:label(p.species)+" · "+label(p.state)})).join("");
 const raptor=data.raptor?.enabled?raptorLink():"";
 const empty='<div class="empty"><div class="big">♡</div><strong>'+t("Пока никого","No companions yet")+'</strong><p>'+t("Найди животное в мире.","Find an animal in the world.")+'</p></div>'+button(t("Искать животное","Find animal"),()=>push("tame"),{icon:"◎"});
 return heading(t("Моя стая","My companions"),t("Каждый питомец — отдельная история.","Each animal has its own story."))+(ordinary+raptor||empty);
}
function together(p){
 if(data.socialEnabled===false||p.attentionWait==null)return "";
 const live=["active","stay"].includes(p.state);
 const blocked=!live||data.journal||p.bond>=100||data.calming||data.feeding;
 const walking=data.walkId===p.id;
 const delay=seconds=>seconds?seconds+t(" с"," s"):"";
 return '<h2>'+t("Вместе","Together")+'</h2>'+
 button(t("Уделить внимание","Give attention"),()=>act("attention",{id:p.id}),{icon:"♥",sub:t("До 2 м · без анимации","Within 2 m · no animation"),right:delay(p.attentionWait)||"♥",disabled:blocked||!!data.walkId||p.attentionWait>0})+
 (walking?button(t("Завершить досрочно","Stop walk"),()=>act("walk_cancel",{id:p.id}),{right:p.walkMeters+" / 30 "+t("м","m"),sub:t("Оставайтесь в пределах 8 м","Keep within 8 m")}):
 button(t("Прогулка вдвоём","Walk together"),()=>act("walk",{id:p.id}),{icon:"◎",sub:t("«За мной» · 30 м за 2 мин · до 8 м","Follow · 30 m in 2 min · within 8 m"),right:delay(p.walkWait)||"♥",disabled:blocked||!!data.walkId||p.walkWait>0}))+
 (p.bond>=100?'<p>'+t("Максимальная привязанность","Maximum bond")+'</p>':"")
}
function pet(p){
 if(!p)return heading(t("Питомец не найден","Pet not found"));
 return '<div class="hero pethead"><div class="animal">'+symbol(p.species)+'</div><div><h1>'+esc(p.name)+'</h1><p>'+label(p.species)+' · '+label(p.temperament)+'</p><span class="chip">'+label(p.state)+'</span></div></div>'+
 (p.guarded?'<p>'+t("Ждёт на месте. Пока животное в мире, мод проверяет его группу и бой.","Waiting in place. Group and combat are monitored while loaded.")+'</p>':"")+
 (p.waterOnly?'<p>'+t("Водный вид. Вызов возможен только для исходного животного поблизости. Новое на суше не появится.","Aquatic species. Only the original nearby animal can be recalled. No land spawn.")+'</p>':"")+
 (p.temporary?'<p>'+t("Животным управляет сценарий игры. Доступны следование, ожидание и отправка домой.","Script-controlled animal. Follow, wait and send home are available.")+'</p>':"")+
 '<div class="pair">'+meter(t("Привязанность","Bond"),p.bond,100)+meter(t("Здоровье, %","Health, %"),p.condition,100)+'</div>'+
 status()+together(p)+
 button(t("Тренировки","Training"),()=>push("training",p.id),{icon:"↑"})+
 button(t("Экипировка","Equipment"),()=>push("equipment",p.id),{icon:"◇"})+
 button(t("Уход и ветеринар","Care & vet"),()=>push("care",p.id),{icon:"+"})+
 button(t("Переименовать","Rename"),()=>push("rename",p.id),{icon:"✎"})+
 '<p style="overflow-wrap:anywhere">'+esc(p.model)+" · "+esc(p.modelHash||"")+'</p>'+
 button(t("Записать в vise.log","Log pet status"),()=>act("report",{id:p.id}),{icon:"↗",sub:t("Модель, поведение, метка и сумка","Model, AI, marker and bag")})
}
let profile=null;
let selectedTreat=null;
function tame(){
 let c=data.candidate;
 let html=heading(t("Встреча в природе","Wild encounter"),t("Подойди к животному и начни поиск с телефона.","Approach an animal and scan from your phone."));
 html+=button(t("Найти рядом","Scan nearby"),()=>act("scan"),{icon:"◎",disabled:data.feeding||data.calming});
 if(data.nearby?.length>1) data.nearby.forEach((v,i)=>{html+=button(label(v.species),()=>act("select_animal",{index:i+1}),{icon:v.selected?"✓":symbol(v.species),right:v.distance+t(" м"," m"),disabled:v.selected||data.feeding||data.calming})});
 if(c){
  html+='<div class="hero pethead"><div class="animal">'+symbol(c.species)+'</div><div><h1>'+label(c.species)+'</h1></div></div><h2>'+t("Способ приручения","Taming method")+'</h2>';
  const matches=data.pets.filter(p=>p.model===c.model&&!p.linked&&["home","failed"].includes(p.state));
  if(!matches.some(p=>p.id===profile))profile=null;
  if(matches.length){
   html+='<p>'+t("Модель совпадает. Это может быть другое животное. Выбери профиль для повторного приручения.","Same model, possibly a different animal. Choose a profile for re-taming.")+'</p>';
   for(const p of [{id:null,name:t("Новый профиль","New profile")},...matches])html+=button(p.name,()=>{profile=p.id;render()},{icon:p.id===profile?"✓":"○",disabled:data.feeding});
  }
  const unavailable=data.feeding||data.calming||data.retry>0||data.journal;
  html+='<p>'+t("Выбери лакомство и подтверди попытку. Ctrl+T расходует только Pet Snacks.","Choose a treat and confirm the attempt. Ctrl+T only uses Pet Snacks.")+'</p>';
  for(const item of ["ordinary","premium","elite"]){
   const native=item==="ordinary";
   const chance=c.treats?.[item];
   const qty=native?data.snacks:counts(item);
   html+=button(native?"Pet Snacks":label(item),()=>{selectedTreat=item;render();},{
    icon:selectedTreat===item?"✓":"○",
    sub:chance==null?t("Это животное требует лакомство выше классом.","This animal needs a higher-tier treat."):t("1 порция за попытку · В наличии: ","1 serving per attempt · In stock: ")+(qty??"—"),
    disabled:chance==null||!qty||unavailable,
    right:chance==null?"—":data.debugRoll?"100%":Math.round(chance*100)+"%"
   });
   if(selectedTreat===item&&chance!=null){
    const name=native?"Pet Snacks":label(item);
    html+=button(t("Дать ","Give ")+name,()=>act("tame",{item:native?"native":item,profile}),{
     cls:"primary",disabled:unavailable||!qty
    });
   }
  }
 }
 if(data.feeding)html+=button(t("Отменить кормление","Cancel feeding"),()=>act("cancel_feed"));
 if(data.retry)html+='<p>'+t("Повторить через ","Retry in ")+data.retry+' s</p>';
 return html+status()+scanStatus()
}
function catalog(){
 const page=current();
 const species=Object.keys(data.species).sort((a,b)=>label(a).localeCompare(label(b),lang));
 const pageSize=6;
 const last=Math.max(0,Math.ceil(species.length/pageSize)-1);
 const index=Math.min(page.offset||0,last);
 const turn=step=>{page.offset=index+step;render(true)};
 return heading(t("Животные","Animals"),(index+1)+" / "+(last+1))+
 (data.raptor?.enabled?raptorLink():"")+
 species.slice(index*pageSize,(index+1)*pageSize).map(k=>'<div class="row"><strong>'+symbol(k)+' '+esc(label(k))+'</strong><span class="chip">'+(data.species[k].locked?'🔒':data.debugRoll?'100%':Math.round(data.species[k].chance*100)+'%')+'</span></div>').join("")+
 '<div class="pair">'+button(t("Назад по списку","Previous"),()=>turn(-1),{disabled:index===0,right:"‹",cls:"plain"})+
 button(t("Далее","Next"),()=>turn(1),{disabled:index===last,cls:"plain"})+'</div>';
}
function carrierUpgrade(p){
 const level=p.carrierLevel+1;
 if(level>p.bagLimit)return "";
 const price=data.carrierPrices[level-1];
 const title=level===2?t("Переноска двух сумок","Carry two bags"):t("Переноска одной сумки","Carry one bag");
 return button(title,()=>act("carrier",{id:p.id,level}),{
  icon:"↑",right:money(price),sub:p.name,
  disabled:data.cash==null||data.cash<price||data.journal
 });
}
function buyTreat(item){
 const multiplier=data.treatMultipliers[item];
 const price=data.items[item];
 return button(label(item),()=>act("buy",{item,count:1}),{
  sub:t("Шанс ×","Chance ×")+multiplier+t(" · В наличии: "," · In stock: ")+counts(item),
  right:money(price),disabled:data.cash==null||data.cash<price||data.journal||counts(item)>=9999
 });
}
function shop(){
 const info={waiting:t("Открой ассортимент у продавца продуктов.","Open a grocery vendor’s menu."),armed:t("Открой ассортимент ещё раз за 25 секунд.","Reopen the menu within 25 seconds."),stock:t("Pet Snacks есть в каталоге.","Pet Snacks detected in stock."),attempted:t("Проверь наличие у продавца.","Check the vendor’s stock."),unsupported:t("Фильтр магазина недоступен.","Shop filter unavailable."),error:t("Не удалось изменить каталог.","Catalog update failed.")};
 return heading(t("Лакомства и уход","Treats and care"),t("Pet Snacks покупаются в самой игре. Количество считывается из инвентаря персонажа.","Buy Pet Snacks in game. Counts come from the character inventory."))+
 '<p>'+esc(info[data.shopState]||info.waiting)+'</p>'+button("Pet Snacks",()=>act("state"),{right:"×"+(data.snacks??"—"),sub:t("Обновить количество","Refresh count")})+
 buyTreat("premium")+buyTreat("elite")+
 button(label("care"),()=>act("buy",{item:"care",count:1}),{right:money(data.items.care),disabled:data.cash==null||data.cash<data.items.care||data.journal})+data.pets.map(carrierUpgrade).join("")+status()
}
function supplies(){return heading(t("Мои припасы","My supplies"),t("Инвентарь Wildlife (отдельный от игры).","Wildlife inventory (separate from the game)."))+(Object.keys(data.supplies).length?Object.keys(data.supplies).map(k=>'<div class="row"><strong>'+esc(label(k))+'</strong><span class="chip">×'+counts(k)+'</span></div>').join(""):'<div class="empty">'+t("Рюкзак пуст","No supplies")+'</div>')+button(t("В магазин","Shop"),()=>push("shop"),{icon:"▣"})}
const trainingHelp={
 damage:["20 базового урона за укус, ещё +5 за уровень.","20 base damage per bite, plus 5 per level."],
 speed:["+10% к скорости следования и погони за уровень.","+10% follow and pursuit speed per level."],
 vitality:["+10% к запасу здоровья за уровень. Процент здоровья сохраняется.","+10% max HP per level. Keeps current health percentage."]
};
function training(p){return heading(t("Тренировки","Training"),p.name)+data.skills.map(k=>button(label(k),()=>act("train",{id:p.id,skill:k}),{sub:t("Уровень ","Level ")+p.levels[k]+"/"+data.maxLevel+" · +"+(k==="damage"?5*p.levels[k]:10*p.levels[k]+"%")+" · "+t(...trainingHelp[k]),right:p.costs[k]?money(p.costs[k]):"MAX",disabled:!p.costs[k]||data.cash==null||data.cash<p.costs[k]||data.journal,icon:"↑"})).join("")+status()}
function equipment(p){
 return heading(t("Экипировка","Equipment"),p.name)+
 carrierUpgrade(p)+
 (p.canCarry?'<p>'+(p.carrierLevel===2?t("До 2 игровых сумок","Up to 2 game bags"):t("1 игровая сумка","1 game bag"))+' · '+t("G + 7 взять, G + 8 вернуть","G + 7 fetch, G + 8 return")+'</p>':"")+
 (p.canCarry||p.used?button(p.canCarry?t("Припасы Wildlife","Wildlife supplies"):t("Забрать припасы","Retrieve supplies"),()=>push("transfer",p.id),{icon:"↔"}):"")+
 '<p>'+t("Штатный ошейник пока недоступен. ","Stock collar unavailable. ")+(p.collar?t("Покупка сохранена.","Purchase retained."):"")+'</p>'+status()
}
function transfer(p){
 let html=heading(t("Припасы Wildlife","Wildlife supplies"),p.name)+
 '<p>'+t("Вместимость ","Capacity ")+p.used+'/'+p.capacity+'</p>';
 const next=data.bags?.[p.bag.size];
 if(p.canCarry&&next&&p.bag.size<data.species[p.species].bag)html+=button(t("Отделение для припасов","Supply pouch"),()=>act("bag",{id:p.id}),{sub:t("Вместимость ","Capacity ")+next.capacity,right:money(next.price),disabled:data.cash==null||data.cash<next.price||data.journal});
 if(p.canCarry&&p.capacity)html+=button(t("Положить набор ухода","Store care kit"),()=>act("transfer",{id:p.id,item:"care",direction:"in"}),{right:"×"+counts("care"),disabled:!counts("care")||p.used>=p.capacity||data.journal});
 const legacy=Object.keys(p.bag.items);
 if(legacy.length) html+='<h2>'+t("У питомца","With companion")+'</h2>'+legacy.map(k=>button(label(k),()=>act("transfer",{id:p.id,item:k,direction:"legacy_out"}),{sub:t("Вернуть 1 в припасы Wildlife","Return 1 to Wildlife supplies"),right:"×"+p.bag.items[k]})).join("");
 return html+status()
}
function care(p){return heading(t("Здоровье и уход","Health & care"),p.name)+meter(t("Здоровье, %","Health, %"),p.condition,100)+'<p>'+t("Каждые 25 баллов привязанности дают +1% здоровья за 3 минуты вне боя.","Every 25 bond points restore 1% health per 3 minutes out of combat.")+'</p>'+button(t("Набор ухода","Care kit"),()=>act("care",{id:p.id}),{icon:"+",right:"×"+counts("care"),disabled:!counts("care")||p.condition===100&&p.bond===100})+button(t("Приём ветеринара","Vet visit"),()=>act("vet",{id:p.id}),{icon:"+",right:money(p.vetCost),disabled:p.condition===100||data.cash==null||data.cash<p.vetCost||data.journal})+status()}
function rename(p){return heading(t("Новое имя","New name"))+'<input id="petname" class="field" maxlength="24" value="'+esc(p.name)+'" aria-label="Name">'+button(t("Сохранить","Save"),()=>act("rename",{id:p.id,name:document.querySelector("#petname").value.trim()}),{cls:"primary",right:"✓"})+status()}
function settings(){return heading(t("Настройки","Settings"))+'<input id="testcode" class="field" autocomplete="off" maxlength="8" placeholder="'+t("Код","Code")+'">'+button(t("English","Русский"),()=>act("language",{lang:lang==="ru"?"en":"ru"}),{icon:"◎"})+button(t("Обновить данные","Refresh"),()=>act("state"),{icon:"↻"})+button(t("Внимание и прогулка","Attention and walks"),()=>act("social_toggle",{enabled:data.socialEnabled===false}),{right:data.socialEnabled===false?"OFF":"ON",sub:t("Собаки, кошки, свиньи · без анимации","Dogs, cats, pigs · no animation")})+button(t("Хищники","Predators"),()=>push("predators"),{icon:"!",right:data.predatorTest?"ON":"OFF"})+(data.raptor?raptorLink():"")+'<div class="status">'+t("Потрачено: ","Total spent: ")+money(data.spent)+'</div><p>'+t("Версия 0.8.22 • Прототип. Видимость и AI требуют проверки в игре.","Version 0.8.22 • Prototype. Visibility and AI need in-game verification.")+'</p>'+status()}
function predators(){return heading(t("Экспериментальный режим","Experimental mode"),t("Даже с проверкой группы и видимости игра может оставить хищника агрессивным. Используй только тестовое сохранение.","Even with group and visibility checks, the game may leave predators hostile. Use a test save."))+button(data.predatorTest?t("Выключить тест","Disable test"):t("Я понимаю. Включить тест","I understand. Enable test"),()=>act("predators",{enabled:!data.predatorTest}),{icon:"!",right:data.predatorTest?"ON":"OFF"})+status()}
function raptor(){
 const r=data.raptor;
 if(!r)return settings();
 const states={
  home:t("Дома","Home"),pending:t("Загрузка модели…","Loading model…"),
  placed:t("Рядом","Nearby"),following:t("Следует","Following"),
  returning:t("Убираем модель…","Removing model…"),failed:t("Модель недоступна. См. vise.log.","Model unavailable. See vise.log.")
 };
 let html=heading(t("Раптор · эксперимент","Raptor · experiment"),t("Отдельная статичная модель. Следование перемещает её по земле.","A separate static model. Follow moves it across the ground."));
 html+='<p>PBR Velociraptor (Animated) · Ferocious Industries · CC BY 4.0</p>';
 html+=button(r.enabled?t("Выключить эксперимент","Disable experiment"):t("Включить и сохранить профиль","Enable and save profile"),()=>act("raptor_enable",{enabled:!r.enabled}),{right:r.enabled?"ON":"OFF"});
 if(r.enabled||r.state==="returning")html+='<p>'+esc(states[r.state]||states.home)+'</p>';
 if(r.enabled){
  if(data.ready&&!r.ready&&r.state==="home")html+='<p>'+esc(t("Требуется локальная модель VISE.","The local VISE model is required."))+'</p>';
  html+=button(t("Призвать","Summon"),()=>act("raptor_summon"),{disabled:!(r.ready&&["home","failed"].includes(r.state))});
  html+=button(t("За мной","Follow"),()=>act("raptor_follow"),{disabled:r.state!=="placed"});
  html+=button(t("Домой","Send home"),()=>act("raptor_home"),{disabled:!["placed","following","pending"].includes(r.state)});
 }
 return html+status();
}
let lastMarkup="";
function render(focus=false){
 let markup;
 actions.length=0; const old=document.activeElement?.dataset?.action;
 if(!data){markup=heading("Wildlife Companion",busy?t("Связь с модом…","Connecting…"):t("Нет связи с модом","Backend unavailable"))+status()+button(t("Повторить","Retry"),()=>act("state"),{icon:"↻",disabled:busy});}
 else{lang=data.lang||lang; const page=current().page,p=getPet();const pages={home,heroSkills,catalog,pets,pet:()=>pet(p),tame,shop,supplies,training:()=>p?training(p):pets(),equipment:()=>p?equipment(p):pets(),transfer:()=>p?transfer(p):pets(),care:()=>p?care(p):pets(),rename:()=>p?rename(p):pets(),settings,predators,raptor};
 markup=(page==="home"?"":button(t("Назад","Back"),back,{cls:"back",right:""}))+ (pages[page]||home)();
 }
 const badge=document.querySelector(".brand small");
 if(badge)badge.textContent=data?.debugRoll?"DEBUG 100%":"COMPANION";
 if(!focus&&markup===lastMarkup)return;
 lastMarkup=markup;
 const scrollTop=root.scrollTop;
 root.innerHTML=markup;
 if(!focus)root.scrollTop=scrollTop;
 root.querySelectorAll("[data-action]").forEach(b=>b.onclick=()=>{if(!busy&&!b.disabled)actions[+b.dataset.action]?.()});
 if(focus){root.scrollTop=0;const first=root.querySelector("button:not(:disabled),input");first?.focus();}
else if(old!=null){
  const restored=root.querySelector('[data-action="'+old+'"]:not(:disabled)');
  if(restored){restored.setAttribute("autofocus","");restored.focus({preventScroll:true});}
 }
 document.documentElement.lang=lang;
}
async function act(op,args={}){
 if(busy)return; if(["scan","select_animal"].includes(op)){profile=null;selectedTreat=null;} if(op==="tame")selectedTreat=null; busy=true;err="";document.querySelector("#live").textContent="◌";
 try{
  if(!window.phone||typeof phone.call!=="function")throw Error(t("Нужен phone-kit","phone-kit required"));
  const res=await phone.call("wildlife.action",op,{...args,nonce:session+":"+(++serial),revision:data?.revision??0});
  if(res&&res.pets&&typeof res.pets==="object"&&!Array.isArray(res.pets)&&!Object.keys(res.pets).length)res.pets=[];
  if(res?.more){
   const pages=new Set();
   while(res.more){
    if(pages.has(res.more)||pages.size>=20)throw Error("Wildlife: invalid page");
    pages.add(res.more);
    const part=await phone.call("wildlife.action","page",{nonce:res.more});
    if(!Array.isArray(part?.pets)||!part.pets.length||res.pets.length+part.pets.length>20)throw Error("Wildlife: missing profiles");
    res.pets.push(...part.pets);
    res.more=part.more;
   }
  }
  if(res?.petCount!=null&&res.petCount!==res.pets?.length)throw Error("Wildlife: incomplete profiles");
  if(!res||!Array.isArray(res.pets)||!res.species)throw Error(t("Неверный ответ мода","Invalid backend response"));
  res.supplies=res.supplies||{}; for(const p of res.pets)p.bag.items=p.bag.items||{};
  data=res; lang=data.lang; if(!data.candidate){profile=null;selectedTreat=null;} 
 }catch(e){
  err=String(e?.message||e);
  if(/no answer from the game|no script answered/i.test(err))err=t("Wildlife 0.8.22 не получил ответ. Проверь vise.log и файл scripts/wildlife_companion.luau.","Wildlife 0.8.22 timed out. Check vise.log and scripts/wildlife_companion.luau.");
 }
 finally{busy=false;document.querySelector("#live").textContent="●";render(op==="state"&&current().page==="home")}
}

window.addEventListener("phone-back",e=>{if(back())e.preventDefault();else{e.preventDefault();close()}});
// Only the active Wildlife page receives input. Never hook global game keys.
let code="",lastKey=0,closed=false;
const reset=()=>{code="";lastKey=0};
function accept(value){
 if(!data||busy||closed||document.hidden||!document.hasFocus())return;
 if(!["крендель","krendel"].includes(value.toLowerCase()))return;
 reset();
 const field=document.querySelector("#testcode");if(field)field.value="";
 act("debug_roll",{enabled:!data.debugRoll});
}
window.addEventListener("blur",reset);
document.addEventListener("visibilitychange",reset);
window.addEventListener("pagehide",()=>{closed=true;reset()});
window.addEventListener("pageshow",()=>{closed=false;reset()});
document.addEventListener("input",e=>{if(e.target.id==="testcode")accept(e.target.value)});
window.addEventListener("keydown",e=>{
 if(closed||document.hidden||!document.hasFocus()||e.ctrlKey||e.altKey||e.metaKey||e.isComposing||e.target.closest?.("input,textarea,[contenteditable]"))return reset();
 if(e.repeat)return;
 if(!/^[a-zа-яё]$/i.test(e.key))return reset();
 const now=Date.now();
 code=((now-lastKey>3000?"":code)+e.key.toLowerCase()).slice(-8);lastKey=now;
 if(code.endsWith("krendel"))accept("krendel");else accept(code);
});
setInterval(()=>{if(!busy&&(data?.retry>0||data?.feeding||data?.calming)&&current().page==="tame")act("state")},1000);
setInterval(()=>{if(!busy&&data&&["heroSkills","home","care","pet","pets","equipment","transfer","shop","raptor"].includes(current().page))act("state")},1500);
act("state");
})();
