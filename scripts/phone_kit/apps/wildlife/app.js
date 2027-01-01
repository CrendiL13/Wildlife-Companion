(()=>{"use strict";
const root=document.querySelector("#screen");
let data=null, busy=false, err="", stack=[{page:"home"}], serial=0, lang="en";
const session=Date.now().toString(36)+Math.random().toString(36).slice(2,8);
const t=(ru,en)=>lang==="ru"?ru:en;
const labels={
 chicken:["Курица","Chicken","🐔"],

 turtle:["Черепаха","Turtle","🐢🌊"],
 tortoise:["Сухопутная черепаха","Tortoise","🐢"],
 snake:["Змея","Snake","🐍"],
 monitor:["Варан","Monitor","🦎🏜️"],
 iguana:["Игуана","Iguana","🦎"],
 crocodile:["Крокодил","Crocodile","🐊"],
 caiman:["Кайман","Caiman","🐊🌿"],
 whale:["Кит","Whale","🐋"],
 tiger:["Тигр","Tiger","🐅"],
 squirrel:["Белка","Squirrel","🐿️"],
 skunk:["Скунс","Skunk","🦨"],
 sheep:["Овца","Sheep","🐑"],
 rat:["Крыса","Rat","🐀"],
 pig:["Свинья","Pig","🐖"],
 otter:["Выдра","Otter","🦦"],
 opossum:["Опоссум","Opossum","🐭🌙"],
 nutria:["Нутрия","Nutria","🐀🌿"],
 muskrat:["Ондатра","Muskrat","🐀💧"],
 mouse:["Мышь","Mouse","🐁"],
 monkey:["Обезьяна","Monkey","🐒"],
 manatee:["Ламантин","Manatee","🐋🌿"],
 macaque:["Макака","Macaque","🐵"],
 horse:["Лошадь","Horse","🐎"],
 goat:["Коза","Goat","🐐"],
 dolphin:["Дельфин","Dolphin","🐬"],
 chimpanzee:["Шимпанзе","Chimpanzee","🐒🌿"],
 cattle:["Корова","Cattle","🐄"],
 bobcat:["Рысь","Bobcat","🐱"],
 bear:["Медведь","Bear","🐻"],
 bat:["Летучая мышь","Bat","🦇"],
 armadillo:["Броненосец","Armadillo","🦔🛡️"],
 fly:["Муха","Fly","🦟"],
 tarantula:["Птицеед","Tarantula","🕷️"],
 lobster:["Лангуст","Lobster","🦞"],
 crawfish:["Рак","Crawfish","🦞💧"],
 crab:["Краб","Crab","🦀"],
 toad:["Жаба","Toad","🐸🍄"],
 frog:["Лягушка","Frog","🐸"],
 cat:["Кошка","Cat","🐈"],dog:["Собака","Dog","🐕"],rabbit:["Кролик","Rabbit","🐇"],raccoon:["Енот","Raccoon","🦝"],fox:["Лиса","Fox","🦊"],deer:["Олень","Deer","🦌"],boar:["Кабан","Boar","🐗"],coyote:["Койот","Coyote","🐺"],cougar:["Пума","Cougar","🐆"],alligator:["Аллигатор","Alligator","🐊🌊"],
 ordinary:["Обычное лакомство","Basic treat"],premium:["Премиальное лакомство","Premium treat"],elite:["VIP-лакомство","VIP treat"],care:["Набор ухода","Care kit"],
 damage:["Урон","Damage"],speed:["Скорость","Speed"],vitality:["Максимальное HP","Max HP"],
 calm:["Спокойный","Calm"],curious:["Любопытный","Curious"],loyal:["Преданный","Loyal"],shy:["Осторожный","Shy"],
 home:["Дома","Home"],pending:["В пути","On the way"],active:["Рядом","Active"],stay:["Ожидает","Waiting"],verifying:["Проверка…","Checking…"],returning:["Отмена / возврат","Returning"],cleanup:["Безопасное удаление","Cleanup"],failed:["Не удалось","Failed"]
};
const msgs={calming:["Животное успокаивается…","Animal calming down…"],calm_failed:["Животное не успокоилось. Повтори попытку.","Animal did not settle. Try again."],combat_unknown:["Игра не вернула состояние животного.","Animal state unavailable."],animal_dead:["Животное погибло.","This animal is dead."],tamed_managed:["Питомец сохранён. Сценарий игры может прервать следование.","Pet saved. Game scripts may interrupt following."],sent_home:["Питомец дома","Companion home"],called:["Питомец идёт к тебе","Companion is coming"],unload_first:["Сначала сними сумку","Unload first"],water_only:["Водный питомец вне зоны загрузки","Aquatic companion unloaded"],too_far:["Питомец дальше 100 м","Companion over 100 m away"],spawn_unavailable:["Вызов сейчас недоступен","Recall unavailable"],
 pet_in_car:["Останови машину и выйди вместе с питомцем.","Stop the car and exit together."],closer:["Подойди на 3 м.","Move within 3 m."],
 released:["Животное отпущено.","Animal released."],marked:["Положи эту сумку на землю рядом с питомцем за 60 секунд.","Put this bag down near your pet within 60 seconds."],
 carried:["Сумка закреплена. Перед уходом сними её.","Bag attached. Unload before leaving."],dropped:["Сумка снята. Подбери её в игре.","Bag detached. Pick it up in game."],
 bag_missing:["Надень игровую сумку на спину.","Wear a duffle bag on your back."],bag_rig:["Крепление на спине не найдено.","Spine attachment unavailable."],
 bag_error:["Не удалось подтвердить объект или инвентарь сумки.","Could not verify the bag or inventory."],bag_busy:["Сумка занята, защищена или слишком далеко.","Bag in use, protected or too far away."],
 no_treat:["Это лакомство закончилось.","That treat is out of stock."],
 need_premium:["Требуется премиальное или VIP-лакомство.","A Premium or VIP treat is required."],
 need_vip:["Требуется VIP-лакомство.","A VIP treat is required."],
 bag_near:["Подойди с сумкой к питомцу на 3 м.","Bring the bag within 3 m of your companion."],done:["Готово","Done"],animal_found:["Выбери способ приручения.","Choose a taming method."],tamed:["Новый питомец!","New companion!"],tame_failed:["Животное пока не доверяет тебе.","The animal is still wary."],tame_api_failed:["Игра не приняла команду приручения.","Game refused taming."],no_animal:["Подойди к обычному видимому животному и повтори поиск.","Approach a visible ambient animal and scan again."],game_not_ready:["Мир ещё не готов или API отсутствует.","World not ready or native API missing."],scan_unavailable:["API поиска недоступен.","Scan API unavailable."],predator_locked:["Хищник заблокирован до проверки дружелюбного AI.","Predator locked pending AI validation."],already_owned:["Этот питомец уже с тобой.","Already your pet."],active_limit:["Лимит одновременно активных питомцев.","Active companion limit."],pet_limit:["Лимит питомцев.","Pet limit."],already_active:["Питомец уже активен или призывается.","Already active or pending."],model_unavailable:["Игра не подтвердила модель.","Model not validated by game."],not_active:["Сначала приручи животное рядом.","Tame a nearby animal first."],cleanup:["Удаление не подтверждено; повторная проверка.","Removal unconfirmed; retrying."],story_busy:["Дождись окончания миссии или кат-сцены.","Wait until the mission or cutscene ends."],money_unavailable:["Кошелёк игры недоступен.","Game wallet unavailable."],insufficient:["Недостаточно игровых денег.","Insufficient funds."],payment_locked:["Операция оплаты не подтверждена. Новые покупки заблокированы; см. README.","Payment uncertain. Purchases locked; see README."],save_failed:["Не удалось сохранить.","Save failed."],wait:["Подожди немного.","Wait a moment."],no_supply:["Нет расходника.","Supply unavailable."],capacity:["Нет места или предмета.","No space or item."],max_level:["Максимальный уровень.","Maximum level."],unavailable:["Действие недоступно.","Action unavailable."],invalid:["Недопустимое действие.","Invalid action."],refresh:["Данные обновились. Повтори действие.","State changed. Try again."],error:["Ошибка; см. vise.log.","Error; see vise.log."]};
Object.assign(msgs,{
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
 coat_missing:["Другой окрас не найден. Подойди к животному той же модели.","No alternative found. Move near another animal of the same model."],
 coat_first:["Сначала призови питомца и сохрани текущий окрас.","Summon the pet and save its current coat first."],
 coat_checked:["Поиск завершён.","Search complete."],
 coat_search:["Ищу варианты в игре…","Looking for in-game coats…"],
 coat_bought:["Окрас куплен и сохранён.","Coat purchased and saved."],
 coat_preview:["Примерка на 60 секунд.","Preview for 60 seconds."],
 coat_try:["Сначала примерь окрас и дождись подтверждения.","Preview the coat and wait for confirmation first."],
 coat_shop:["Новый вариант доступен в разделе «Изменить окрас».","New look available under Change coat."],
 coat_saved:["Выбор сохранён. Проверь статус окраса.","Selection saved. Check coat status."],
 recall_retry:["Проверяем питомца. Повтори через 2 с.","Checking pet. Retry in 2 s."],
 bag_unverified:["Не удалось сверить содержимое. Сумка не закреплена.","Cannot verify contents. Bag was not attached."],
 returning:["Ждём завершения вызова перед отменой.","Waiting for spawn before cancellation."],
 animal_protected:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u043f\u0440\u0438\u043d\u0430\u0434\u043b\u0435\u0436\u0438\u0442 \u0438\u0433\u0440\u043e\u0432\u043e\u043c\u0443 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u044e. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u0434\u0440\u0443\u0433\u043e\u0435.","Animal found, but protected by a game script. Try another."],
 animal_not_visible:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u0434\u0432\u0438\u0436\u043e\u043a \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u043b \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u044c.","Animal found, but the engine did not confirm visibility."],
 animal_outside:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0434\u0430\u043b\u0435\u043a\u043e. \u041f\u043e\u0434\u043e\u0439\u0434\u0438 \u0431\u043b\u0438\u0436\u0435.","Animal outside range. Move closer."],
 animal_unknown:["\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e, \u043d\u043e \u0435\u0433\u043e \u043c\u043e\u0434\u0435\u043b\u044c \u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0441\u044f.","Animal found; its model is not supported yet."]
});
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
async function push(page,id){
 const from=current();
 if(data?.brief||page==="coatShop"||page==="shop"||page==="supplies"||from.page==="home"){
  await act("state",{view:page,petId:id});
  if(err||!data||data.brief||closed||current()!==from)return;
 }
 stack.push({page,id,offset:0});
 render(true);
}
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
  return '<h2>'+name+' · '+level+'/5</h2>'+(level===5?'<p>MAX</p>':meter(t("Опыт","XP"),xp,h.xpCosts[level-1]));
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
 const active=data.activeCount??data.pets.filter(p=>["active","stay","pending","verifying"].includes(p.state)).length;
 return '<div class="hero"><div class="eyebrow">'+t("ТВОЯ ПРИРОДА","YOUR WILDLIFE")+'</div><h1>'+t("Мир ближе, когда вдвоём.","Every trail is better together.")+'</h1><div class="feedback">'+t("Нашли ошибку или есть вопрос? Напишите в комментариях. Мы стараемся отвечать всем.","Found a bug or have a question? Leave a comment. We try to reply to everyone.")+'</div><div class="balance">'+money(data.cash)+'</div><div class="count"><span>'+t("Наличные ","Cash ")+money(data.wallet)+" · BuckMe "+money(data.bank) +'</span></div><div class="count"><span>'+t("Всего","Total")+'</span><span>'+(data.petCount??data.pets.length)+' '+t("питомцев","pets")+' · '+active+' '+t("в мире","out")+'</span></div></div>'+
 button(t("Мои питомцы","My companions"),()=>push("pets"),{icon:"♥",sub:t("Уход и тренировки","Care and training"),right:String(data.petCount??data.pets.length)})+
 button(t("Навыки персонажа","Character skills"),()=>push("heroSkills"),{icon:"★",right:t("Ранг ","Rank ")+(data.skillsHero?.rank||1)})+
 button(t("Выбор лакомства","Choose treat"),()=>push("treatChoice"),{icon:"◎",sub:t("Приоритет для Ctrl+T","Priority for Ctrl+T")})+
 button(t("Каталог животных","Animal catalog"),()=>push("catalog"),{icon:"🐾",right:String(data.speciesCount??Object.keys(data.species).length)})+
 button(t("Магазин","Shop"),()=>push("shop"),{icon:"▣",sub:t("Винтовка, лакомства и уход","Rifle, treats and care")})+
 button(t("Рюкзак","Inventory"),()=>push("supplies"),{icon:"◆",right:String(sum()+(data.rifle?.owned?1:0))})+
 button(t("Настройки","Settings"),()=>push("settings"),{icon:"⚙"})+status()
}
function pets(){return heading(t("Моя стая","My companions"),t("Каждый питомец — отдельная история.","Each animal has its own story."))+(data.pets.length?data.pets.map(p=>button(p.name,()=>push("pet",p.id),{icon:symbol(p.species),sub:label(p.species)+" · "+label(p.state)})).join(""):'<div class="empty"><div class="big">♡</div><strong>'+t("Пока никого","No companions yet")+'</strong><p>'+t("Найди животное в мире.","Find an animal in the world.")+'</p></div>'+button(t("Искать животное","Find animal"),()=>push("tame"),{icon:"◎"}))}
function together(p){
 if(data.socialEnabled===false||p.attentionWait==null)return "";
 const live=["active","stay"].includes(p.state);
 const blocked=!live||data.journal||p.bond>=100||data.calming;
 const walking=data.walkId===p.id;
 const delay=seconds=>seconds?seconds+t(" с"," s"):"";
 return '<h2>'+t("Вместе","Together")+'</h2>'+
 button(t("Уделить внимание","Give attention"),()=>act("attention",{id:p.id}),{icon:"♥",sub:t("До 2 м · без анимации","Within 2 m · no animation"),right:delay(p.attentionWait)||"♥",disabled:blocked||!!data.walkId||p.attentionWait>0})+
 (walking?button(t("Завершить досрочно","Stop walk"),()=>act("walk_cancel",{id:p.id}),{right:p.walkMeters+" / 30 "+t("м","m"),sub:t("Оставайтесь в пределах 8 м","Keep within 8 m")}):
 button(t("Прогулка вдвоём","Walk together"),()=>act("walk",{id:p.id}),{icon:"◎",sub:t("«За мной» · 30 м за 2 мин · до 8 м","Follow · 30 m in 2 min · within 8 m"),right:delay(p.walkWait)||"♥",disabled:blocked||!!data.walkId||p.walkWait>0}))+
 (p.bond>=100?'<p>'+t("Максимальная привязанность","Maximum bond")+'</p>':"")
}
const transportLabels={
 boarding:["Проверяем крепление…","Checking attachment…"],
 seat:["Едет у пассажирского сиденья","Riding at a passenger seat"],
 bed:["Едет в открытом кузове","Riding in an open pickup bed"],
 hidden:["Едет в скрытом режиме","Riding in hidden mode"],
 carry:["На руках","Being carried"],
 returning:["Опускаем питомца…","Putting the pet down…"]
};
Object.assign(msgs,{
 carry_requested:["Проверяем крепление…","Checking attachment…"],
 carry_on:["Питомец на руках","Pet is being carried"],
 carry_down:["Питомец на земле","Pet is back on the ground"],
 carry_returning:["Опускаем питомца…","Putting the pet down…"],
 carry_near:["Подойди к питомцу пешком на 2,5 м. Нести можно одного.","Approach within 2.5 m on foot. Carry one pet at a time."],
 carry_unavailable:["Не удалось взять питомца. Проверь, что питомец свободен и рядом.","Could not pick up the pet. Make sure it is free and nearby."],
 not_carrying:["Питомец уже на земле.","The pet is already on the ground."],
 put_down_first:["Сначала опусти питомца.","Put the pet down first."],
 bed_stand:["Припаркуй подходящий пикап и встань по центру открытого кузова.","Park a supported pickup and stand in the center of the open bed."],
 bed_calibrated:["Точка в кузове записана для этого пикапа.","Bed position recorded for this pickup."]
});
function coatStatus(p){
 if(!p.coatSaved)return t("Окрас ещё не сохранён","No saved coat yet");
 const states={matched:["Данные окраса совпадают","Coat data matches"],loading:["Проверяем окрас…","Checking coat…"],unsupported:["Игра не применила окрас","Coat unavailable"],unverified:["Окрас не подтверждён","Coat not verified"],cancelled:["Проверка прервана","Check interrupted"]};
 return states[p.coatStatus]?t(...states[p.coatStatus]):t("Сохранён в профиле","Saved in profile");
}
function coatShop(p){
 const m=data.coatShop;
 if(!m||m.id!==p.id)return heading(t("Изменить окрас","Change coat"))+button(t("Обновить","Refresh"),()=>act("state"));
 const active=["active","stay"].includes(p.state)&&!p.transport&&!p.temporary;
 const locked=!!p.transport||p.temporary||p.coatStatus==="loading";
 const choose=(source,slot)=>act("choose_coat",{id:p.id,source,slot});
 let html=heading(t("Изменить окрас","Change coat"),p.name)+"<p>"+esc(coatStatus(p))+"</p>"+status();
 if(!p.coatSaved)return html+"<p>"+t("Сначала призови питомца и сохрани текущий окрас.","Summon the pet and save its current coat first.")+"</p>";
 if(!m.searching&&m.count===m.owned)html+="<p>"+t("Новых вариантов пока нет. Поиск может повторить уже известные окрасы.","No new variants yet. Searches can return known coats.")+"</p>";
 if(m.trial)html+=button(t("Отменить примерку","Cancel preview"),()=>choose("cancel"));
 html+=button(m.searching?t("Поиск…","Searching…"):t("Найти варианты","Find variants"),()=>choose("search"),{disabled:!active||locked||m.searching,sub:!active?t("Призови питомца","Summon your pet"):p.waterOnly?t("Поиск в воде рядом","Search nearby water"):t("Бесплатно · варианты могут повторяться","Free · variants may repeat")});
 for(let slot=1;slot<=m.count;slot++){
  const owned=slot<=m.owned,trial=slot===m.trial,current=slot===m.current&&!m.trial;
  const buy=trial&&p.coatStatus==="matched";
  const label=slot===1?t("Исходный окрас","Original coat"):t("Окрас №","Coat #")+slot;
  const sub=owned?(current?t("Выбран","Equipped"):t("Применить бесплатно","Equip for free")):buy?t("Купить этот окрас","Buy this coat"):t("Примерить на 60 секунд","Preview for 60 seconds");
  html+=button(label,()=>choose(owned?"equip":buy?"buy":"preview",slot),{disabled:locked||current||(!owned&&!active),sub,right:owned?"✓":money(m.cost)});
 }
 return html;
}
function coat(p){
 const choose=source=>act("choose_coat",{id:p.id,source});
 const locked=!!p.transport||p.temporary||p.coatStatus==="loading";
 return heading(t("Окрас","Coat"))+'<p>'+esc(coatStatus(p))+'</p>'+
 button(t("Сохранить текущий","Save current coat"),()=>choose("current"),{disabled:locked||!["active","stay"].includes(p.state),sub:t("Для уже призванного питомца","For a summoned pet")})+
 button(t("Исходный окрас","Original coat"),()=>choose("original"),{disabled:locked||!p.coatSaved,right:p.coatOriginal?"✓":"›",sub:t("При приручении или первом сохранении","At taming or first save")})+
 button(t("Изменить окрас","Change coat"),()=>push("coatShop",p.id),{disabled:locked,sub:t("Примерка и коллекция","Preview and collection")})+
 '<p>'+t("Игра может передавать вместе с окрасом другие детали внешности.","Other appearance details may change with the coat.")+'</p>'+status();
}
function pet(p){
 if(!p)return heading(t("Питомец не найден","Pet not found"));
 return '<div class="hero pethead"><div class="animal">'+symbol(p.species)+'</div><div><h1>'+esc(p.name)+'</h1><p>'+label(p.species)+' · '+label(p.temperament)+'</p><span class="chip">'+label(p.state)+'</span></div></div>'+
 (transportLabels[p.transport]?'<p>'+t(...transportLabels[p.transport])+'</p>':"")+
 (p.poseMissing?'<p>'+t("Модель закреплена. Поза недоступна на этом скелете или в этой версии VISE.","Pet attached. Pose unavailable for this skeleton or VISE build.")+'</p>':"")+
 (p.portable?'<p>'+t("G + 9 · На руки / Опустить","G + 9 · Pick up / Put down")+"</p>":"")+
 (p.guarded?'<p>'+t("Ждёт на месте. Пока животное в мире, мод проверяет его группу и бой.","Waiting in place. Group and combat are monitored while loaded.")+'</p>':"")+
 (p.waterOnly?'<p>'+t("Водный вид. Вызов возможен только для исходного животного поблизости. Новое на суше не появится.","Aquatic species. Only the original nearby animal can be recalled. No land spawn.")+'</p>':"")+
 (p.temporary?'<p>'+t("Животным управляет сценарий игры. Доступны следование, ожидание и отправка домой.","Script-controlled animal. Follow, wait and send home are available.")+'</p>':"")+
 '<div class="pair">'+meter(t("Привязанность","Bond"),p.bond,100)+meter(t("Здоровье, %","Health, %"),p.condition,100)+'</div>'+
 status()+together(p)+
 button(t("Тренировки","Training"),()=>push("training",p.id),{icon:"↑"})+
 button(t("Экипировка","Equipment"),()=>push("equipment",p.id),{icon:"◇"})+
 button(t("Уход и ветеринар","Care & vet"),()=>push("care",p.id),{icon:"+"})+
 button(t("Окрас","Coat"),()=>push("coat",p.id),{icon:"◈",sub:coatStatus(p)})+
 button(t("Переименовать","Rename"),()=>push("rename",p.id),{icon:"✎"})+
 '<p style="overflow-wrap:anywhere">'+esc(p.model)+" · "+esc(p.modelHash||"")+'</p>';
}
function treatChoice(){
 const preferred=data.preferredTreat||"ordinary";
 const available=["ordinary","premium","elite"];
 const order=[preferred,...available.filter(item=>item!==preferred)];
 const name=label;
 return heading(t("Выбор лакомства","Choose treat"),t("Выбери, какое лакомство использовать первым. Подойди к животному и нажми Ctrl+T.","Choose which treat to use first. Approach an animal and press Ctrl+T."))+
 '<p>'+t("Порядок расхода","Use order")+' · '+esc(order.map(name).join(" → "))+'</p>'+
 '<p>'+t("Пустые запасы и неподходящие лакомства пропускаются.","Empty stocks and treats that the animal cannot eat are skipped.")+'</p>'+
 available.map(item=>button(name(item),()=>act("choose_treat",{item}),{
  icon:item===preferred?"✓":"○",
  right:"×"+counts(item),
  disabled:!!data.journal
 })).join("")+status();
}
function catalog(){
 const page=current();
 const species=Object.keys(data.species).sort((a,b)=>label(a).localeCompare(label(b),lang));
 const pageSize=6;
 const last=Math.max(0,Math.ceil(species.length/pageSize)-1);
 const index=Math.min(page.offset||0,last);
 const turn=step=>{page.offset=index+step;render(true)};
 return heading(t("Животные","Animals"),(index+1)+" / "+(last+1))+
 species.slice(index*pageSize,(index+1)*pageSize).map(k=>'<div class="row"><strong><span class="species-icon">'+esc(symbol(k))+'</span> '+esc(label(k))+'</strong><span class="chip">'+(data.species[k].locked?'🔒':data.debugRoll?'100%':Math.round(data.species[k].chance*100)+'%')+'</span></div>').join("")+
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
 const multiplier=data.treatMultipliers[item]??1;
 const price=data.items[item];
 return button(label(item),()=>act("buy",{item,count:1}),{
  sub:t("Шанс ×","Chance ×")+multiplier+t(" · В наличии: "," · In stock: ")+counts(item),
  right:money(price),disabled:data.cash==null||data.cash<price||data.journal||counts(item)>=9999
 });
}
Object.assign(msgs,{
 rifle_offline:["Винтовка пока недоступна. Проверь VISE и загрузи свободный режим.","Rifle unavailable. Check VISE and enter free roam."],
 rifle_pending:["Проверяем выдачу в игровой инвентарь…","Checking delivery to game inventory…"],
 rifle_retry:["Покупка сохранена. Освободи место и нажми «Получить» без доплаты.","Purchase saved. Make room and claim again at no charge."],
 rifle_owned:["Винтовка в игровом инвентаре.","Rifle in game inventory."]
});
function rifleRow(inventory=false){
 const r=data.rifle;
 if(!r||(inventory&&!r.owned&&!r.paid))return "";
 const cost=r.paid?0:r.price;
 const disabled=r.owned||r.pending||!r.available||!data.ready||data.journal||(cost>0&&(data.cash==null||data.cash<cost));
 const right=r.owned?t("В наличии","Owned"):r.pending?t("Выдача…","Pending…"):r.paid?t("Получить","Claim"):money(cost);
 const sub=r.owned?t("В игровом инвентаре · ПКМ + ЛКМ · только животные","Game inventory · RMB + LMB · animals only")
  :r.pending?msgs.rifle_pending[lang==="ru"?0:1]
  :!r.available||!data.ready?msgs.rifle_offline[lang==="ru"?0:1]
  :r.paid?t("Оплачено · забрать без доплаты","Paid · claim at no charge")
  :t("Винтовка с дротиками · только животные · для текущего героя","Tranquilizer rifle · animals only · current character");
 return button("Wildlife Laird 350",()=>act("buy_rifle",{hero:r.hero}),{icon:"◎",right,sub,disabled});
}
function dartRow(inventory=false){
 const r=data.rifle;
 if(!r?.owned||!Number.isInteger(r.darts))return "";
 const title=t("Усыпляющие дротики","Tranquilizer darts");
 if(inventory)return '<div class="row"><strong>'+title+'</strong><span class="chip">×'+r.darts+'</span></div>';
 const full=r.darts+r.dartPack>999;
 return button(title+" ×"+r.dartPack,()=>act("buy_darts",{hero:r.hero}),{icon:"➶",right:money(r.dartPrice),sub:t("В наличии · ","In stock · ")+r.darts+" / 999",disabled:full||!data.ready||data.journal||data.cash==null||data.cash<r.dartPrice});
}
function shop(){
 return heading(t("Магазин Wildlife","Wildlife shop"))+rifleRow()+dartRow()+status()+
 '<h2>'+t("Лакомства и уход","Treats and care")+'</h2>'+
 buyTreat("ordinary")+buyTreat("premium")+buyTreat("elite")+
 button(label("care"),()=>act("buy",{item:"care",count:1}),{right:money(data.items.care),disabled:data.cash==null||data.cash<data.items.care||data.journal})+data.pets.map(carrierUpgrade).join("")
}
function supplies(){
 const rows=Object.keys(data.supplies).map(k=>'<div class="row"><strong>'+esc(label(k))+'</strong><span class="chip">×'+counts(k)+'</span></div>').join("");
 const rifle=rifleRow(true);
 return heading(t("Рюкзак","Inventory"))+rifle+dartRow(true)+status()+
 (rows?'<h2>'+t("Припасы Wildlife","Wildlife supplies")+'</h2>'+rows:rifle?"":'<div class="empty">'+t("Рюкзак пуст","No supplies")+'</div>')+
 button(t("В магазин","Shop"),()=>push("shop"),{icon:"▣"});
}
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
function rename(p){return heading(t("Новое имя","New name"))+'<input id="petname" class="field" maxlength="24" value="'+esc(p.name)+'" aria-label="'+t("Имя","Name")+'">'+button(t("Сохранить","Save"),()=>act("rename",{id:p.id,name:document.querySelector("#petname").value.trim()}),{cls:"primary",right:"✓"})+status()}
const colors={blue:["Голубой","Light blue","#5cbeff"],red:["Красный","Red","#ff5353"],yellow:["Жёлтый","Yellow","#ffdc41"],white:["Белый","White","#ffffff"],purple:["Фиолетовый","Purple","#bb7eff"]};
const colorTitle=field=>field==="nameColor"?t("Цвет имён","Name color"):t("Цвет кружков","Marker color");
const colorName=k=>t(...colors[k||"blue"]);
function colorPicker(){
 const field=current().id;
 return heading(colorTitle(field),field==="dotColor"?t("Над питомцем и на карте","Above pets and on the map"):"")+
 Object.keys(colors).map(k=>button(colorName(k),()=>act("pet_color",{field,color:k}),{icon:"●",right:(data[field]||"blue")===k?"✓":"",cls:"row tint-"+k})).join("")+status();
}
function markerToggle(field,title){
 const enabled=data[field]!==false;
 return button(title,()=>act("marker_toggle",{field,enabled:!enabled}),{
  right:enabled?t("Вкл.","On"):t("Выкл.","Off")
 });
}
function settings(){return heading(t("Настройки","Settings"))+button(t("Язык","Language"),()=>push("language"),{icon:"◎",right:lang==="ru"?"Русский":"English"})+button(t("Имена над питомцами","Pet name tags"),()=>act("names_toggle",{enabled:data.showNames===false}),{right:data.showNames===false?t("Выкл.","Off"):t("Вкл.","On")})+
 button(t("Шрифт имён","Name font"),()=>act("name_font",{enabled:data.boldNames===false}),{right:data.boldNames===false?t("Обычный","Regular"):t("Жирный","Bold")})+
 markerToggle("showMapDots",t("Метки на карте","Map markers"))+
 markerToggle("showWorldDots",t("Кружки над питомцами","Dots above pets"))+
 ["nameColor","dotColor"].map(field=>button(colorTitle(field),()=>push("colorPicker",field),{icon:"●",right:colorName(data[field]),cls:"row tint-"+(data[field]||"blue")})).join("")+button(t("Обновить данные","Refresh"),()=>act("state"),{icon:"↻"})+button(t("Внимание и прогулка","Attention and walks"),()=>act("social_toggle",{enabled:data.socialEnabled===false}),{right:data.socialEnabled===false?"OFF":"ON",sub:t("Собаки, кошки, свиньи · без анимации","Dogs, cats, pigs · no animation")})+button(t("Отметить точку в кузове","Mark pickup bed"),()=>act("calibrate_bed"),{sub:t("Встань по центру кузова припаркованного пикапа","Stand in the center of the parked pickup bed")})+button(t("Хищники","Predators"),()=>push("predators"),{icon:"!",right:data.predatorTest?"ON":"OFF"})+'<div class="status">'+t("Потрачено: ","Total spent: ")+money(data.spent)+'</div><p>'+t("Версия 1.0.2f","Version 1.0.2f")+'</p>'+cheatControls()}
function cheatControls(){
 const placeholder=t("Код","Code");
 return '<input id="testcode" class="field" autocomplete="off" spellcheck="false" maxlength="8" aria-label="'+placeholder+'" placeholder="'+placeholder+'">'+
 button(t("Применить код","Apply code"),applyCheatCode,{right:""})+status();
}
function language(){
 return heading(t("Язык","Language"))+
 button("English",()=>act("language",{lang:"en"}),{right:lang==="en"?"✓":"",disabled:lang==="en"})+
 button("Русский",()=>act("language",{lang:"ru"}),{right:lang==="ru"?"✓":"",disabled:lang==="ru"})+status();
}
function predators(){return heading(t("Экспериментальный режим","Experimental mode"),t("Даже с проверкой группы и видимости игра может оставить хищника агрессивным. Используй только тестовое сохранение.","Even with group and visibility checks, the game may leave predators hostile. Use a test save."))+button(data.predatorTest?t("Выключить тест","Disable test"):t("Я понимаю. Включить тест","I understand. Enable test"),()=>act("predators",{enabled:!data.predatorTest}),{icon:"!",right:data.predatorTest?"ON":"OFF"})+status()}
let lastMarkup="";
// Phone-kit tracks the focused element by identity. Keep it mounted on refresh.
function syncChildren(parent,source){
 for(let i=0;i<source.childNodes.length;i++){
  const next=source.childNodes[i], old=parent.childNodes[i];
  if(!old){parent.append(next.cloneNode(true));continue;}
  if(old.nodeName!==next.nodeName){old.replaceWith(next.cloneNode(true));continue;}
  if(old.nodeType===3){if(old.data!==next.data)old.data=next.data;continue;}
  if(old.nodeType!==1)continue;
  for(const attr of [...old.attributes]){
   if(!next.hasAttribute(attr.name)&&!attr.name.startsWith("data-pk-"))old.removeAttribute(attr.name);
  }
  for(const attr of next.attributes){
   const value=attr.name==="class"&&old.classList.contains("pk-focus")?attr.value+" pk-focus":attr.value;
   if(old.getAttribute(attr.name)!==value)old.setAttribute(attr.name,value);
  }
  syncChildren(old,next);
 }
 while(parent.childNodes.length>source.childNodes.length)parent.lastChild.remove();
}
function revealSetting(el){
 if(!["settings","colorPicker"].includes(current().page)||!el||!root.contains(el))return;
 const view=root.getBoundingClientRect(),box=el.getBoundingClientRect();
 if(box.bottom>view.bottom-10)root.scrollTop+=box.bottom-view.bottom+10;
 else if(box.top<view.top+10)root.scrollTop+=box.top-view.top-10;
 if(el===root.lastElementChild)root.scrollTop=root.scrollHeight;
}
window.phone?.on?.("focus",revealSetting);
root.addEventListener("focusin",e=>revealSetting(e.target));
root.addEventListener("keydown",e=>{
 if(!["settings","colorPicker"].includes(current().page)||!["ArrowDown","ArrowUp"].includes(e.key)||e.target.dataset.pkEditing==="1")return;
 e.preventDefault();
 const items=[...root.querySelectorAll("button:not(:disabled),input")];
 const next=items[items.indexOf(e.target)+(e.key==="ArrowDown"?1:-1)];
 if(next)next.focus({preventScroll:true});
 revealSetting(next||e.target);
});
function render(focus=false){
 let markup;
 actions.length=0;
 if(!data){markup=heading("Wildlife Companion",busy?t("Связь с модом…","Connecting…"):t("Нет связи с модом","Backend unavailable"))+status()+button(t("Повторить","Retry"),()=>act("home"),{icon:"↻",disabled:busy});}
 else{lang=data.lang||lang; const page=current().page,p=getPet();const pages={home,heroSkills,catalog,pets,pet:()=>pet(p),coat:()=>p?coat(p):pets(),coatShop:()=>p?coatShop(p):pets(),treatChoice,shop,supplies,training:()=>p?training(p):pets(),equipment:()=>p?equipment(p):pets(),transfer:()=>p?transfer(p):pets(),care:()=>p?care(p):pets(),rename:()=>p?rename(p):pets(),settings,colorPicker,language,predators};
 markup=(page==="home"?"":button(t("Назад","Back"),back,{cls:"back",right:""}))+ (pages[page]||home)();
 }
 const badge=document.querySelector(".brand small");
 if(badge)badge.textContent=data?.debugRoll?t("ПРИРУЧЕНИЕ 100%","TAMING 100%"):"COMPANION";
 if(!focus&&markup===lastMarkup)return;
 lastMarkup=markup;
 root.dataset.page=current().page;
 const scrollTop=root.scrollTop;
 if(focus){
  root.innerHTML=markup;
  root.scrollTop=0;
  root.querySelector("button:not(:disabled),input")?.focus({preventScroll:true});
 }else{
  const template=document.createElement("template");
  template.innerHTML=markup;
  syncChildren(root,template.content);
  root.scrollTop=scrollTop;
 }
 root.querySelectorAll("[data-action]").forEach(b=>b.onclick=()=>{if(!busy&&!b.disabled)actions[+b.dataset.action]?.()});
 document.documentElement.lang=lang;
}
let cheatTimer;
function showCheatNotice(enabled){
 let notice=document.getElementById("cheat-notice");
 if(!notice){
  notice=document.createElement("div");
  notice.id="cheat-notice";
  notice.setAttribute("role","status");
  document.body.appendChild(notice);
 }
 notice.textContent=enabled
  ?t("Чит включён · Приручение 100%","Cheat enabled · 100% taming")
  :t("Чит выключен · Обычные шансы","Cheat disabled · Normal odds");
 clearTimeout(cheatTimer);
 cheatTimer=setTimeout(()=>notice.remove(),3000);
}
async function act(op,args={},submittedCode=null){
 if(busy)return; const initial=!data; busy=true;err="";document.querySelector("#live").textContent="◌";
 try{
  if(!window.phone||typeof phone.call!=="function")throw Error(t("Нужен phone-kit","phone-kit required"));
  const res=await phone.call("wildlife.action",op,{view:current().page,petId:current().id,...args,nonce:session+":"+(++serial),revision:data?.revision??0});
  if(op==="home"&&res?.brief){
   data={...res,pets:[],species:{},skillsHero:{rank:res.rank},supplies:res.supplies||{}};
   lang=res.lang==="ru"?"ru":"en";
   return;
  }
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
  if(res.note==="coat_search"&&res.coatShop&&!res.coatShop.searching)res.note="coat_checked";
  if(res.note==="coat_preview"&&res.coatShop&&!res.coatShop.trial)res.note="";
  data=res; lang=res.lang==="ru"?"ru":"en";
  if(op==="debug_roll"){
   if(res.debugRoll!==args.enabled)throw Error(t("Игра не подтвердила код.","The game did not confirm the code."));
   const field=root.querySelector("#testcode");
   if(field&&field.value.trim().toLowerCase()===submittedCode)field.value="";
   showCheatNotice(res.debugRoll);
  }
 }catch(e){
  err=String(e?.message||e);
  if(/no answer from the game|no script answered/i.test(err))err=t("Wildlife 1.0.2f не получил ответ. Проверь vise.log и файл scripts/wildlife_companion.luau.","Wildlife 1.0.2f timed out. Check vise.log and scripts/wildlife_companion.luau.");
 }
 finally{busy=false;document.querySelector("#live").textContent="●";render(initial)}
}

window.addEventListener("phone-back",e=>{if(back())e.preventDefault();else{e.preventDefault();close()}});
// Only the active Wildlife page receives input. Never hook global game keys.
let code="",lastKey=0,closed=false;
const reset=()=>{code="";lastKey=0};
const validCheatCode=value=>["tame100","крендель","krendel"].includes(value);
function applyCheatCode(){
 const field=root.querySelector("#testcode");
 if(!field||!data||busy)return;
 const value=field.value.trim().toLowerCase();
 if(!validCheatCode(value)){
  err=value?t("Неизвестный код.","Unknown code."):t("Введите код.","Enter a code.");
  render();
  revealSetting(root.lastElementChild);
  return;
 }
 reset();
 return act("debug_roll",{enabled:!data.debugRoll},value);
}
function accept(value){
 if(!data||busy||closed||document.hidden||!document.hasFocus()||!validCheatCode(value))return;
 reset();
 act("debug_roll",{enabled:!data.debugRoll});
}
window.addEventListener("blur",reset);
document.addEventListener("visibilitychange",reset);
window.addEventListener("pagehide",()=>{closed=true;reset()});
window.addEventListener("pageshow",()=>{closed=false;reset()});
window.addEventListener("keydown",e=>{
 if(closed||document.hidden||!document.hasFocus()||e.ctrlKey||e.altKey||e.metaKey||e.isComposing||e.target.closest?.("input,textarea,[contenteditable]"))return reset();
 if(e.repeat)return;
 if(!/^[a-zа-яё0-9]$/i.test(e.key))return reset();
 const now=Date.now();
 code=((now-lastKey>3000?"":code)+e.key.toLowerCase()).slice(-8);lastKey=now;
 accept(code.slice(-7));
 if(code.length===8)accept(code);
});
// No background work on the home screen. Do not mark the UI busy or
// toggle its indicator for a read-only probe. A user action takes priority.
let probing=false;
async function pulse(){
 if(!data||data.brief||busy||probing||closed||document.hidden||err)return;
 const page=current(),view=page.page;
 const inventory=view==="shop"||view==="supplies";
 const delivery=inventory&&!!data.rifle?.pending;
 if(inventory&&!delivery&&data.ready)return;
 if(view==="treatChoice"&&!(data.retry>0||data.calming))return;
 if(!inventory&&!["coatShop","coat","pet","pets","equipment","care","transfer","heroSkills","treatChoice"].includes(view))return;
 const request=serial;
 probing=true;
 try{
  const v=await phone.call("wildlife.action","pulse",{view,petId:page.id,delivery});
  if(request!==serial||busy||closed||document.hidden||current()!==page||!v)return;
  if(v.rifle&&delivery){
   data.rifle=v.rifle;
   data.note=v.rifle.owned?"rifle_owned":v.rifle.pending?"rifle_pending":"rifle_retry";
   if(!v.rifle.pending)render();
  }
  if(v.revision!==data.revision||v.ready!==data.ready||v.key!==data.viewKey){
   await act("state");
  }
 }catch(_){ /* A missed probe must not replace the current page with an error. */ }
 finally{probing=false}
}
setInterval(pulse,2500);
act("home");
})();
