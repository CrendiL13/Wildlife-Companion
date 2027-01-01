(()=>{"use strict";
const root=document.querySelector("#screen");
let data=null, busy=false, err="", stack=[{page:"home"}], serial=0, lang="en";
const session=Date.now().toString(36)+Math.random().toString(36).slice(2,8);
const languages={en:"English",ru:"Русский",fr:"Français",zh:"简体中文"};
const translations={
 "Remove companion":["Retirer le compagnon","移除宠物"],
 "Remove this companion?":["Retirer ce compagnon ?","确定移除这只宠物吗？"],
 "This frees one slot. Training, equipment and coats will be lost permanently.":["Une place sera libérée. Les entraînements, l’équipement et les apparences seront définitivement perdus.","将腾出一个名额。训练进度、装备和外观将永久丢失。"],
 "Keep companion":["Garder le compagnon","保留宠物"],
 "Yes, remove":["Oui, retirer","确认移除"],
 "Companion removed. Slot available.":["Compagnon retiré. Une place est libre.","宠物已移除，已腾出一个名额。"],
 "Wait for the companion to finish its action.":["Attends la fin de l’action du compagnon.","请等待宠物完成当前动作。"],
"Chicken":["Poule", "鸡"],
"Turtle":["Tortue aquatique", "水龟"],
"Tortoise":["Tortue terrestre", "陆龟"],
"Snake":["Serpent", "蛇"],
"Monitor":["Varan", "巨蜥"],
"Iguana":["Iguane", "鬣蜥"],
"Crocodile":["Crocodile", "鳄鱼"],
"Caiman":["Caïman", "凯门鳄"],
"Whale":["Baleine", "鲸"],
"Tiger":["Tigre", "老虎"],
"Squirrel":["Écureuil", "松鼠"],
"Skunk":["Mouffette", "臭鼬"],
"Sheep":["Mouton", "绵羊"],
"Rat":["Rat", "大鼠"],
"Pig":["Cochon", "猪"],
"Otter":["Loutre", "水獭"],
"Opossum":["Opossum", "负鼠"],
"Nutria":["Ragondin", "海狸鼠"],
"Muskrat":["Rat musqué", "麝鼠"],
"Mouse":["Souris", "小鼠"],
"Monkey":["Singe", "猴子"],
"Manatee":["Lamantin", "海牛"],
"Macaque":["Macaque", "猕猴"],
"Horse":["Cheval", "马"],
"Goat":["Chèvre", "山羊"],
"Dolphin":["Dauphin", "海豚"],
"Chimpanzee":["Chimpanzé", "黑猩猩"],
"Cattle":["Bovin", "牛"],
"Bobcat":["Lynx roux", "短尾猫"],
"Bear":["Ours", "熊"],
"Bat":["Chauve-souris", "蝙蝠"],
"Armadillo":["Tatou", "犰狳"],
"Fly":["Mouche", "苍蝇"],
"Tarantula":["Mygale", "捕鸟蛛"],
"Lobster":["Homard", "龙虾"],
"Crawfish":["Écrevisse", "小龙虾"],
"Crab":["Crabe", "螃蟹"],
"Toad":["Crapaud", "蟾蜍"],
"Frog":["Grenouille", "青蛙"],
"Cat":["Chat", "猫"],
"Dog":["Chien", "狗"],
"Rabbit":["Lapin", "兔子"],
"Raccoon":["Raton laveur", "浣熊"],
"Fox":["Renard", "狐狸"],
"Deer":["Cerf", "鹿"],
"Boar":["Sanglier", "野猪"],
"Coyote":["Coyote", "郊狼"],
"Cougar":["Puma", "美洲狮"],
"Alligator":["Alligator", "短吻鳄"],
"Basic treat":["Friandise ordinaire", "普通零食"],
"Premium treat":["Friandise premium", "高级零食"],
"VIP treat":["Friandise VIP", "VIP 零食"],
"Care kit":["Kit de soins", "护理包"],
"Damage":["Dégâts", "伤害"],
"Speed":["Vitesse", "速度"],
"Max HP":["PV max.", "生命值上限"],
"Calm":["Calme", "沉稳"],
"Curious":["Curieux", "好奇"],
"Loyal":["Fidèle", "忠诚"],
"Shy":["Timide", "胆小"],
"Home":["À la maison", "在家"],
"On the way":["En route", "赶来中"],
"Active":["Actif", "已出动"],
"Waiting":["En attente", "原地等待"],
"Checking…":["Vérification…", "检查中…"],
"Returning":["Retour", "回家中"],
"Cleanup":["Retrait en cours", "清理中"],
"Failed":["Échec", "失败"],
"Animal calming down…":["L’animal se calme…", "动物正在平静下来…"],
"Animal did not settle. Try again.":["L’animal reste agité. Réessayez.", "动物仍然很警惕，请重试。"],
"Animal state unavailable.":["État de l’animal indisponible.", "无法获取动物状态。"],
"This animal is dead.":["Cet animal est mort.", "这只动物已死亡。"],
"Pet saved. Game scripts may interrupt following.":["Compagnon enregistré. Un script peut interrompre le suivi.", "宠物已保存。游戏脚本可能会中断跟随。"],
"Companion home":["Compagnon à la maison", "宠物已回家"],
"Companion is coming":["Le compagnon arrive", "宠物正在赶来"],
"Unload first":["Déchargez d’abord", "请先卸下物品"],
"Aquatic companion unloaded":["Compagnon aquatique déchargé", "水生宠物已卸载"],
"Companion over 100 m away":["Compagnon à plus de 100 m", "宠物在 100 米以外"],
"Recall unavailable":["Rappel indisponible", "无法召回"],
"Stop the car and exit together.":["Arrêtez le véhicule et sortez ensemble.", "请停车并一起下车。"],
"Move within 3 m.":["Approchez à moins de 3 m.", "请靠近至 3 米内。"],
"Animal released.":["Animal relâché.", "已放生。"],
"Put this bag down near your pet within 60 seconds.":["Déposez le sac près du compagnon sous 60 secondes.", "请在 60 秒内将背包放在宠物旁边。"],
"Bag attached. Unload before leaving.":["Sac attaché. Déchargez-le avant de partir.", "已挂上背包，离开前请卸下。"],
"Bag detached. Pick it up in game.":["Sac détaché. Ramassez-le.", "背包已卸下，请拾取。"],
"Wear a duffle bag on your back.":["Portez un sac de sport sur le dos.", "请先背上旅行包。"],
"Spine attachment unavailable.":["Fixation au dos indisponible.", "无法固定在背部。"],
"Could not verify the bag or inventory.":["Impossible de vérifier le sac ou l’inventaire.", "无法检查背包或物品栏。"],
"Bag in use, protected or too far away.":["Sac utilisé, protégé ou trop loin.", "背包正在使用、受保护或距离太远。"],
"That treat is out of stock.":["Cette friandise est épuisée.", "这种零食已用完。"],
"A Premium or VIP treat is required.":["Friandise premium ou VIP requise.", "需要高级或 VIP 零食。"],
"A VIP treat is required.":["Friandise VIP requise.", "需要 VIP 零食。"],
"Bring the bag within 3 m of your companion.":["Approchez le sac à moins de 3 m du compagnon.", "请把背包带到宠物 3 米内。"],
"Done":["Terminé", "完成"],
"Choose a taming method.":["Choisissez une méthode d’apprivoisement.", "请选择驯服方式。"],
"New companion!":["Nouveau compagnon !", "获得新伙伴！"],
"The animal is still wary.":["L’animal reste méfiant.", "动物仍有戒心。"],
"Game refused taming.":["Le jeu a refusé l’apprivoisement.", "游戏拒绝了驯服请求。"],
"Approach a visible ambient animal and scan again.":["Approchez un animal visible et relancez la recherche.", "请靠近视野中的野生动物后重新搜索。"],
"World not ready or native API missing.":["Monde en chargement ou API absente.", "世界尚未加载完毕或缺少原生接口。"],
"Scan API unavailable.":["Recherche indisponible.", "搜索接口不可用。"],
"Predator locked pending AI validation.":["Prédateur verrouillé en attendant la validation de son IA.", "正在验证 AI，捕食者暂未解锁。"],
"Already your pet.":["Déjà apprivoisé.", "已经是你的宠物了。"],
"Active companion limit.":["Limite de compagnons actifs atteinte.", "出动宠物数量已达上限。"],
"Pet limit.":["Limite de compagnons atteinte.", "宠物数量已达上限。"],
"Already active or pending.":["Déjà actif ou en attente.", "已经出动或正在等待。"],
"Model not validated by game.":["Modèle non validé par le jeu.", "游戏未确认该模型。"],
"Tame a nearby animal first.":["Apprivoisez d’abord un animal proche.", "请先驯服附近的动物。"],
"Removal unconfirmed; retrying.":["Retrait à confirmer. Nouvel essai en cours.", "移除尚未确认，正在重试。"],
"Wait until the mission or cutscene ends.":["Attendez la fin de la mission ou de la cinématique.", "请等待任务或过场动画结束。"],
"Game wallet unavailable.":["Portefeuille indisponible.", "无法访问游戏钱包。"],
"Insufficient funds.":["Fonds insuffisants.", "余额不足。"],
"Payment uncertain. Purchases locked; see README.":["Paiement incertain. Achats bloqués. Consultez le README.", "付款状态不明，购买已锁定。请查看 README。"],
"Save failed.":["Échec de la sauvegarde.", "保存失败。"],
"Wait a moment.":["Patientez un instant.", "请稍候。"],
"Supply unavailable.":["Article indisponible.", "物品不可用。"],
"No space or item.":["Place ou objet manquant.", "空间不足或缺少物品。"],
"Maximum level.":["Niveau maximum.", "已达最高等级。"],
"Action unavailable.":["Action indisponible.", "此操作暂不可用。"],
"Invalid action.":["Action invalide.", "无效操作。"],
"State changed. Try again.":["État modifié. Réessayez.", "状态已更改，请重试。"],
"Error; see vise.log.":["Erreur. Consultez vise.log.", "发生错误，请查看 vise.log。"],
"Contents unavailable. You still have the bag.":["Contenu inaccessible. Vous avez toujours le sac.", "无法查看内容，背包仍在你身上。"],
"Bag attached. Contents unverified.":["Sac attaché. Contenu non vérifié.", "背包已挂好，内容尚未确认。"],
"Pick up the bag and check its contents.":["Ramassez le sac et vérifiez son contenu.", "请拾取背包并检查内容。"],
"Close the phone and drop the bag beside the pet. Wait for confirmation.":["Fermez le téléphone et déposez le sac près du compagnon. Attendez la confirmation.", "请关闭手机，把背包放在宠物旁边并等待确认。"],
"Transfer cancelled. Check your bag.":["Transfert annulé. Vérifiez le sac.", "已取消转移，请检查背包。"],
"Wait until combat ends.":["Attendez la fin du combat.", "请等战斗结束。"],
"Waiting here while loaded.":["Attend ici tant que la zone reste chargée.", "区域加载期间会在此等候。"],
"Checking behavior. Keep your distance.":["Vérification du comportement. Gardez vos distances.", "正在检查行为，请保持距离。"],
"Recall failed. Keep your distance.":["Échec du rappel. Gardez vos distances.", "召回失败，请保持距离。"],
"♥ A quiet moment together. Bond increased.":["♥ Un moment de calme. Lien renforcé.", "♥ 共享宁静时光，亲密度提升。"],
"♥ Getting to know each other. Bond increased.":["♥ Vous faites connaissance. Lien renforcé.", "♥ 渐渐熟悉彼此，亲密度提升。"],
"♥ Together again! Bond increased.":["♥ De nouveau ensemble ! Lien renforcé.", "♥ 又见面了！亲密度提升。"],
"♥ Patience pays off. Bond increased.":["♥ Votre patience paie. Lien renforcé.", "♥ 耐心有了回报，亲密度提升。"],
"Your pet must be nearby, visible and out of combat.":["Le compagnon doit être proche, visible et hors combat.", "宠物必须在附近、可见且未处于战斗中。"],
"Move within 2 m.":["Approchez à moins de 2 m.", "请靠近至 2 米内。"],
"Choose Follow on the G wheel first.":["Choisissez d’abord Suivre dans la roue G.", "请先在 G 轮盘中选择跟随。"],
"Move within 8 m to start.":["Approchez à moins de 8 m pour commencer.", "靠近至 8 米内即可开始。"],
"Close the phone and walk 30 m together in 2 minutes.":["Fermez le téléphone et parcourez ensemble 30 m en 2 min.", "关闭手机，在 2 分钟内一起步行 30 米。"],
"Walk stopped. You can try again.":["Promenade interrompue. Réessayez.", "散步已中断，可以重试。"],
"Walk complete. Bond increased.":["Promenade terminée. Lien renforcé.", "散步结束，亲密度提升。"],
"No alternative found. Move near another animal of the same model.":["Aucune variante trouvée. Approchez un animal du même modèle.", "未找到其他外观，请靠近相同模型的动物。"],
"Summon the pet and save its current coat first.":["Appelez le compagnon et enregistrez son apparence actuelle.", "请先召唤宠物并保存当前外观。"],
"Search complete.":["Recherche terminée.", "搜索完成。"],
"Looking for in-game coats…":["Recherche des apparences…", "正在搜索游戏内外观…"],
"Coat purchased and saved.":["Apparence achetée et enregistrée.", "外观已购买并保存。"],
"Preview for 60 seconds.":["Essai de 60 secondes.", "试用 60 秒。"],
"Preview the coat and wait for confirmation first.":["Essayez l’apparence et attendez la confirmation.", "请先试用并等待确认。"],
"New look available under Change coat.":["Nouvelle variante dans Changer d’apparence.", "可在“更换外观”中查看新外观。"],
"Selection saved. Check coat status.":["Choix enregistré. Vérifiez l’apparence.", "选择已保存，请检查外观状态。"],
"Checking pet. Retry in 2 s.":["Vérification du compagnon. Réessayez dans 2 s.", "正在检查宠物，2 秒后重试。"],
"Cannot verify contents. Bag was not attached.":["Contenu invérifiable. Sac non attaché.", "无法核实内容，未挂上背包。"],
"Waiting for spawn before cancellation.":["Annulation en attente de l’apparition.", "等待动物出现后取消。"],
"Animal found, but protected by a game script. Try another.":["Animal protégé par un script. Essayez avec un autre.", "该动物受游戏脚本保护，请尝试其他动物。"],
"Animal found, but the engine did not confirm visibility.":["Animal trouvé, visibilité non confirmée.", "已找到动物，但游戏未确认其可见性。"],
"Animal outside range. Move closer.":["Animal hors de portée. Approchez.", "动物太远，请靠近。"],
"Animal found; its model is not supported yet.":["Modèle de cet animal non pris en charge.", "暂不支持该动物模型。"],
"Special ":["Spécial ", "特殊 "],
"Character skills":["Compétences du personnage", "角色技能"],
"Waiting for character…":["En attente du personnage…", "等待角色加载…"],
"XP":["XP", "经验"],
"Taming mastery":["Maîtrise du dressage", "驯服技巧"],
"Taming chance +":["Chance de réussite +", "驯服成功率 +"],
" pp (95% cap). Success +25 XP, failure +5.":[" points (max. 95 %). Réussite +25 XP, échec +5.", " 个百分点（上限 95%）。成功 +25 经验，失败 +5。"],
"Pack leader":["Chef de meute", "兽群领袖"],
"Companion limit ":["Compagnons actifs max. ", "出动上限 "],
". Every 3 minutes earn 5 XP per companion, up to 15. Higher levels refresh following faster.":[". Toutes les 3 min, gagnez 5 XP par compagnon (15 max.). Le suivi est plus réactif aux niveaux supérieurs.", "。每 3 分钟每只宠物提供 5 经验，最多 15。等级越高，跟随反应越快。"],
"Pet favorite":["Ami des animaux", "动物之友"],
"Bond gain +":["Gain de lien +", "亲密度增幅 +"],
"%, home decay −":[" %, perte à la maison −", "%，在家衰减 −"],
"Attention +5 XP. Walk, training or care kit +10. At level 1 pets at home lose 1 point per 30 minutes of play.":["Attention +5 XP. Promenade, entraînement ou kit +10. Au niveau 1, le lien baisse de 1 point toutes les 30 min de jeu à la maison.", "互动 +5 经验。散步、训练或护理包 +10。1 级时，在家的宠物每 30 分钟游戏时间减少 1 点亲密度。"],
"Rank ":["Rang ", "等级 "],
"Previous":["Précédent", "上一页"],
"Next":["Suivant", "下一页"],
"YOUR WILDLIFE":["VOS COMPAGNONS", "你的动物伙伴"],
"Every trail is better together.":["À deux, chaque sentier est plus beau.", "有你相伴，旅途更精彩。"],
"Found a bug or have a question? Leave a comment. We try to reply to everyone.":["Un bug ou une question ? Laissez un commentaire. Nous essayons de répondre à tout le monde.", "发现问题或有疑问？欢迎留言，我们会尽量回复每一条评论。"],
"Cash ":["Espèces ", "现金 "],
"Total":["Total", "总计"],
"pets":["compagnons", "只宠物"],
"out":["dehors", "只在外"],
"My companions":["Mes compagnons", "我的宠物"],
"Care and training":["Soins et entraînement", "护理与训练"],
"Choose treat":["Choix de la friandise", "选择零食"],
"Priority for Ctrl+T":["Priorité pour Ctrl+T", "Ctrl+T 优先使用"],
"Animal catalog":["Catalogue des animaux", "动物图鉴"],
"Shop":["Boutique", "商店"],
"Rifle, treats and care":["Carabine, friandises et soins", "步枪、零食和护理用品"],
"Inventory":["Inventaire", "物品栏"],
"Settings":["Paramètres", "设置"],
"Each animal has its own story.":["Chaque animal a son histoire.", "每只动物都有自己的故事。"],
"No companions yet":["Aucun compagnon", "暂无宠物"],
"Find an animal in the world.":["Trouvez un animal dans le monde.", "去探索世界，寻找动物吧。"],
"Find animal":["Chercher un animal", "寻找动物"],
" s":[" s", " 秒"],
"Together":["Ensemble", "陪伴"],
"Give attention":["Donner de l’attention", "互动"],
"Within 2 m · no animation":["À moins de 2 m · sans animation", "2 米内 · 无动画"],
"Stop walk":["Arrêter la promenade", "停止散步"],
"m":["m", "米"],
"Keep within 8 m":["Restez à moins de 8 m", "保持在 8 米以内"],
"Walk together":["Se promener", "一起散步"],
"Follow · 30 m in 2 min · within 8 m":["Suivre · 30 m en 2 min · à moins de 8 m", "跟随 · 2 分钟内走 30 米 · 间距不超过 8 米"],
"Maximum bond":["Lien maximum", "亲密度已满"],
"Checking attachment…":["Vérification de la fixation…", "正在检查固定状态…"],
"Riding at a passenger seat":["Sur un siège passager", "正在乘坐乘客座位"],
"Riding in an open pickup bed":["Dans la benne du pick-up", "正在皮卡车斗中"],
"Riding in hidden mode":["Transport masqué", "乘车时隐藏"],
"Being carried":["Dans les bras", "抱在怀中"],
"Putting the pet down…":["Retour au sol…", "正在放下宠物…"],
"Pet is being carried":["Compagnon dans les bras", "已抱起宠物"],
"Pet is back on the ground":["Compagnon au sol", "宠物已回到地面"],
"Approach within 2.5 m on foot. Carry one pet at a time.":["Approchez à pied à moins de 2,5 m. Un seul compagnon à la fois.", "请步行靠近至 2.5 米内，一次只能抱一只。"],
"Could not pick up the pet. Make sure it is free and nearby.":["Impossible de le prendre. Il doit être libre et proche.", "抱起失败，请确保宠物在附近且空闲。"],
"The pet is already on the ground.":["Le compagnon est déjà au sol.", "宠物已在地面上。"],
"Put the pet down first.":["Reposez d’abord le compagnon.", "请先放下宠物。"],
"Park a supported pickup and stand in the center of the open bed.":["Garez un pick-up compatible et placez-vous au centre de la benne.", "停好支持的皮卡，站在敞开车斗的中央。"],
"Bed position recorded for this pickup.":["Position enregistrée pour ce pick-up.", "已记录这辆皮卡的车斗位置。"],
"No saved coat yet":["Aucune apparence enregistrée", "尚未保存外观"],
"Coat data matches":["Apparence confirmée", "外观已确认"],
"Checking coat…":["Vérification de l’apparence…", "检查外观中…"],
"Coat unavailable":["Apparence indisponible", "外观不可用"],
"Coat not verified":["Apparence non confirmée", "外观未确认"],
"Check interrupted":["Vérification interrompue", "检查已中断"],
"Saved in profile":["Enregistrée dans le profil", "已保存至档案"],
"Change coat":["Changer d’apparence", "更换外观"],
"Refresh":["Actualiser", "刷新"],
"No new variants yet. Searches can return known coats.":["Aucune nouveauté. La recherche peut proposer des variantes connues.", "暂无新外观，搜索可能会返回已有的外观。"],
"Cancel preview":["Annuler l’essai", "取消试用"],
"Searching…":["Recherche…", "搜索中…"],
"Find variants":["Chercher des variantes", "查找外观"],
"Summon your pet":["Appelez votre compagnon", "请召唤宠物"],
"Search nearby water":["Chercher dans l’eau à proximité", "搜索附近水域"],
"Free · variants may repeat":["Gratuit · doublons possibles", "免费 · 可能重复"],
"Original coat":["Apparence d’origine", "原始外观"],
"Coat #":["Apparence n° ", "外观编号 "],
"Equipped":["Équipée", "使用中"],
"Equip for free":["Appliquer gratuitement", "免费使用"],
"Buy this coat":["Acheter cette apparence", "购买此外观"],
"Preview for 60 seconds":["Essayer pendant 60 s", "试用 60 秒"],
"Coat":["Apparence", "外观"],
"Save current coat":["Enregistrer l’apparence actuelle", "保存当前外观"],
"For a summoned pet":["Pour un compagnon invoqué", "适用于已召唤的宠物"],
"At taming or first save":["À l’apprivoisement ou au premier enregistrement", "驯服时或首次保存时的外观"],
"Preview and collection":["Essai et collection", "试用与收藏"],
"Other appearance details may change with the coat.":["D’autres détails peuvent changer avec l’apparence.", "其他外观细节也可能随之变化。"],
"Pet not found":["Compagnon introuvable", "未找到宠物"],
"Pet attached. Pose unavailable for this skeleton or VISE build.":["Compagnon installé. Pose incompatible avec ce squelette ou cette version de VISE.", "宠物已就位。此骨骼或 VISE 版本不支持该姿势。"],
"G + 9 · Pick up / Put down":["G + 9 · Prendre / Reposer", "G + 9 · 抱起 / 放下"],
"Waiting in place. Group and combat are monitored while loaded.":["Attend sur place. Groupe et combat surveillés dans la zone chargée.", "原地等待。加载期间会监测队伍和战斗状态。"],
"Aquatic species. Only the original nearby animal can be recalled. No land spawn.":["Espèce aquatique. Seul l’animal d’origine à proximité peut être rappelé. Aucune apparition à terre.", "水生动物只能召回附近的原始个体，无法在陆地生成。"],
"Script-controlled animal. Follow, wait and send home are available.":["Animal géré par le jeu. Suivre, attendre et rentrer restent disponibles.", "该动物由游戏脚本控制，可跟随、等待或回家。"],
"Bond":["Lien", "亲密度"],
"Health, %":["Santé (%)", "生命值 (%)"],
"Training":["Entraînement", "训练"],
"Equipment":["Équipement", "装备"],
"Care & vet":["Soins et vétérinaire", "护理与兽医"],
"Rename":["Renommer", "改名"],
"Choose which treat to use first. Approach an animal and press Ctrl+T.":["Choisissez la friandise prioritaire. Approchez un animal et appuyez sur Ctrl+T.", "选择优先使用的零食，靠近动物后按 Ctrl+T。"],
"Use order":["Ordre de priorité", "使用顺序"],
"Empty stocks and treats that the animal cannot eat are skipped.":["Les friandises épuisées ou incompatibles sont ignorées.", "自动跳过已用完或不适合该动物的零食。"],
"Animals":["Animaux", "动物"],
"Carry two bags":["Porter deux sacs", "携带两个背包"],
"Carry one bag":["Porter un sac", "携带一个背包"],
"Chance ×":["Chances ×", "成功率 ×"],
" · In stock: ":[" · En stock : ", " · 库存："],
"Rifle unavailable. Check VISE and enter free roam.":["Carabine indisponible. Vérifiez VISE et passez en mode libre.", "步枪不可用，请检查 VISE 并进入自由探索模式。"],
"Checking delivery to game inventory…":["Livraison dans l’inventaire en cours…", "正在确认物品是否已送达…"],
"Purchase saved. Make room and claim again at no charge.":["Achat enregistré. Libérez de la place et récupérez l’article gratuitement.", "购买已保存，请腾出空间后免费领取。"],
"Rifle in game inventory.":["Carabine dans l’inventaire du jeu.", "步枪已放入游戏物品栏。"],
"Owned":["Acquis", "已拥有"],
"Pending…":["En attente…", "等待中…"],
"Claim":["Récupérer", "领取"],
"Game inventory · RMB + LMB · animals only":["Inventaire du jeu · clic droit + gauche · animaux uniquement", "游戏物品栏 · 鼠标右键 + 左键 · 仅限动物"],
"Paid · claim at no charge":["Payé · retrait gratuit", "已付款 · 免费领取"],
"Tranquilizer rifle · animals only · current character":["Carabine anesthésiante · animaux uniquement · personnage actuel", "麻醉步枪 · 仅限动物 · 当前角色"],
"Tranquilizer darts":["Fléchettes anesthésiantes", "麻醉镖"],
"In stock · ":["En stock · ", "库存 · "],
"Wildlife shop":["Boutique Wildlife", "Wildlife 商店"],
"Treats and care":["Friandises et soins", "零食与护理用品"],
"Wildlife supplies":["Réserves Wildlife", "Wildlife 物资"],
"No supplies":["Réserves vides", "暂无物资"],
"20 base damage per bite, plus 5 per level.":["20 dégâts par morsure, +5 par niveau.", "每次咬击基础伤害 20，每级增加 5。"],
"+10% follow and pursuit speed per level.":["+10 % de vitesse de suivi et de poursuite par niveau.", "每级增加 10% 跟随和追击速度。"],
"+10% max HP per level. Keeps current health percentage.":["+10 % de PV max. par niveau. Pourcentage de santé conservé.", "每级提升 10% 生命值上限，保留当前生命值比例。"],
"Level ":["Niveau ", "等级 "],
"Up to 2 game bags":["Jusqu’à 2 sacs", "最多两个背包"],
"1 game bag":["1 sac", "一个背包"],
"G + 7 fetch, G + 8 return":["G + 7 ramasser, G + 8 rendre", "G + 7 拾取，G + 8 归还"],
"Retrieve supplies":["Récupérer les réserves", "取回物资"],
"Stock collar unavailable. ":["Collier du jeu indisponible. ", "游戏原生项圈不可用。"],
"Purchase retained.":["Achat conservé.", "购买记录已保留。"],
"Capacity ":["Capacité ", "容量 "],
"Supply pouch":["Sacoche", "物资袋"],
"Store care kit":["Ranger un kit de soins", "存放护理包"],
"With companion":["Chez le compagnon", "宠物携带中"],
"Return 1 to Wildlife supplies":["Renvoyer 1 unité dans les réserves", "将 1 件物品放回 Wildlife 物资库"],
"Health & care":["Santé et soins", "健康与护理"],
"Every 25 bond points restore 1% health per 3 minutes out of combat.":["Chaque tranche de 25 points de lien rend 1 % de santé toutes les 3 min hors combat.", "非战斗时，每 25 点亲密度可每 3 分钟恢复 1% 生命值。"],
"Vet visit":["Consultation vétérinaire", "看兽医"],
"New name":["Nouveau nom", "新名字"],
"Name":["Nom", "名字"],
"Save":["Enregistrer", "保存"],
"Light blue":["Bleu clair", "浅蓝色"],
"Red":["Rouge", "红色"],
"Yellow":["Jaune", "黄色"],
"White":["Blanc", "白色"],
"Purple":["Violet", "紫色"],
"Name color":["Couleur des noms", "名字颜色"],
"Marker color":["Couleur des repères", "标记颜色"],
"Above pets and on the map":["Au-dessus des animaux et sur la carte", "宠物头顶和地图上"],
"On":["Activé", "开"],
"Off":["Désactivé", "关"],
"Language":["Langue", "语言"],
"Pet name tags":["Noms des compagnons", "宠物名字"],
"Name font":["Police des noms", "名字字体"],
"Regular":["Normale", "常规"],
"Bold":["Gras", "粗体"],
"Map markers":["Repères sur la carte", "地图标记"],
"Dots above pets":["Points au-dessus des animaux", "宠物头顶圆点"],
"Attention and walks":["Attention et promenades", "互动与散步"],
"Dogs, cats, pigs · no animation":["Chiens, chats, cochons · sans animation", "狗、猫、猪 · 无动画"],
"Mark pickup bed":["Marquer la benne", "标记皮卡车斗"],
"Stand in the center of the parked pickup bed":["Placez-vous au centre de la benne du pick-up garé", "请站在停稳的皮卡车斗中央"],
"Predators":["Prédateurs", "捕食者"],
"Total spent: ":["Total dépensé : ", "总花费："],
"Version 1.1.1":["Version 1.1.1", "版本 1.1.1"],
"Code":["Code", "代码"],
"Apply code":["Valider le code", "确认代码"],
"Experimental mode":["Mode expérimental", "实验模式"],
"Even with group and visibility checks, the game may leave predators hostile. Use a test save.":["Les prédateurs peuvent rester hostiles malgré les vérifications. Utilisez une sauvegarde de test.", "即使已检查队伍和可见性，捕食者仍可能有敌意。请使用测试存档。"],
"Disable test":["Désactiver le test", "关闭测试"],
"I understand. Enable test":["Compris, activer le test", "已了解，开启测试"],
"Connecting…":["Connexion…", "连接中…"],
"Backend unavailable":["Service indisponible", "后台服务不可用"],
"Retry":["Réessayer", "重试"],
"Back":["Retour", "返回"],
"TAMING 100%":["APPRIVOISEMENT 100 %", "驯服率 100%"],
"Cheat enabled · 100% taming":["Code activé · Réussite à 100 %", "代码已开启 · 驯服率 100%"],
"Cheat disabled · Normal odds":["Code désactivé · Chances normales", "代码已关闭 · 正常概率"],
"phone-kit required":["Phone-kit requis", "需要 Phone-kit"],
"Invalid backend response":["Réponse invalide du service", "后台响应无效"],
"The game did not confirm the code.":["Le jeu n’a pas confirmé le code.", "游戏未确认代码。"],
"Wildlife 1.1.1 timed out. Check vise.log and scripts/wildlife_companion.luau.":["Wildlife 1.1.1 ne répond pas. Vérifiez vise.log et scripts/wildlife_companion.luau.", "Wildlife 1.1.1 响应超时，请检查 vise.log 和 scripts/wildlife_companion.luau。"],
"Unknown code.":["Code inconnu.", "未知代码。"],
"Enter a code.":["Saisissez un code.", "请输入代码。"]
};
function t(ru,en){
 if(lang==="ru")return ru;
 if(lang==="en")return en;
 return translations[en]?.[lang==="fr"?0:1]??en;
}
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
const msgs={pet_removed:["Питомец удалён. Место свободно.","Companion removed. Slot available."],pet_busy:["Подожди, пока питомец закончит действие.","Wait for the companion to finish its action."],calming:["Животное успокаивается…","Animal calming down…"],calm_failed:["Животное не успокоилось. Повтори попытку.","Animal did not settle. Try again."],combat_unknown:["Игра не вернула состояние животного.","Animal state unavailable."],animal_dead:["Животное погибло.","This animal is dead."],tamed_managed:["Питомец сохранён. Сценарий игры может прервать следование.","Pet saved. Game scripts may interrupt following."],sent_home:["Питомец дома","Companion home"],called:["Питомец идёт к тебе","Companion is coming"],unload_first:["Сначала сними сумку","Unload first"],water_only:["Водный питомец вне зоны загрузки","Aquatic companion unloaded"],too_far:["Питомец дальше 100 м","Companion over 100 m away"],spawn_unavailable:["Вызов сейчас недоступен","Recall unavailable"],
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
const label=k=>typeof k==="string"&&k.startsWith("spec:")?t("Спец. ","Special ")+label(k.slice(5)):labels[k]?t(...labels[k]):String(k??"");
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
 if(data?.journal)return '<div class="status bad">'+esc(t(...msgs.payment_locked))+'</div>';
 if(data?.note&&msgs[data.note])return '<div class="status">'+esc(t(...msgs[data.note]))+'</div>';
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
function pets(){return (data.note==="pet_removed"?status():"")+heading(t("Моя стая","My companions"),t("Каждый питомец — отдельная история.","Each animal has its own story."))+(data.pets.length?data.pets.map(p=>button(p.name,()=>push("pet",p.id),{icon:symbol(p.species),sub:label(p.species)+" · "+label(p.state)})).join(""):'<div class="empty"><div class="big">♡</div><strong>'+t("Пока никого","No companions yet")+'</strong><p>'+t("Найди животное в мире.","Find an animal in the world.")+'</p></div>'+button(t("Искать животное","Find animal"),()=>push("tame"),{icon:"◎"}))}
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
 '<p style="overflow-wrap:anywhere">'+esc(p.model)+" · "+esc(p.modelHash||"")+'</p>'+
 button(t("Удалить питомца","Remove companion"),()=>push("removePet",p.id),{cls:"row removePet",icon:"×"});
}
function removePet(p){
 return heading(t("Удалить этого питомца?","Remove this companion?"),p.name+" · "+label(p.species)+" #"+p.id)+
 "<p>"+esc(t("Освободится одно место. Тренировки, экипировка и окрасы этого питомца будут потеряны навсегда.","This frees one slot. Training, equipment and coats will be lost permanently."))+"</p>"+
 status()+button(t("Оставить питомца","Keep companion"),back,{right:""})+
 button(t("Да, удалить","Yes, remove"),()=>act("remove_pet",{id:p.id,name:p.name,model:p.model,confirmed:true}),{cls:"row removePet",right:""});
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
  :r.pending?t(...msgs.rifle_pending)
  :!r.available||!data.ready?t(...msgs.rifle_offline)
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
function settings(){return heading(t("Настройки","Settings"))+button(t("Язык","Language"),()=>push("language"),{icon:"◎",right:languages[lang]})+button(t("Имена над питомцами","Pet name tags"),()=>act("names_toggle",{enabled:data.showNames===false}),{right:data.showNames===false?t("Выкл.","Off"):t("Вкл.","On")})+
 button(t("Шрифт имён","Name font"),()=>act("name_font",{enabled:data.boldNames===false}),{right:data.boldNames===false?t("Обычный","Regular"):t("Жирный","Bold")})+
 markerToggle("showMapDots",t("Метки на карте","Map markers"))+
 markerToggle("showWorldDots",t("Кружки над питомцами","Dots above pets"))+
 ["nameColor","dotColor"].map(field=>button(colorTitle(field),()=>push("colorPicker",field),{icon:"●",right:colorName(data[field]),cls:"row tint-"+(data[field]||"blue")})).join("")+button(t("Обновить данные","Refresh"),()=>act("state"),{icon:"↻"})+button(t("Внимание и прогулка","Attention and walks"),()=>act("social_toggle",{enabled:data.socialEnabled===false}),{right:data.socialEnabled===false?t("Выкл.","Off"):t("Вкл.","On"),sub:t("Собаки, кошки, свиньи · без анимации","Dogs, cats, pigs · no animation")})+button(t("Отметить точку в кузове","Mark pickup bed"),()=>act("calibrate_bed"),{sub:t("Встань по центру кузова припаркованного пикапа","Stand in the center of the parked pickup bed")})+button(t("Хищники","Predators"),()=>push("predators"),{icon:"!",right:data.predatorTest?t("Вкл.","On"):t("Выкл.","Off")})+'<div class="status">'+t("Потрачено: ","Total spent: ")+money(data.spent)+'</div><p>'+t("Версия 1.1.1","Version 1.1.1")+'</p>'+cheatControls()}
function cheatControls(){
 const placeholder=t("Код","Code");
 return '<input id="testcode" class="field" autocomplete="off" spellcheck="false" maxlength="8" aria-label="'+placeholder+'" placeholder="'+placeholder+'">'+
 button(t("Применить код","Apply code"),applyCheatCode,{right:""})+status();
}
function language(){
 return heading(t("Язык","Language"))+
 Object.entries(languages).map(([code,title])=>button(title,()=>act("language",{lang:code}),{right:lang===code?"✓":"",disabled:lang===code})).join("")+status();
}
function predators(){return heading(t("Экспериментальный режим","Experimental mode"),t("Даже с проверкой группы и видимости игра может оставить хищника агрессивным. Используй только тестовое сохранение.","Even with group and visibility checks, the game may leave predators hostile. Use a test save."))+button(data.predatorTest?t("Выключить тест","Disable test"):t("Я понимаю. Включить тест","I understand. Enable test"),()=>act("predators",{enabled:!data.predatorTest}),{icon:"!",right:data.predatorTest?t("Вкл.","On"):t("Выкл.","Off")})+status()}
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
 else{lang=data.lang||lang; const page=current().page,p=getPet();const pages={home,heroSkills,catalog,pets,pet:()=>pet(p),removePet:()=>p?removePet(p):pets(),coat:()=>p?coat(p):pets(),coatShop:()=>p?coatShop(p):pets(),treatChoice,shop,supplies,training:()=>p?training(p):pets(),equipment:()=>p?equipment(p):pets(),transfer:()=>p?transfer(p):pets(),care:()=>p?care(p):pets(),rename:()=>p?rename(p):pets(),settings,colorPicker,language,predators};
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
 document.documentElement.lang=lang==="zh"?"zh-CN":lang;
 const hint=document.getElementById("hint");
 if(hint)hint.textContent="▲ ▼ · A / "+({fr:"Entrée",zh:"回车",ru:"Enter",en:"Enter"}[lang])+" · B / "+t("Назад","Back");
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
   lang=languages[res.lang]?res.lang:"en";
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
  data=res; lang=languages[res.lang]?res.lang:"en";
  if(op==="remove_pet"&&!res.pets.some(p=>p.id===args.id)){
   stack=[{page:"home"},{page:"pets",offset:0}];
   render(true);
  }
  if(op==="debug_roll"){
   if(res.debugRoll!==args.enabled)throw Error(t("Игра не подтвердила код.","The game did not confirm the code."));
   const field=root.querySelector("#testcode");
   if(field&&field.value.trim().toLowerCase()===submittedCode)field.value="";
   showCheatNotice(res.debugRoll);
  }
 }catch(e){
  err=String(e?.message||e);
  if(/no answer from the game|no script answered/i.test(err))err=t("Wildlife 1.1.1 не получил ответ. Проверь vise.log и файл scripts/wildlife_companion.luau.","Wildlife 1.1.1 timed out. Check vise.log and scripts/wildlife_companion.luau.");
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
