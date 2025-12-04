GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI = {
    ["complA"] = "Завершено достижение [",
    ["br2"] = "]",
    ["space"] = "   ",
    ["obt"] = "Получено ",
    ["points"] = " Очки",
    ["br1"] = "[",
    ["viewA"] = "Достижения",
    ["viewR"] = "Награды",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "Завершено: ",
    ["obta"] = "Получено：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "Конь:",
    ["sbish"] = "Слон:",
    ["srook"] = "Ладья:",
    ["twin1"] = "Retinazor:",
    ["twin2"] = "Spazmatism:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "Лось/Гусь:",
    ["season2"] = "Муравьиный лев:",
    ["season3"] = "Барсук-медведь:",
    ["season4"] = "Циклоп-олень:",
    ["mutated1"] = "Varg:",
    ["mutated2"] = "Bearger:",
    ["mutated3"] = "Deerclops:",
    ["set"] = "Настройки",
    ["zoomI"] = "Приблизить",
    ["zoomO"] = "Отдалить",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "Очки достижений",
    ["taskTitle"] = "Seasonal Tasks",
    ["levelTitle"] = "Уровень (v7.0.4)",
    ["achievementInfo"] = "All Achievement are achieavable with base game mechanic",
    ["perkInfo-attributes"] = "Boosts basic stats. Can be claimed multiple times, but cost increases with each claim.",
    ["perkInfo-abilities"] = "Grants powerful passive abilities. More expensive due to strong effects",
    ["perkInfo-expert"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-expert2"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-expert3"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-crafting"] = "Unlocks crafting recipes when claimed",
    ["perkInfo-single"] = "Provides a one-time instant effect. Can be claimed multiple times",
    ["perkInfo-global"] = "Affects the entire shard. Cannot be reset and only works in the shard it’s claimed in",
    ["taskInfo"] = "Seasonal task and the reward will be refreshed each time season changes.",
    ["close"] = "Закрыть",
    ["resetR"] = "Сбросить награды",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "Сбросить",
    ["resetinfo"] = "Сброс заберет все улучшения и "..math.ceil(reset_refund_percentage*100).."% очков. Ты так же получишь штраф здоровья.",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "Еда",
    ["life"] = "Жизнь",
    ["hurt"] = "Hurt",
    ["work"] = "Работа",
    ["have"] = "Имеется",
    ["stat"] = "Stat",
    ["bond"] = "Нравится",
    ["talk"] = "Talk",
    ["vile"] = "Шалость",
    ["slay"] = "Убить",
    ["duel"] = "Охотится",
    ["boss"] = "Босс",
    ["misc"] = "Разное",
    ["mile"] = "Звезды",
    ["task"] = "Task",
    ["attributes"] = "Аттрибуты",
    ["abilities"] = "Способности",
    ["expert"] = "Навыки эксперта",
    ["expert2"] = "Навыки эксперта 2",
    ["expert3"] = "Навыки эксперта 3",
    ["crafting"] = "Производство",
    ["single"] = "Мгновенные",
    ["global"] = "Глобальные",
    ["attributelabels"] = "Голод:\nРассудок:\nЗдоровье:\nУрон:\nЗащита:\nСкорость:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "Улучшения применяются к базовым значениям без предметов.\nЗначения показанные здесь - финальные со всеми примененными эффектами.",
    ["availablePoints"] = "Доступно Очков: ",
    ["overallxp"] = "Всего опыта: ",
    ["eatkitschyidol"] = "Список гротескных идолов",
    ["foodwarly"] = "Список еды Варли",
    ["feedwebber"] = "Список пауков",
    ["giantplant"] = "Огромные растения",
    ["glassmaker"] = "Giant Glasses",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "Пройденные покрытия",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "Стоимость",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "Знак",
        ["description"] = "Съешь "..ach_lists.supereat.current.." ",
        ["info"] = "Съел "..ach_lists.supereat.current.." ",
    },
    ["eathot"] = {
        ["name"] = "Холодная ветренная ночь",
        ["description"] = "Согрейся съев еды",
        ["info"] = "Съел еду и согрелся от заморозки",
    },
    ["eatcold"] = {
        ["name"] = "Жаркий солнечный день",
        ["description"] = "Охлодись съев еды",
        ["info"] = "Съел еду и охладился от перегрева ",
    },
    ["eatmandrake"] = {
        ["name"] = "Долина снов",
        ["description"] = "Съешь приготовленную мандрагору",
        ["info"] = "Съел приготовленную мандрагору",
    },
    ["eatguardianhorn"] = {
        ["name"] = "Миссклик?",
        ["description"] = "Съешь рог стража",
        ["info"] = "Съел рог стража",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "Ему вообще пофиг",
        ["description"] = "Съесть "..ach_lists.eatmonsterlasagna.current.." Монстр лазаньи за 60 секунд",
        ["info"] = "Съел "..ach_lists.eatmonsterlasagna.current.." Монстр лазаньи за 60 секунд",
    },
    ["eatfavourite"] = {
        ["name"] = "Мммм",
        ["description"] = "Съешь "..ach_lists.eatfavourite.current.." любимой еды персонажа",
        ["info"] = "Съел "..ach_lists.eatfavourite.current.." любимой еды персонажа",
    },
    ["eatgear"] = {
        ["name"] = "Апгрейд!",
        ["description"] = "Съешь "..ach_lists.eatgear.current.." Шестеренок",
        ["info"] = "Съел "..ach_lists.eatgear.current.." Шестеренок",
    },
    ["eatkitschyidol"] = {
        ["name"] = "Гратескная кома",
        ["description"] = "Съешь все гротескные идолы",
        ["info"] = "Съел каждый тип гротескного идола",
    },
    ["feedplayer"] = {
        ["name"] = "Мукбанг",
        ["description"] = "Накорми игроков "..ach_lists.feedplayer.current.." раз блюдом",
        ["info"] = "Накормил других игроков "..ach_lists.feedplayer.current.." раз",
    },
    ["feedwebber"] = {
        ["name"] = "Вуду преображатель",
        ["description"] = "Скорми каждое паучье печенье гуляющим паукам",
        ["info"] = "Превратил гуляющих пауков и каждого другого паука",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "Слабачок",
        ["description"] = "Быть убитым Чарли(Тьмой)",
        ["info"] = "Умер от Чарли(Тьмы)",
    },
    ["diemeteor"] = {
        ["name"] = "Meteor Doom",
        ["description"] = "Get killed by a meteor shower",
        ["info"] = "got killed by meteor shower",
    },
    ["dierose"] = {
        ["name"] = "Beautiful Goodbye",
        ["description"] = "Die from a flower",
        ["info"] = "got killed by picking a flower",
    },
    ["diepoison"] = {
        ["name"] = "Не самый приятный запах",
        ["description"] = "Погибнуть от ядовитого газа",
        ["info"] = "Умереть в споров облаке",
    },
    ["death"] = {
        ["name"] = "Груз команды",
        ["description"] = "Умри "..ach_lists.death.current.." раз",
        ["info"] = "Умер "..ach_lists.death.current.." раз",
    },
    ["reviveeffigy"] = {
        ["name"] = "Живем только два раза",
        ["description"] = "Оживись используя мясное чучело",
        ["info"] = "Ожил благодаря мясному чучелу",
    },
    ["revivewanda"] = {
        ["name"] = "Второй шанс",
        ["description"] = "Воскресни благодаря часам второго шанса",
        ["info"] = "Был оживлен часами второго шанса",
    },
    ["reviveamulet"] = {
        ["name"] = "Отражение",
        ["description"] = "Воскресни "..ach_lists.reviveamulet.current.." раз с помощью животворящего амулета",
        ["info"] = "воскрес "..ach_lists.reviveamulet.current.." раз используя амулет",
    },
    ["revive"] = {
        ["name"] = "Некромант",
        ["description"] = "Оживи других игроков "..ach_lists.revive.current.." раз",
        ["info"] = "Оживил других "..ach_lists.revive.current.." раз",
    },
    ["healtillweed"] = {
        ["name"] = "Случаем не вормвуд?",
        ["description"] = "Залечи раны используя сорняковую мазь",
        ["info"] = "Исцелился используя сорняковую мазь",
    },
    ["healwortox"] = {
        ["name"] = "Исцеление из ада",
        ["description"] = "Быть излеченным душой Вортокса "..ach_lists.healwortox.current.." раз",
        ["info"] = "healed by a Wortox Soul "..ach_lists.healwortox.current.." раз",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "Пацифист",
        ["description"] = "Не нанаси урон "..(ach_lists.pacifist.current/60).." минут",
        ["info"] = "Был мирным на протяжении "..(ach_lists.pacifist.current/60).." минут",
    },
    ["damagedeal"] = {
        ["name"] = "Дикарь",
        ["description"] = "Нанес "..ach_lists.damagedeal.current.." урона",
        ["info"] = "Нанес более "..ach_lists.damagedeal.current.." урона",
    },
    ["tank"] = {
        ["name"] = "Танк",
        ["description"] = "Получи "..ach_lists.tank.current.." урона",
        ["info"] = "протерпел "..ach_lists.tank.current.." урона",
    },
    ["dmgnodmg"] = {
        ["name"] = "Ударил, отбежал",
        ["description"] = "Нанеси "..(ach_lists.dmgnodmg.current/1000).." урона не получая ничего в ответ",
        ["info"] = "Нанеси не подставлясь "..ach_lists.dmgnodmg.current.." урона",
    },
    ["burn"] = {
        ["name"] = "Горяч как огонь",
        ["description"] = "Загорись",
        ["info"] = "Горел",
    },
    ["freeze"] = {
        ["name"] = "Холоден как лед",
        ["description"] = "Будь заморожен",
        ["info"] = "Был Заморожен",
    },
    ["drown"] = {
        ["name"] = "Плыли мы по морю, ветер мачту рвал",
        ["description"] =  "Утонуть",
        ["info"] = "Утонул",
    },
    ["lightning"] = {
        ["name"] = "Громовержец",
        ["description"] = "Быть удареным молнией",
        ["info"] = "Молния попала таки по тебе",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "Дитё земледельца",
        ["description"] = "Посади "..ach_lists.plantmaster.current.." растений или семян",
        ["info"] = "Посадил "..ach_lists.plantmaster.current.." растений или семян",
    },
    ["fishmaster"] = {
        ["name"] = "Рыбак",
        ["description"] = "Поймай "..ach_lists.fishmaster.current.." рыбы",
        ["info"] = "Поймал "..ach_lists.fishmaster.current.." рыбы",
    },
    ["pickmaster"] = {
        ["name"] = "Скряга",
        ["description"] = "Собери  что-либо"..ach_lists.pickmaster.current.." раз",
        ["info"] = "Собрал что-либо"..ach_lists.pickmaster.current.." раз",
    },
    ["chopmaster"] = {
        ["name"] = "Столяр",
        ["description"] = "Сруби или выкопай "..ach_lists.chopmaster.current.." деревьев",
        ["info"] = "срубил или выкопал "..ach_lists.chopmaster.current.." деревьев",
    },
    ["minemaster"] = {
        ["name"] = "Шахтер",
        ["description"] = "Добудь что-либо "..ach_lists.minemaster.current.." раз",
        ["info"] = "Добудь что-либо"..ach_lists.minemaster.current.." раз",
    },
    ["cookmaster"] = {
        ["name"] = "Далеко не огузок",
        ["description"] = "Создай "..ach_lists.cookmaster.current.." блюд",
        ["info"] = "Создай "..ach_lists.cookmaster.current.." блюд",
    },
    ["buildmaster"] = {
        ["name"] = "Творец",
        ["description"] = "Создай что-либо "..ach_lists.buildmaster.current.." раз",
        ["info"] = "Создал что-либо "..ach_lists.buildmaster.current.." раз",
    },
    ["honeymaster"] = {
        ["name"] = "Медведь",
        ["description"] = "Собери мед с полной пасеки "..ach_lists.honeymaster.current.." раз",
        ["info"] = "Собрал мед с пасеки "..ach_lists.honeymaster.current.." раз",
    },
    ["jerkymaster"] = {
        ["name"] = "Sunbather",
        ["description"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
        ["info"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
    },
    ["flowermaster"] = {
        ["name"] = "Флорист",
        ["description"] = "Посади цветы "..ach_lists.flowermaster.current.." раз",
        ["info"] = "Посади цветы "..ach_lists.flowermaster.current.." раз",
    },
    ["fertilizemaster"] = {
        ["name"] = "Не щабудь помыть руки",
        ["description"] = "Удобри растения "..ach_lists.fertilizemaster.current.." раз",
        ["info"] = "Удобрил растения "..ach_lists.fertilizemaster.current.." раз",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "Лесовод",
        ["description"] = "Удобри большие деревья "..ach_lists.fertilizebigmaster.current.." раз",
        ["info"] = "Удобри большие деревья "..ach_lists.fertilizebigmaster.current.." раз",
    },
    ["wallmaster"] = {
        ["name"] = "Президент",
        ["description"] = "Возведи стены "..ach_lists.wallmaster.current.." раз",
        ["info"] = "Возвел стены "..ach_lists.wallmaster.current.." раз",
    },
    ["picktumbleweed"] = {
        ["name"] = "Куда все они следуют",
        ["description"] = "Подбери "..ach_lists.picktumbleweed.current.." Перекати поле",
        ["info"] = "Подобрал "..ach_lists.picktumbleweed.current.." Перекати поле",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "Гербарий",
        ["description"] = "Иметь "..ach_lists.logs.current.." веток, бревен и срезанной травы",
        ["info"] = "Имел "..ach_lists.logs.current.." веток, бревен и срезанной травы",
    },
    ["rocks"] = {
        ["name"] = "Геолог - любитель",
        ["description"] = "Иметь "..ach_lists.rocks.current.." каменей и кремня",
        ["info"] = "Имел "..ach_lists.rocks.current.." камней и кремня",
    },
    ["spore"] = {
        ["name"] = "Споры грибов, а ты не подслушивай",
        ["description"] = "Иметь "..ach_lists.spore.current.." красных, зеленых и синих спор",
        ["info"] = "Имел "..ach_lists.spore.current.." красные, зеленые и синие споры",
    },
    ["cursedtrinket"] = {
        ["name"] = "Мммм Монке",
        ["description"] = "Иметь "..ach_lists.cursedtrinket.current.." проклятых безделушки",
        ["info"] = "Имел "..ach_lists.cursedtrinket.current.." проклятых безделушек",
    },
    ["equipingkrampussack"] = {
        ["name"] = "Посох раздора, но сложнее",
        ["description"] = "Получить Мешок крампуса",
        ["info"] = "Имел Мешок крампуса",
    },
    ["equipingskin"] = {
        ["name"] = "Играй, что бы платить",
        ["description"] = "Экипируй предмет со скином",
        ["info"] = "Экипировал предмет со скином",
    },
    ["darkheart"] = {
        ["name"] = "Hollow Heart",
        ["description"] = "Have a possessed shadow atrium",
        ["info"] = "has a possessed shadow atrium",
    },
    ["luckyrabbit"] = {
        ["name"] = "Oswald the Lucky Rabbit",
        ["description"] = "Have a fortuitous rabbit",
        ["info"] = "has a fortuitous rabbit",
    },
    ["giantplant"] = {
        ["name"] = "Природа убивает спину",
        ["description"] = "Подержи каждое огромное растение",
        ["info"] = "Подержал все огромные растения",
    },
    ["glassmaker"] = {
        ["name"] = "Glassblower",
        ["description"] = "Hold all glass spikes and castle in your hands",
        ["info"] = "had all giant glass",
    },
    ["craftnet"] = {
        ["name"] = "High Net Worth",
        ["description"] = "Craft a thulecite bug net",
        ["info"] = "crafted a thulecite bug net",
    },
    ["iridescentgems"] = {
        ["name"] = "Разноцветный и дорогой",
        ["description"] = "Создай переливчатый самоцвет",
        ["info"] = "Создал переливчатый самоцвет",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "Тени? нет, не видел",
        ["description"] = "Иметь рассудок более 95% на протяжении "..(ach_lists.fullsanity.current/60).." минут",
        ["info"] = "Имел чистый разум на протяжении "..(ach_lists.fullsanity.current/60).." минут",
    },
    ["fullhunger"] = {
        ["name"] = "Мр. Пустой холодильник",
        ["description"] = "Иметь более 95% голода на протяжении "..(ach_lists.fullhunger.current/60).." минут",
        ["info"] = "Не голодать "..(ach_lists.fullhunger.current/60).." минут",
    },
    ["fullmighty"] = {
        ["name"] = "100 подходов",
        ["description"] = "Иметь могущество более 95% на протяжении "..(ach_lists.fullmighty.current/60).." минут",
        ["info"] = "был в форме "..(ach_lists.fullmighty.current/60).." минут",
    },
    ["fullsinginsp"] = {
        ["name"] = "Меццо-сопрано",
        ["description"] = "Иметь вдохновление более 95% на протяжении "..(ach_lists.fullsinginsp.current/60).." минут",
        ["info"] = "Был вдохновленным "..(ach_lists.fullsinginsp.current/60).." минут",
    },
    ["sanitymaxwell"] = {
        ["name"] = "Проблемы с головой",
        ["description"] = "Иметь рассудок менее 50% for "..(ach_lists.sanitymaxwell.current/60).." минут",
        ["info"] = "Ходил с малым рассудком "..(ach_lists.sanitymaxwell.current/60).." минут",
    },
    ["nosanity"] = {
        ["name"] = "Настоящие проблемы с головой",
        ["description"] = "Находится в безумии "..(ach_lists.nosanity.current/60).." минут",
        ["info"] = "Оставался в безумии "..(ach_lists.nosanity.current/60).." минут",
    },
    ["lunacy"] = {
        ["name"] = "Лунный свет",
        ["description"] = "Иметь полную шкалу лунного рассудка  "..(ach_lists.lunacy.current/60).." минут",
        ["info"] = "Имел полную шкалу лунного рассудка "..(ach_lists.lunacy.current/60).." минут",
    },
    ["starve"] = {
        ["name"] = "Do Starve Together",
        ["description"] = "Голодай "..(ach_lists.starve.current/60).." минут",
        ["info"] = "Голодал "..(ach_lists.starve.current/60).." минут",
    },
    ["icebody"] = {
        ["name"] = "Гипотермия",
        ["description"] = "Умирай от холода "..(ach_lists.icebody.current/60).." минут",
        ["info"] = "Умирал от холода "..(ach_lists.icebody.current/60).." минут",
    },
    ["firebody"] = {
        ["name"] = "Гипертермия",
        ["description"] = "Умирать от перегрева "..(ach_lists.firebody.current/60).." минут",
        ["info"] = "Был присмерти от перегрева "..(ach_lists.firebody.current/60).." минут",
    },
    ["moistbody"] = {
        ["name"] = "Невыносимо мокро",
        ["description"] = "100% мокрый "..(ach_lists.moistbody.current/60).." минут",
        ["info"] = "был 100% мокрым "..(ach_lists.moistbody.current/60).." минут",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "Лидер Зайцовов",
        ["description"] = "Будь другом "..ach_lists.friendbunny.current.." Зайцов",
        ["info"] = "Был другом "..ach_lists.friendbunny.current.." Зайцов",
    },
    ["friendmerm"] = {
        ["name"] = "Лидер Мермов",
        ["description"] = "Будь другом "..ach_lists.friendbunny.current.." Мермов",
        ["info"] = "Был другом "..ach_lists.friendbunny.current.." Мермов",
    },
    ["friendcat"] = {
        ["name"] = "Персона с кучей котов",
        ["description"] = "Будь другом "..ach_lists.friendcat.current.." Енотокотов",
        ["info"] = "Был другом "..ach_lists.friendcat.current.." Енотокотов",
    },
    ["friendrocky"] = {
        ["name"] = " ♪ ♫ ♬ ♫ ♭ ♪ ♩ ♬ 𝄫 ♫ ♪ ♭ ♬",
        ["description"] = "Будь другом "..ach_lists.friendrocky.current.." Каменных Лобстеров",
        ["info"] = "Был другом "..ach_lists.friendrocky.current.." Каменных Лобстеров",
    },
    ["friendclockwork"] = {
        ["name"] = "Имя?",
        ["description"] = "Будь другом "..ach_lists.friendclockwork.current.." Древней Ладьи",
        ["info"] = "Был другом "..ach_lists.friendclockwork.current.." Древней Ладьи",
    },
    ["mandrake"] = {
        ["name"] = "Мои уши!",
        ["description"] = "Будь другом "..ach_lists.mandrake.current.." мандрагор",
        ["info"] = "Был другом "..ach_lists.mandrake.current.." мандрагор",
    },
    ["snowchester"] = {
        ["name"] = "Горячий парень",
        ["description"] = "Сделать из честера холодильник",
        ["info"] = "Имел холодильник на ножках",
    },
    ["musichutch"] = {
        ["name"] = "Да, я любитель музыки",
        ["description"] = "Сделать из хатча музыкальный проигрыватель",
        ["info"] = "Наслаждался живой музыкой",
    },
    ["smallbird"] = {
        ["name"] = "Че вылупился?",
        ["description"] = "Инкубировать яйцо высокой птицы",
        ["info"] = "Инкубировал яйцо высокой птицы",
    },
    ["friendlylavae"] = {
        ["name"] = "Горячий друг",
        ["description"] = "Инкубировать яйцо Драконьей Мухи",
        ["info"] = "Инкубировал яйцо Лавовой Мухи",
    },
    -- # TALK
    ["pigkingtrading"] = {
        ["name"] = "Trader",
        ["description"] = "Give "..ach_lists.pigkingtrading.current.." trinkets to Pig King",
        ["info"] = "Give "..ach_lists.pigkingtrading.current.." trinkets to Pig King",
    },
    ["icetrading"] = {
        ["name"] = "Trader But Cold",
        ["description"] = "Give "..ach_lists.icetrading.current.." big fish to Frostjaw",
        ["info"] = "Give "..ach_lists.icetrading.current.." big fish to Frostjaw",
    },
    ["pearltrading"] = {
        ["name"] = "She Sells Seashells",
        ["description"] = "Give "..ach_lists.pearltrading.current.." stuff other than fish to Pearl",
        ["info"] = "Give "..ach_lists.pearltrading.current.." stuff to Pearl",
    },
    ["wagstafftrading"] = {
        ["name"] = "Reliable Assistant",
        ["description"] = "Give "..ach_lists.wagstafftrading.current.." tools to Grainy Transmission",
        ["info"] = "Give "..ach_lists.wagstafftrading.current.." tools to Grainy Transmission",
    },
    ["dance"] = {
        ["name"] = "Емоциональная личность",
        ["description"] = "Используй одну из эмоций, но какую не скажу",
        ["info"] = "Нашел нужную эмоцию",
    },
    ["pipspook"] = {
        ["name"] = "Каспер",
        ["description"] = "Помоги "..ach_lists.pipspook.current.." Маленьким призракам",
        ["info"] = "Помог "..ach_lists.pipspook.current.." Маленьким призракам",
    },
    ["dodgecharlie"] = {
        ["name"] = "Не дождешься",
        ["description"] = "Увернись от "..ach_lists.dodgecharlie.current.." атак Чарли",
        ["info"] = "Увернулся от "..ach_lists.dodgecharlie.current.." атак Чарли",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "Убийца летающих",
        ["description"] = "Убей "..ach_lists.killbutterfly.current.." Бабочек",
        ["info"] = "Убил "..ach_lists.killbutterfly.current.." Бабочек",
    },
    ["killbird"] = {
        ["name"] = "Орнитофобия",
        ["description"] = "Убей "..ach_lists.killbird.current.." не враждебных птиц",
        ["info"] = "Убил "..ach_lists.killbird.current.." птиц",
    },
    ["killgloomer"] = {
        ["name"] = "Первая кровь",
        ["description"] = "Убей Гломмера",
        ["info"] = "Убил Гломмера",
    },
    ["killchester"] = {
        ["name"] = "Двойное убийство",
        ["description"] = "Убей Честера",
        ["info"] = "Убил Честера",
    },
    ["killhutch"] = {
        ["name"] = "Тройное убийство",
        ["description"] = "Убей Фгу Хатча когда у тебя менее 10 здоровья",
        ["info"] = "Убил Фугу Хатча",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "Ультра убийство",
        ["description"] = "Убей дружественную Плодовую Муху",
        ["info"] = "Убил дружественную Плодовую Муху",
    },
    ["killotterhouse"] = {
        ["name"] = "Home Wrecker",
        ["description"] = "Destroy marotter den",
        ["info"] = "Destroyed marotter den",
    },
    ["hitstagehand"] = {
        ["name"] = "Oh No.. Our Table, It's Broken",
        ["description"] = "Hits Stagehand till it gave up",
        ["info"] = "Got the endtable blueprint, violently...",
    },
    ["hauntpig"] = {
        ["name"] = "Паранормальная активность",
        ["description"] = "Напугай "..ach_lists.hauntpig.current.." Свиней",
        ["info"] = "Напугал "..ach_lists.hauntpig.current.." Свиней",
    },
    ["passtrinket"] = {
        ["name"] = "Завещание",
        ["description"] = "Отдай проклятую безделушку другому",
        ["info"] = "Отдал проклятую безделушку другому",
    },
    ["waterballoon"] = {
        ["name"] = "Водный бой",
        ["description"] = "Брось "..ach_lists.waterballoon.current.." водный шар в другого игрока",
        ["info"] = "Бросил "..ach_lists.waterballoon.current.." водный шар в другого игрока",
    },
    ["vilewormwood"] = {
        ["name"] = "Уничтожитель рассудка",
        ["description"] = "Уничтож "..ach_lists.vilewormwood.current.." Растения вблизи Вормвуда",
        ["info"] = "Уничтожил "..ach_lists.vilewormwood.current.." Растения вблизи Вормвуда",
    },
    ["playwes"] = {
        ["name"] = "Вечное молчание",
        ["description"] = "Играть за Вэса",
        ["info"] = "Играл за Вэса",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "Короткое замыкание",
        ["description"] = "Убей "..ach_lists.lightninggoat.current.." Заряженных Вольт Коз",
        ["info"] = "Убил "..ach_lists.lightninggoat.current.." Заряженных Вольт Коз",
    },
    ["beefalo"] = {
        ["name"] = "Мясник",
        ["description"] = "Убей "..ach_lists.beefalo.current.." нагревшихся Бифало",
        ["info"] = "Убил "..ach_lists.beefalo.current.." нагревшихся Бифало",
    },
    ["koalefant"] = {
        ["name"] = "Охотник за теплой одеждой",
        ["description"] = "Убей "..ach_lists.koalefant.current.." зимних Коалослонов",
        ["info"] = "Убил "..ach_lists.koalefant.current.." зимних Коалослонов",
    },
    ["saladmander"] = {
        ["name"] = "Саламандровый Салат",
        ["description"] = "Убей "..ach_lists.saladmander.current.." Саламандр",
        ["info"] = "Убил "..ach_lists.saladmander.current.." Саламандр",
    },
    ["horrorhound"] = {
        ["name"] = "Зомби",
        ["description"] = "Убей "..ach_lists.horrorhound.current.." Гончих ужаса",
        ["info"] = "Убил "..ach_lists.horrorhound.current.." Гончих ужаса",
    },
    ["werepig"] = {
        ["name"] = "Оборотни",
        ["description"] = "Убей "..ach_lists.werepig.current.." Свиней-оборотней",
        ["info"] = "Убил "..ach_lists.werepig.current.." Свиней-оборотней",
    },
    ["beardlord"] = {
        ["name"] = "Темные зайцы",
        ["description"] = "Убей "..ach_lists.beardlord.current.." Зайцебородов",
        ["info"] = "Убил "..ach_lists.beardlord.current.." Зайцебородов",
    },
    ["mosling"] = {
        ["name"] = "Утка, Утка, Гусь",
        ["description"] = "Убей "..ach_lists.mosling.current.." Лусят в гневе",
        ["info"] = "Убил "..ach_lists.mosling.current.." Лусят в гневе",
    },
    ["birchnut"] = {
        ["name"] = "Deez nuts",
        ["description"] = "Сруби "..ach_lists.birchnut.current.." отравленных узловатых леревьев",
        ["info"] = "Срубил "..ach_lists.birchnut.current.." отравленных узловатых деревьев",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "Лавацид",
        ["description"] = "Убей в одиночку "..ach_lists.lavae.current.." Лавовых Личинок",
        ["info"] = "Убил в одиночку "..ach_lists.lavae.current.." Лавовых Личинок",
    },
    ["spiderqueen"] = {
        ["name"] = "Почти бесполезно",
        ["description"] = "Убей в одиночку "..ach_lists.spiderqueen.current.." Королев пауков",
        ["info"] = "Убил в одиночку "..ach_lists.spiderqueen.current.." Королев пауков",
    },
    ["pengul"] = {
        ["name"] = "Ходячие мертвеци",
        ["description"] = "Убей в одиночку "..ach_lists.pengul.current.." Лунных Пинчаек",
        ["info"] = "Убил в одиночку "..ach_lists.pengul.current.." Лунных Пинчанк",
    },
    ["tentapillar"] = {
        ["name"] = "Коллекция тех самых книг про тентакли",
        ["description"] = "Убей в одиночку "..ach_lists.tentapillar.current.." Огромных Шупалец",
        ["info"] = "Убил в одиночку "..ach_lists.tentapillar.current.." Огромных Шупалец",
    },
    ["seaweed"] = {
        ["name"] = "Как называется растенье, растущее в воде?",
        ["description"] = "Убей в одиночку "..ach_lists.seaweed.current.." Морских водрослей",
        ["info"] = "Убил в одиночку "..ach_lists.seaweed.current.." Морских водрослей",
    },
    ["grassgator"] = {
        ["name"] = "Болотные твари",
        ["description"] = "Убей в одиночку "..ach_lists.grassgator.current.." Травянных аллигаторов",
        ["info"] = "Убил в одиночку "..ach_lists.grassgator.current.." Травянных аллигаторов",
    },
    ["ewecus"] = {
        ["name"] = "Липкая ситуация",
        ["description"] = "Убей в одиночку Слизовцу",
        ["info"] = "Убил в одиночку Слизовцу",
    },
    ["ghost"] = {
        ["name"] = "Охотники за привидениями",
        ["description"] = "Убей в одиночку Призрака",
        ["info"] = "Убил в одиночку Призрака",
    },
    ["gnarwail"] = {
        ["name"] = "Moby D*ck",
        ["description"] = "Убей в одиночку Нарвала",
        ["info"] = "Убил в одиночку Нарвала",
    },
    ["rockjaw"] = {
        ["name"] = "Рыбалка на акулу",
        ["description"] = "Убей в одиночку Каменную челюсть",
        ["info"] = "Убил в одиночку Каменную челюсть",
    },
    ["bigworm"] = {
        ["name"] = "Alaskan Bull Worm",
        ["description"] = "Solo kill a great depths worm",
        ["info"] = "solo killed a great depths worm",
    },
    ["soloyourself"] = {
        ["name"] = "Refflection",
        ["description"] = "Solo kill your own Deadelgänger",
        ["info"] = "solo killed Deadelgänger",
    },
    -- # BOSS
    ["santaklaus"] = {
        ["name"] = "Гринч",
        ["description"] = "Убей Клауса",
        ["info"] = "Убил Клауса",
    },
    ["dragonflybeequeen"] = {
        ["name"] = "Insecticide",
        ["description"] = "Defeat insect",
        ["info"] = "defeated dragonfly and bee queen",
    },
    ["malbatrosscrabking"] = {
        ["name"] = "Watery Grave",
        ["description"] = "Defeat ocean",
        ["info"] = "defeated malbatross and crab king",
    },
    ["shadowpieche"] = {
        ["name"] = "Шах и мат",
        ["description"] = "Убей теневую Ладью,Слона и Коня третьего уровня",
        ["info"] = "Убил теневую Ладью,Слона и Коня третьего уровня",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "Почти вечная тьма",
        ["description"] = "Убей Лунного Чемпиона",
        ["info"] = "Убил Лунного Чемпиона",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "Окончил страдания",
        ["description"] = "Убей Страдающую Жабу-поганку",
        ["info"] = "Убил Страдающую Жабу-поганку",
    },
    ["twinterror"] = {
        ["name"] = "Глаз за Глаз",
        ["description"] = "Убей Спазматизма и Ритинайзера",
        ["info"] = "Убил Спазматизма и Ритинайзера",
    },
    ["seasonboss"] = {
        ["name"] = "Сезонный боец",
        ["description"] = "Убей всех сезонных боссов",
        ["info"] = "Убил всех сезонных боссов",
    },
    ["mutationboss"] = {
        ["name"] = "Mutational Fighter",
        ["description"] = "Kill all mutated bosses",
        ["info"] = "defeated all mutated bosses",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = "Salvage-ou Mashira!",
        ["description"] = "Open a Sunken Chest",
        ["info"] = "Opened a sunken chest",
    },
    ["piratechest"] = {
        ["name"] = "X marks the spot",
        ["description"] = "Dig a Pirate Stash",
        ["info"] = "Dug a pirate stash",
    },
    ["sitting"] = {
        ["name"] = "Witnessing Chair",
        ["description"] = "Sit",
        ["info"] = "Sat",
    },
    ["sacrificecotl"] = {
        ["name"] = "Cult Member",
        ["description"] = "Cook rabit in Lamb Idol",
        ["info"] = "Cooked rabbit in Lamb Idol",
    },
    ["sewing"] = {
        ["name"] = "Ты умеешь шит?",
        ["description"] = "Используй набор для шитья",
        ["info"] = "Используй набор для шитья",
    },
    ["wither"] = {
        ["name"] = "Забытый",
        ["description"] = "Собрать "..ach_lists.wither.current.." Иссущенных цветов",
        ["info"] = "Собрал "..ach_lists.wither.current.." Иссущенных цветов",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "Мишка мишенька медведь",
        ["description"] = "Сделай из Берни огромного Берни",
        ["info"] = "Превратил Берни в нечто большее",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "Новое начало",
        ["description"] = "Войти в игру",
        ["info"] = "Успешно вошел в игру",
    },
    ["starspent"] = {
        ["name"] = "Супер звезда",
        ["description"] = "Потрать "..ach_lists.starspent.current.." звезд",
        ["info"] = "Потратил "..ach_lists.starspent.current.." звезд",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "Преданный",
        ["description"] = "Проживи "..ach_lists.oldage.current.." дней",
        ["info"] = "Продил более "..ach_lists.oldage.current.." дней",
    },
    ["walkalot"] = {
        ["name"] = "Путешественник",
        ["description"] = "Иди на протяжении "..(ach_lists.walkalot.current/60).." минут",
        ["info"] = "Проходил более "..(ach_lists.walkalot.current/60).." минут",
    },
    ["stopalot"] = {
        ["name"] = "Статуя",
        ["description"] = "Стой на протяжении "..(ach_lists.stopalot.current/60).." минут",
        ["info"] = "Нечего не делал на протяжении более "..(ach_lists.stopalot.current/60).." минут",
    },
    ["caveage"] = {
        ["name"] = "Пещерный человек",
        ["description"] = "Оставайся "..(ach_lists.caveage.current/60).." минут в пещерах",
        ["info"] = "Пробыл более "..(ach_lists.caveage.current/60).." минут в пещерах",
    },
    ["waterage"] = {
        ["name"] = "Моряк",
        ["description"] = "Не касайся земли на протяжении "..(ach_lists.waterage.current/60).." минут",
        ["info"] = "пытался спровоцировать морскую болезнь более "..(ach_lists.waterage.current/60).." минут",
    },
    ["rider"] = {
        ["name"] = "Наездник",
        ["description"] = "Катайся на бифало "..(ach_lists.rider.current/60).." минут",
        ["info"] = "Катался на бифало более "..(ach_lists.rider.current/60).." минут",
    },
    ["riderwoby"] = {
        ["name"] = "Большой пёсик",
        ["description"] = "Катайся на Вобби "..(ach_lists.riderwoby.current/60).." минут",
        ["info"] = "Катался на Вобби "..(ach_lists.riderwoby.current/60).." минут",
    },
    ["walkturf"] = {
        ["name"] = "Исследователь",
        ["description"] = "Пройди через "..ach_lists.walkturf.current.." разных покрытий",
        ["info"] = "Прошел через "..ach_lists.walkturf.current.." разных покрытий",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "Конец обучения",
        ["description"] = "Завершить все достижения",
        ["info"] = "Завершить все достижения",
    },
    -- # TASK
    ["task1"] = {
        ["name"] = "Seasonal task 1",
        ["description"] = 1,
        ["info"] = "completed Seasonal task 1",
    },
    ["task2"] = {
        ["name"] = "Seasonal task 2",
        ["description"] = 2,
        ["info"] = "completed Seasonal task 2",
    },
    ["task3"] = {
        ["name"] = "Seasonal task 3",
        ["description"] = 3,
        ["info"] = "completed Seasonal task 3",
    },
    ["task4"] = {
        ["name"] = "Seasonal task 4",
        ["description"] = 4,
        ["info"] = "completed Seasonal task 4",
    },
    ["task5"] = {
        ["name"] = "Seasonal task 5",
        ["description"] = 5,
        ["info"] = "completed Seasonal task 5",
    },
    ["task6"] = {
        ["name"] = "Seasonal task 6",
        ["description"] = 6,
        ["info"] = "completed Seasonal task 6",
    },
}

STRINGS.PERKS={
    -- # ATTRIBUTE
    ["hungerup"] = {
        ["name"]="Сытость +",
        ["description"]="Увеличивает сытость на "..allachiv_coindata["hungerup"],
    },
    ["healthup"] = {
        ["name"]="Здоровье +",
        ["description"]="Увеличивает здоровье на "..allachiv_coindata["healthup"],
    },
    ["sanityup"] = {
        ["name"]="Рассудок +",
        ["description"]="Увеличивает рассудок на "..allachiv_coindata["sanityup"],
    },
    ["healthregenup"] = {
        ["name"]="Регенерация здоровья +",
        ["description"]="Увеличивает регенерацию здоровья на "..allachiv_coindata["healthregenup"].."/s",
    },
    ["hungerrateup"] = {
        ["name"]="Частота голода -",
        ["description"]="Уменьшает частоту голода на "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."%",
    },
    ["sanityregenup"] = {
        ["name"]="Регенерация рассудка +",
        ["description"]="Увеличивает регенерацию рассудка на "..allachiv_coindata["sanityregenup"].."/s",
    },
    ["speedup"] = {
        ["name"]="Скорость +",
        ["description"]="Увеличивает скорость передвижения на "..(math.ceil(allachiv_coindata["speedup"]*100)).."%",
    },
    ["absorbup"] = {
        ["name"]="Защита +",
        ["description"]="Увеличивает защиту на "..(math.ceil(allachiv_coindata["absorbup"]*100)).."%",
    },
    ["damageup"] = {
        ["name"]="Урон +",
        ["description"]="Увеличивает урон на "..(math.ceil(allachiv_coindata["damageup"]*100)).."%",
    },
    ["planarabsorbup"] = {
        ["name"]="Planar Defense +",
        ["description"]="Increase planar defense by "..allachiv_coindata["planarabsorbup"],
    },
    ["planardamageup"] = {
        ["name"]="Planar Damage +",
        ["description"]="Increase planar damage by "..allachiv_coindata["planardamageup"],
    },
    ["criticalup"] = {
        ["name"]="Крит. удар +",
        ["description"]="Увеличивает шанс нанести двойной урон на "..(math.ceil(allachiv_coindata["criticalup"]*100)).."%",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="Кража жизни +",
        ["description"]="Увеличивает кражу жизни на "..(math.ceil(allachiv_coindata["lifestealup"]*1000)/10).."% of your damage",
    },
    ["fireflylightup"] = {
        ["name"]="Тусклый свет +",
        ["description"]="Излучает свет вокруг тебя с растущим радиусом",
    },
    ["scaleup"] = {
        ["name"]="Размер +",
        ["description"]="Увеличивает размер персонажа на "..(math.ceil(allachiv_coindata["scaleup"]*100)).."%",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="Наномашины +",
        ["description"]="Экипированная броня,оружие и одежда будут медленно восстанавливаться",
    },
    ["repairmagiup"] = {
        ["name"]="Архимаг +",
        ["description"]="Экипированные магические предметы будут медленно чинится",
    },
    ["repairfoodup"] = {
        ["name"]="Свежесть +",
        ["description"]="spoilage items in your inventory slowly refreshed",
    },
    ["krampussackup"] = {
        ["name"]="Sack Seeker",
        ["description"]="Increase the drop chance of Krampus Sack by "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."%",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="Невидимый плащ от дождя",
        ["description"]="Иммунитет к намоканию от дождя",
    },
    ["icemaster"] = {
        ["name"]="Защита от холода",
        ["description"]="Иммунитет к низким температурам",
    },
    ["firemaster"] = {
        ["name"]="Защита от жары",
        ["description"]="Иммунитет к высоким температурам",
    },
    ["fastworker"] = {
        ["name"]="Быстрые руки",
        ["description"]="Моментальный сбор и крафт (а может и больше)",
    },
    ["minefaster"] = {
        ["name"]="Отбойный молоток",
        ["description"]="Добыча камней моментальна",
    },
    ["chopfaster"] = {
        ["name"]="Бензопила",
        ["description"]="Рубить деревья моментально",
    },
    ["fishfaster"] = {
        ["name"]="Опытный рыбак",
        ["description"]="Рыба ловится моментально",
    },
    ["cookfaster"] = {
        ["name"]="Шеф",
        ["description"]="Приготовление на казане становится моментальным",
    },
    ["warlychef"] = {
        ["name"]="Кулинар",
        ["description"]="Получи возможность использовать красную кухонную утварь",
    },
    ["trinketowner"] = {
        ["name"]="Enchantmemento",
        ["description"]="Able to equip trinkets to gain ability",
    },
    ["strongergrip"] = {
        ["name"]="Strong Grip",
        ["description"]="Stronger grip, Cannot be disarmed",
    },
    ["doublehealed"] = {
        ["name"]="Навыки медика",
        ["description"]="В два раза увеличивает эффективность лечения",
    },
    ["doublepick"] = {
        ["name"]="Работник на полях",
        ["description"]="Увеличивает в два раза получаемые предметы при сборе",
    },
    ["doubledrop"] = {
        ["name"]="Обычный жадный гоблин",
        ["description"]="В два раза больше предметов с монстров",
    },
    ["doubleworkdrop"] = {
        ["name"]="Effective worker",
        ["description"]="Gain double loot from tree and boulders",
    },
    ["buildcheaper"] = {
        ["name"]="Срезая углы",
        ["description"]="Для создания требуется только половина материалов",
    },
    ["supercritter"] = {
        ["name"]="Super Pet",
        ["description"]="Critter following you will gain additional passives",
    },
    ["blueprintextractor"] = {
        ["name"]="Human Cartographer",
        ["description"]="Able to deconstructs some paper into some materials",
    },
    ["itemmerger"] = {
        ["name"]="Human Smelter",
        ["description"]="Active : Merge inventory items durability",
    },
    ["itemcleaner"] = {
        ["name"]="Human Garbage Disposal",
        ["description"]="Active : Clean up the world to get XP",
    },
    ["sharemap"] = {
        ["name"]="Human Navigator",
        ["description"]="Active : Share map progress to other player",
    },
    -- # EXPERTISE
    ["expertwilson1"] = {
        ["name"]="Пожиратель лунных линз",
        ["description"]="Ешь лунные линзы для получения           Вечных характеристик",
    },
    ["expertwilson2"] = {
        ["name"]="Камни бесконечности",
        ["description"]="Имея самоцветы в инвентаре            получаешь баффы",
    },
    ["expertwes1"] = {
        ["name"]="Персонаж ради шутки",
        ["description"]="Получай на 100% больше опыта",
    },
    ["expertwes2"] = {
        ["name"]="Все еще шутка",
        ["description"]="Можешь создавать новые шары",
    },
    ["expertwoodie1"] = {
        ["name"]="Прирученный зверь",
        ["description"]="Полный контроль трансформаций",
    },
    ["expertwoodie2"] = {
        ["name"]="Человек бобер",
        ["description"]="Может есть дерево для получения характеристик",
    },
    ["expertwoodie3"] = {
        ["name"]="Трансформация на стероидах",
        ["description"]="Трансформации сильнее",
    },
    ["expertwinona1"] = {
        ["name"]="Боб строитель",
        ["description"]="Можешь строить улучшенные структуры",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="Кокон на ножках",
        ["description"]="Создает случайного паука         когда экипированна Паучья шляпа",
    },
    ["expertwebber2"] = {
        ["name"]="Градостроительный симулятор",
        ["description"]="Можешь строить необычные паучьи коконы",
    },
    ["expertwebber3"] = {
        ["name"]="Arachne Blessing",
        ["description"]="Создает паутину вокруг Веббера",
    },
    ["expertwx1"] = {
        ["name"]="WX- 3̶4̶ 24",
        ["description"]="Увеличивает максимальный модуль до 24",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="Вечная прочность схем",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]="Can craft upgraded J1-M1 that can scan new creature data",
    },
    ["expertwillow3"] = {
        ["name"]="Благословение Гефеста",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertwillow4"] = {
        ["name"]="Ember Spirit",
        ["description"]="Can use Ethereal Embers to cast new spells",
    },
    ["expertwathg1"] = {
        ["name"]="Благословение Зевса",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertwathg2"] = {
        ["name"]="Оперная певица",
        ["description"]="Можешь создавать новые боевые песни",
    },
    ["expertwendy1"] = {
        ["name"]="(Не)Стабильная смесь",
        ["description"]="Призрачные эликсиры сильнее",
    },
    ["expertwendy2"] = {
        ["name"]="Ведьма",
        ["description"]="Можешь создавать новые эликсиры",
    },
    ["expertwendy3"] = {
        ["name"]="Призрачная активность",
        ["description"]="Сестринская урна дает дополнительные          эффекты",
    },
    ["expertwolf1"] = {
        ["name"]="Гига Чад",
        ["description"]="Легче быть могучим",
    },
    ["expertwolf2"] = {
        ["name"]="Благословение Ареса",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertwalter1"] = {
        ["name"]="Воби на стероидах",
        ["description"]="Большая Воби навсегда (?)",
    },
    ["expertwalter3"] = {
        ["name"]="Hermes Blessing",
        ["description"]="Можешь создавать особые инструменты",
    },
    ["expertwalter4"] = {
        ["name"]="Projectile Prodigy",
        ["description"]="Can craft special slingshot ammo",
    },
    ["expertwicker2"] = {
        ["name"]="Магические книги Второе издание",
        ["description"]="Книги стали сильнее",
    },
    ["expertwicker3"] = {
        ["name"]="Магические книги Третье издание",
        ["description"]="Можешь создавать новые книги",
    },
    ["expertwaxwell2"] = {
        ["name"]="Мрачный",
        ["description"]="Наносишь больше и получаешь меньше         от Теней, но...",
    },
    ["expertwaxwell3"] = {
        ["name"]="Благословение Эребуса",
        ["description"]="Можешь создавать особые инструменты",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="Приготовленный Шеф",
        ["description"]="Можешь создавать особое оружие",
    },
    ["expertwarly4"] = {
        ["name"]="Cultured Chef",
        ["description"]="Can craft new portable griller that can cook new stuff",
    },
    ["expertworm1"] = {
        ["name"]="Благословение Персефоны",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertworm2"] = {
        ["name"]="Рука в навозе",
        ["description"]="Можешь удобрять растения голыми руками",
    },
    ["expertwortox1"] = {
        ["name"]="С невероятной скоростью",
        ["description"]="Телепортация по карте стоит не более                 5 душ",
    },
    ["expertwortox3"] = {
        ["name"]="Благословение Аида",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertwanda1"] = {
        ["name"]="Время для отдыха",
        ["description"]="Можешь создавать новые часы",
    },
    ["expertwanda2"] = {
        ["name"]="Больше времени для отдыха",
        ["description"]="Улучшенные часы",
    },
    ["expertwurt1"] = {
        ["name"]="Благословение Посейдона",
        ["description"]="Можешь создавать особые предметы",
    },
    ["expertwurt2"] = {
        ["name"]="Королева мермов",
        ["description"]="Улучшенные эффекты короля мермов и             личные телохранители",
    },
    ["expertwonk1"] = {
        ["name"]="Обезьянья лапка",
        ["description"]="Вонки может копать и передвигаться под            землей",
    },
    ["expertwonk2"] = {
        ["name"]="Истинная сила безделушек",
        ["description"]="Становись сильнее имея             проклятые безделушки в инвентаре",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="Древний строитель",
        ["description"]="Возможность создания древней псевдонаучной станции",
    },
    ["lunarcraft"] = {
        ["name"]="Лунный Рыцарь",
        ["description"]="Возможность создания лунных предметов",
    },
    ["pearlcraft"] = {
        ["name"]="Лучший друг отшельницы",
        ["description"]="Можешь создавать предметы отшельницы",
    },
    ["rabbitkingcraft"] = {
        ["name"]="Benevolent Mind",
        ["description"]="Able to craft Benevolent Rabbit King items",
    },
    ["carpentercraft"] = {
        ["name"]="Carpentry Expert",
        ["description"]="Able to craft Sawhorse items",
    },
    ["crittercraft"] = {
        ["name"]="Orphanage",
        ["description"]="Able to adopt pets",
    },
    ["madsciencecraft"] = {
        ["name"]="Безумный ученый",
        ["description"]="Можешь создавать эксперименты",
    },
    ["eventcraft"] = {
        ["name"]="Празднование!",
        ["description"]="Можешь создавать новогодние предметы",
    },
    ["carnivalcraft"] = {
        ["name"]="Фестиваль!",
        ["description"]="Можешь создавать карнавальные предметы",
    },
    ["klaussackbuilder"] = {
        ["name"]="Подарок на Рождество",
        ["description"]="Возможность создания мешка Клауса и Оленьего ключа",
    },
    ["bossitemcraft"] = {
        ["name"]="Легендарный кузнец",
        ["description"]="Можешь создавать предметы боссов",
    },
    ["dencraft"] = {
        ["name"]="Опытный животновод",
        ["description"]="Можешь создать логово или гнездо животных",
    },
    ["clustercraft"] = {
        ["name"]="Cluster Constructor",
        ["description"]="Able to craft cluster of items",
    },
    ["multicraft"] = {
        ["name"]="Duplicraft",
        ["description"]="Able to craft multiple ingredients",
    },
    -- # SINGLE
    ["addstat"] = {
        ["name"]="Свежий старт",
        ["description"]="Выдаст максимальные значения здоровья, голода и рассудка",
    },
    ["reviveall"] = {
        ["name"]="Некромант",
        ["description"]="Воскреси всех игроков",
    },
    ["levelup"] = {
        ["name"]="Опытный искатель приключений",
        ["description"]="Моментально получи 500 опыта",
    },
    ["material"] = {
        ["name"]="Подготовленный путешественник",
        ["description"]="Получи обычные ресурсы и еду",
    },
    ["robinegg"] = {
        ["name"]="Filial Imprinting",
        ["description"]="Get robin egg",
    },
    ["killhound"] = {
        ["name"]="Гавкалки!",
        ["description"]="Убивает всех ближайших гончих",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="Птица и то дольше тебя живет",
        ["description"]="Птицы в клетках бессмертны",
    },
    ["eternalicebox"] = {
        ["name"]="Хроно-холодильник",
        ["description"]="Еда в холодильнике восстанавливает свежесть",
    },
    ["eternalthermal"] = {
        ["name"]="Термальный камень, но лучше",
        ["description"]="(Почти) Вечная прочность термального камня",
    },
    ["easyfarm"] = {
        ["name"]="Слишком добрые",
        ["description"]="Огородным растениям легче быть огромными",
    },
    ["easybeef"] = {
        ["name"]="Beefalo Educator",
        ["description"]="Beefalos are easier to be tamed",
    },
    ["icyweed"] = {
        ["name"]="Icy-Breezy",
        ["description"]="Spawn Icy Tumbleweed randomly from tree/stump on winter",
    },
    ["bosshunting"] = {
        ["name"]="Восстание Гигантов",
        ["description"]="Подозрительная кучка может привести к боссу (Также к особому новому!!)",
    },
    ["stackinfinite"] = {
        ["name"]="Infinite Stack",
        ["description"]="Stackable item can Stack infinitely",
    },
    ["insightinfinite"] = {
        ["name"]="Infinite Insight",
        ["description"]="All Players have 99 Insight Points",
    },
    ["bosshp"] = {
        ["name"]="Больше",
        ["description"]="Здоровье боссов зависит от прожитых дней",
    },
    ["bossdmg"] = {
        ["name"]="Сильнее",
        ["description"]="Урон боссов зависит от прожитых дней",
    },
    ["mermbuff"] = {
        ["name"]="Восстание мермов",
        ["description"]="Урон и здоровье мермов зависит от прожитых дней",
    },
    ["spiderbuff"] = {
        ["name"]="Распространение пауков",
        ["description"]="Урон и здоровье пауков зависит от прожитых дней",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "Награды"
STRINGS.CHEAT_ACTIVATED = "Чит активирован! Автоматическое получение 9999 очков"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "I am not blessed to use this"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "Содержит четвертое измерение"
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "Рог безглазого оленя"
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "Кроличья нора"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "Гнездо высокой птицы"
STRINGS.RECIPE_DESC.HOUNDMOUND = "Курган гончих"
STRINGS.RECIPE_DESC.MOLEHILL = "Нора"
STRINGS.RECIPE_DESC.CATCOONDEN = "Полый пень"
STRINGS.RECIPE_DESC.MONKEYBARREL = "Обезьяний тотем"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "Курган слизнепах"
STRINGS.RECIPE_DESC.WALRUS_CAMP = "Иглу Макбивня"
STRINGS.RECIPE_DESC.WASPHIVE = "Улей пчел убийц"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "Кокон моремерки"
STRINGS.RECIPE_DESC.SPIDERHOLE = "Спилагмит"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "Нора разбитых пауков"
-- CLUSTERCRAFT
STRINGS.NAMES.BERRYBUSH_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH .. " Cluster"
STRINGS.NAMES.BERRYBUSH2_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH2 .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH2_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH2 .. " Cluster"
STRINGS.NAMES.BERRYBUSH_JUICY_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH_JUICY .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH_JUICY_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH_JUICY .. " Cluster"
STRINGS.NAMES.SAPLING_CLUSTER_CZ = STRINGS.NAMES.SAPLING .. " 9×"
STRINGS.RECIPE_DESC.SAPLING_CLUSTER_CZ = STRINGS.NAMES.SAPLING .. " Cluster"
STRINGS.NAMES.SAPLING_MOON_CLUSTER_CZ = "Moon " .. STRINGS.NAMES.SAPLING .. " 9×"
STRINGS.RECIPE_DESC.SAPLING_MOON_CLUSTER_CZ = "Moon " .. STRINGS.NAMES.SAPLING .. " Cluster"
STRINGS.NAMES.MARSH_BUSH_CLUSTER_CZ = STRINGS.NAMES.MARSH_BUSH .. " 9×"
STRINGS.RECIPE_DESC.MARSH_BUSH_CLUSTER_CZ = STRINGS.NAMES.MARSH_BUSH .. " Cluster"
STRINGS.NAMES.GRASS_CLUSTER_CZ = STRINGS.NAMES.GRASS .. " 9×"
STRINGS.RECIPE_DESC.GRASS_CLUSTER_CZ = STRINGS.NAMES.GRASS .. " Cluster"
STRINGS.NAMES.MONKEYTAIL_CLUSTER_CZ = STRINGS.NAMES.MONKEYTAIL .. " 9×"
STRINGS.RECIPE_DESC.MONKEYTAIL_CLUSTER_CZ = STRINGS.NAMES.MONKEYTAIL .. " Cluster"
STRINGS.NAMES.ROCK_AVOCADO_BUSH_CLUSTER_CZ = STRINGS.NAMES.ROCK_AVOCADO_BUSH .. " 9×"
STRINGS.RECIPE_DESC.ROCK_AVOCADO_BUSH_CLUSTER_CZ = STRINGS.NAMES.ROCK_AVOCADO_BUSH .. " Cluster"
STRINGS.NAMES.BANANABUSH_CLUSTER_CZ = STRINGS.NAMES.BANANABUSH .. " 9×"
STRINGS.RECIPE_DESC.BANANABUSH_CLUSTER_CZ = STRINGS.NAMES.BANANABUSH .. " Cluster"
STRINGS.NAMES.BUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.BUTTERFLY .. " 9×"
STRINGS.RECIPE_DESC.BUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.BUTTERFLY .. " Cluster"
STRINGS.NAMES.MOONBUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.MOONBUTTERFLY .. " 9×"
STRINGS.RECIPE_DESC.MOONBUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.MOONBUTTERFLY .. " Cluster"
STRINGS.NAMES.PINECONE_CLUSTER_CZ = STRINGS.NAMES.PINECONE .. " 9×"
STRINGS.RECIPE_DESC.PINECONE_CLUSTER_CZ = STRINGS.NAMES.PINECONE .. " Cluster"
STRINGS.NAMES.TWIGGY_NUT_CLUSTER_CZ = STRINGS.NAMES.TWIGGY_NUT .. " 9×"
STRINGS.RECIPE_DESC.TWIGGY_NUT_CLUSTER_CZ = STRINGS.NAMES.TWIGGY_NUT .. " Cluster"
STRINGS.NAMES.ACORN_CLUSTER_CZ = STRINGS.NAMES.ACORN .. " 9×"
STRINGS.RECIPE_DESC.ACORN_CLUSTER_CZ = STRINGS.NAMES.ACORN .. " Cluster"
STRINGS.NAMES.MARBLEBEAN_CLUSTER_CZ = STRINGS.NAMES.MARBLEBEAN .. " 9×"
STRINGS.RECIPE_DESC.MARBLEBEAN_CLUSTER_CZ = STRINGS.NAMES.MARBLEBEAN .. " Cluster"
STRINGS.NAMES.LIVINGTREE_ROOT_CLUSTER_CZ = STRINGS.NAMES.LIVINGTREE_ROOT .. " 9×"
STRINGS.RECIPE_DESC.LIVINGTREE_ROOT_CLUSTER_CZ = STRINGS.NAMES.LIVINGTREE_ROOT .. " Cluster"
STRINGS.NAMES.BEEMINE_CLUSTER_CZ = STRINGS.NAMES.BEEMINE .. " 9×"
STRINGS.RECIPE_DESC.BEEMINE_CLUSTER_CZ = STRINGS.NAMES.BEEMINE .. " Cluster"
STRINGS.NAMES.TRAP_BRAMBLE_CLUSTER_CZ = STRINGS.NAMES.TRAP_BRAMBLE .. " 9×"
STRINGS.RECIPE_DESC.TRAP_BRAMBLE_CLUSTER_CZ = STRINGS.NAMES.TRAP_BRAMBLE .. " Cluster"
STRINGS.NAMES.TRAP_TEETH_CLUSTER_CZ = STRINGS.NAMES.TRAP_TEETH .. " 9×"
STRINGS.RECIPE_DESC.TRAP_TEETH_CLUSTER_CZ = STRINGS.NAMES.TRAP_TEETH .. " Cluster"
STRINGS.NAMES.TRAP_STARFISH_CLUSTER_CZ = STRINGS.NAMES.TRAP_STARFISH .. " 9×"
STRINGS.RECIPE_DESC.TRAP_STARFISH_CLUSTER_CZ = STRINGS.NAMES.TRAP_STARFISH .. " Cluster"
STRINGS.NAMES.TRAP_FLYTRAP_CLUSTER_CZ = (STRINGS.NAMES.TRAP_FLYTRAP or "Pakkun") .. " 9×"  -- >>>> pakkun defined below
STRINGS.RECIPE_DESC.TRAP_FLYTRAP_CLUSTER_CZ = (STRINGS.NAMES.TRAP_FLYTRAP or "Pakkun") .. " Cluster"  -- >>>> pakkun defined below
-- WES BALLOONS
STRINGS.NAMES.BALLOON_BEEFALO = "Воздушный шар бифало"
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "Когда лопнет будет сюрприз!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_BUNNYMAN = "Воздушный шар заяц"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "Может появится целая армия!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_BUTTERFLY = "Воздушный шар бабочка"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "Полон цветов"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_HOUND = "Воздушный шар гончая"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "Небольшая шутка"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_MERM = "Воздушный шар мерм"
STRINGS.RECIPE_DESC.BALLOON_MERM = "Может он нравится кому-то?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_PIG = "Воздушный шар свин"
STRINGS.RECIPE_DESC.BALLOON_PIG = "Идеальный подарок королю"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_TENTACLE = "Воздушный шар щупальце"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "В каком то смысле оружие"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "Как они не улетают вверх и не лежат на земле?"
STRINGS.NAMES.BALLOON_SPIDER = "Воздушный шар паук"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "Я могу пройти через паутину с этим"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "Как они не улетают вверх и не лежат на земле?"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "Fluffy House"
STRINGS.RECIPE_DESC.FLUFFYHOUSE = "A royal fluff."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FLUFFYHOUSE = "I wonder What lurk inside it?"
STRINGS.ACTIONS.CALLFLUFFY = "Call Fluffy"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL1 = "Fluffy need more time to rest"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL2 = "Fluffy is out of town"
STRINGS.ACTIONS.WEBBERMASKING = "Domain Masking"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CAST_SPELLBOOK.NO_RECIPE = "I need to research that species first"
STRINGS.NAMES.WEBBERMASK_NORMAL = "Spider Mask"
STRINGS.RECIPE_DESC.WEBBERMASK_NORMAL = "Blend in with the web crawler."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_NORMAL = "Is it Halloween already?"
STRINGS.NAMES.WEBBERMASK_WARRIOR = "Spider Warrior Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "I hope this gives me spidey-sense."
STRINGS.NAMES.WEBBERMASK_DROPPER = "Dangling Depth Dweller Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "Perfect for trick or treating."
STRINGS.NAMES.WEBBERMASK_HIDER = "Cave Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "To cover ugly faces."
STRINGS.NAMES.WEBBERMASK_SPITTER = "Spitter Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER = "that's a spitting image of a spider."
STRINGS.NAMES.WEBBERMASK_MOON = "Shattered Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "Woah! that's scary!"
STRINGS.NAMES.WEBBERMASK_HEALER = "Nurse Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "this one is calming."
STRINGS.NAMES.WEBBERMASK_WATER = "Sea Strider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "Uh! why is it wet?"
STRINGS.NAMES.WEBBERMASK_POISON = "Venomous Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "My face is itchy wearing this"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "Thermoregulator Serum"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = "Its warm but also cold in some degrees."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "Like a iced hot coffee."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "Kinetic Brew"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = "Contain electrical charges that decelerates motion."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "Will come in handy when chasing or being chased."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "Настойка лунасвета"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "Лунная зачарованная жидкость."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "Это для коммуникации с остальными."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "Эликсир умбра"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "Противостоя теням."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "Жидкость из эссенции чистой тьмы."
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "Я не могу сделать это."
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "I can't transform yet."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "Астральная тиара"
STRINGS.RECIPE_DESC.THUNDER_HAT = "Мерцающая шляпа"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "Сила подаренная богами"
STRINGS.NAMES.THUNDER_SPEAR = "Громовержец"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "Мерцающий меч"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "Интересно, сколько этому артефакту лет?"
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "Нужно больше электрических зарядов."
STRINGS.NAMES.THUNDER_ARMOR = "Плащ Тора"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "Мерцающий плащ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "Плащ достойный воина!"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "Голова дракона"
STRINGS.RECIPE_DESC.FIRE_HAT = "Каркас головы огненного дракона"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "У кого есть достаточно сил для убийства драконов?"
STRINGS.NAMES.FIRE_SPEAR = "Меч Гефеста"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "Меч изготовленный из особого металла"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "Выкован самим Гефестом."
STRINGS.NAMES.FIRE_ARMOR = "Шарф Натсу"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "Шарф убийцы огненных драконов"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "Его носил легендарный убийца огненных драконов"
STRINGS.NAMES.FIRE_STAFF = "Посох метеора"
STRINGS.RECIPE_DESC.FIRE_STAFF = "Посох огня, но сильнее"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "На посохе написано: Держите в не достигается детьми месте."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "Нужно больше огня."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "Я не имею благословления от самого Гефеста."
STRINGS.NAMES.FIRE_ROCK = "Гефестов металл"
STRINGS.RECIPE_DESC.FIRE_ROCK = "Странный металл для создания сильных орудий."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "Это просто огненный камень."
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "Fire Remnant (3 Embers)"
STRINGS.WILLOW_SPELL_BLINK = "Activate Near Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_TELEPORT = "Activate Far Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_SHIELD = "Flame Guard (2 Embers)"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "Cannot find active remnant"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "Бита мраморной витчины"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "Требуется еда, что бы сделать оружие"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "Для дробящих дел."
STRINGS.NAMES.MARBLED_ARMOR = "Кираса Ареса"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "Броня с огромным весом"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "Тяжело поднять.."
STRINGS.NAMES.MARBLED_HAT = "Шлем гладиатора"
STRINGS.RECIPE_DESC.MARBLED_HAT = "Шлем для сражений на арене крови."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "Грозно выглядящий шлем"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "Теневой топор"
STRINGS.RECIPE_DESC.SHADOW_AXE = "Сруби свои мысли"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "Почему кто-то использует это? Это ужасно."
STRINGS.NAMES.SHADOW_PICKAXE = "Теневая кирка"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "Сломай свои мысли."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "Почему кто-то использует это? Это ужасно."
STRINGS.NAMES.SHADOW_HAMMER = "Теневой молот"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "Уничтожь свои мысли."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = "Почему кто-то использует это? Это ужасно."
STRINGS.NAMES.SHADOW_SHOVEL = "Shadow Shovel"
STRINGS.RECIPE_DESC.SHADOW_SHOVEL = "Digs your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SHOVEL = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_PITCHFORK = "Shadow Pitchfork"
STRINGS.RECIPE_DESC.SHADOW_PITCHFORK = "Stabs your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PITCHFORK = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_OAR = "Shadow Oar"
STRINGS.RECIPE_DESC.SHADOW_OAR = "Splashes your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_OAR = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_SCYTHE = "Shadow Scythe"
STRINGS.RECIPE_DESC.SHADOW_SCYTHE = "Cuts your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SCYTHE = "Why would anyone use this? It's terrifying."
-- EXPERTWAXWELL4
STRINGS.WAXWELL_SPELL_HEAL = "Shadow Wave"
STRINGS.WAXWELL_SPELL_LIGHT = "Shadow Wisp"
STRINGS.WAXWELL_SPELL_INVULNERABILITY = "Shadow Realm"
STRINGS.WAXWELL_SPELL_ACHIEVEMENT = "Shadow Ambition"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_ENOUGH_SANITY = "Im not sane enough to do that"
-- WINONA
STRINGS.NAMES.CHASNI_BASEFAN = "Колебательный вентилятор"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "Снимает усталость и сохраняет сухим."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "Зачем что-то поливать вручную?"
STRINGS.NAMES.CHASNI_SPRINKLER = "Спринклер"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "Поливает растения."
STRINGS.NAMES.CHASNI_CITY_LAMP = "Фонарь"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "Не могу поверить, что могу сделать это."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "Обычный огонь. Ни капли науки."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "Матовый."
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "Яма Мопсолиска"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "Телепортер вещей"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "Чтож, это странно"
STRINGS.ROPEMAKER = "Создатель веревок 3000"
STRINGS.NAMES.ROPEMAKER = "Создатель веревок 3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "Машина создающая веревки для строителей"
STRINGS.BOARDSMAKER = "Создатель досок 3000"
STRINGS.NAMES.BOARDSMAKER = "Создатель досок 3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "Машина создающая доски для строителей"
STRINGS.CUTSTONEMAKER = "Создатель каменных блоков 3000"
STRINGS.NAMES.CUTSTONEMAKER = "Создатель каменных блоков 3000"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "Машина создающая каменные блоки для строителей"
STRINGS.GEMMAKER = "Создатель самоцветов 3000"
STRINGS.NAMES.GEMMAKER = "Создатель самоцветов 3000"
STRINGS.RECIPE_DESC.GEMMAKER = "Машина создающая самоцветы для строителей"
STRINGS.NAMES.CHASNI_TELEBRELLA = "Телезонт"
STRINGS.NAMES.CHASNI_TELIPAD = "Телестанция"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "Работает на науке."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "Унеси меня подальше отсюда!"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "Революционный зонт"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "Революционная платформа"
STRINGS.NAMES.CHASNI_THUMPER = "Перемалыватель"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "Делает всю сложную работу за меня."
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "Революционный сборщик"
STRINGS.ACTIONS.CHASNI_SMELT = "Плавит"
STRINGS.NAMES.CHASNI_SMELTER = "Плавильня"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "Отличная температура!"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "Для приготовления орудий и доспехов"
STRINGS.NAMES.PROPELOMATIC = "Солевой"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "Пропеллер включен!"
STRINGS.RECIPE_DESC.PROPELOMATIC = "Включи и поймешь"
STRINGS.NAMES.CHRONOFLUX = "Cosmiguration Artifact"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHRONOFLUX = "Looks scientifically apocalyptic."
STRINGS.RECIPE_DESC.CHRONOFLUX = "A complex form of clockwork."
STRINGS.NAMES.ACCOMPLISHRINE = "Accomploshrine "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ACCOMPLISHRINE = "I want to use it, and I want the world to know that I did."
STRINGS.RECIPE_DESC.ACCOMPLISHRINE = "A timer for speed runners."
STRINGS.CHARACTERS.GENERIC.ACCOMPLISHRINESUCCESS = "Lets start the grind!"
STRINGS.NAMES.CRAFTERCHEST = "Crafting Chest "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRAFTERCHEST = "This will come in handy when doing handiwork."
STRINGS.RECIPE_DESC.CRAFTERCHEST = "A chest built by a builder, for a builder. (max 1 per shard)"
STRINGS.NAMES.CHASNI_WINONA_BATTERY = "Wireless Battery "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINONA_BATTERY = "Neat! Now I don’t have to trip over cables."
STRINGS.RECIPE_DESC.CHASNI_WINONA_BATTERY = "A marvel of modern convenience."
STRINGS.NAMES.CHASNI_BANNER_MISS = "Dance Invitation Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_MISS = "I feel oddly nimble around this."
STRINGS.RECIPE_DESC.CHASNI_BANNER_MISS = "Stay light on your feet!"
STRINGS.NAMES.CHASNI_BANNER_XP = "Community Spirit Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_XP = "Let's all get better, together."
STRINGS.RECIPE_DESC.CHASNI_BANNER_XP = "Teamwork makes the dream work."
STRINGS.NAMES.CHASNI_BANNER_REPAIR = "Winona's Scrappy Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_REPAIR = "Scrap’s still got value!"
STRINGS.RECIPE_DESC.CHASNI_BANNER_REPAIR = "Patch it up with good vibes and bolts."
STRINGS.NAMES.CHASNI_BANNER_MOON = "Wagstaff's Mentorship Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_MOON = "Wagstaff sure knew how to help folks bounce back."
STRINGS.RECIPE_DESC.CHASNI_BANNER_MOON = "A legacy of the brilliant mind."
STRINGS.NAMES.CHASNI_BANNER_SHADOW = "Charlie's Sisterhood Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_SHADOW = "She’s still pulling the strings, I see."
STRINGS.RECIPE_DESC.CHASNI_BANNER_SHADOW = "A gift from the unseen matron."
-- WALTER
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "Увеличительное стекло"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "Неплохой инструмент для исследования"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "Наука ждет!"
STRINGS.ACTIONS.CHASNI_RESEARCH = "Изучить"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "Я изучал это уже недавно."
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "Я уже изучал это."
STRINGS.NAMES.WETPAPER = "Wet Papper"
STRINGS.RECIPE_DESC.WETPAPER = "Drenched papyrus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "For wiping an error encountered along our research journey."
STRINGS.ACTIONS.CHASNI_WIPE = "Wipe"
STRINGS.NAMES.CAMPINGBAG = "Рюкзак"
STRINGS.RECIPE_DESC.CAMPINGBAG = "Мешок для кемпингов."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "Много карманов не бывает!"
STRINGS.NAMES.ADVENTURE_HAT = "Пробковый шлем "
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "Отличная шляпа путешественника."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "Отличная шляпа путешественника."
STRINGS.NAMES.CHASNI_SLINGSHOT_SPLITSHOT = "Splitshot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_SPLITSHOT = "BFS slingshot"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_SPLITSHOT = "Peeeeew peeeeew!"
STRINGS.NAMES.CHASNI_SLINGSHOT_GEREMINATE = "Multishot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_GEREMINATE = "DFS slingshot."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_GEREMINATE = "Pew pew pew pew pew!"
-- AMMO
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_BOMB = "Explosive Rounds"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_BOMB = "This goes boom!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_BOMB = "Blast off!"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_EGG = "Hatchling Rounds"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_EGG = "There's a bird inside"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_EGG = "Will it hatch?"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_PILLS = "Pills"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_PILLS = "For aiding your friends in battle"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_PILLS = "This taste bitter."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_LUNAR = "Lunar Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_LUNAR = "Made from rnlightened Pebblestones"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_LUNAR = "Such small cobbles contains huge Moon power."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_SHADOW = "Shadow Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_SHADOW = "Made from benighted Pebblestones"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_SHADOW = "Such small cobbles contains huge Shadow power."
-- WX
STRINGS.NAMES.CHASNI_WX78_SCANNER = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_ITEM = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_SUCCEEDED = "Bio Scanalyzer Pro"
STRINGS.RECIPE_DESC.CHASNI_WX78_SCANNER_ITEM = "J1M1 successor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.GENERIC = "His name is James."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.HUNTING = "Get that data! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.SCANNING = "Seems like it's found something."
STRINGS.NAMES.WX78MODULE_CHASNI_SAVE = "Save-guard circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SAVE = "A guardian angel for inanimate objects?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SAVE = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_EXP = "Experience circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_EXP = "Enhanced AI for a faster experience"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_EXP = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_ACHIEV = "Achievist circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_ACHIEV = "Intended for the high-achieving robots"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_ACHIEV = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SOUL = "Gestalt circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SOUL = "This is said to draw in the souls of the moon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SOUL = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SPEAR = "Lunar Spear circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SPEAR = "The lunar spear come to attacc"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SPEAR = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_MONSTER = "Shadow circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_MONSTER = "Ward away the shadows"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_MONSTER = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_SHIELD = "Dark Shield circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_SHIELD = "The dark shield come to protecc"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_SHIELD = "So much science packed into one tiny gizmo."
-- WARLY
STRINGS.NAMES.CHEFHAT = "Поварской колпак"
STRINGS.RECIPE_DESC.CHEFHAT = "Вид настоящего профессионала."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "Шляпа Гордона?"
STRINGS.NAMES.CHEFPACKRED = "Красный мешочек шефа"
STRINGS.RECIPE_DESC.CHEFPACKRED = "Освежи свои блюда."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "Красный мешок поварских трюков!"
STRINGS.NAMES.FRYINGPAN = "Сковорода"
STRINGS.RECIPE_DESC.FRYINGPAN = "Для приготовления деликатесов."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "Великолепный запах."
STRINGS.NAMES.BENTOBOX = "Bento Box"
STRINGS.RECIPE_DESC.BENTOBOX = "A tidy little lunchbox. How organized!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BENTOBOX = "Who doesn't love a boxed meal?"
STRINGS.ACTIONS.CHASNI_BOX = "Put Inside"
-- FOOD
STRINGS.NAMES.CHASNI_PORTABLEGRILLER_ITEM = "Portable Griller"
STRINGS.RECIPE_DESC.CHASNI_PORTABLEGRILLER_ITEM = "Culinary experts adept in diverse cuisines, crafting authentic traditional recipes."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.GENERIC = "Lemme cook!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.DONE = "Smells insanely good! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_LONG = "That meal is going to take a while."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_SHORT = "It'll be ready in no-time! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.EMPTY = "I bet there's nothing in there."
STRINGS.NAMES.CHASNI_MOONCAKE = "Bīng Pí Yuè Bǐng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOONCAKE = "A Chinese dessert enjoyed during the Moon Festival"
STRINGS.NAMES.CHASNI_BALUT = "Balut"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BALUT = "Filipino's boiled duck embryo"
STRINGS.NAMES.CHASNI_POPCORN = "Garret Popcorn"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POPCORN = "A Gourmet popcorn from Chicago"
STRINGS.NAMES.CHASNI_BRIGADEIRO = "Brigadeiro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRIGADEIRO = "Brazilian special's chocolate bonbons"
STRINGS.NAMES.CHASNI_TUMPENG = "Tumpeng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TUMPENG = "Indonesian cone-shaped rice dish"
STRINGS.NAMES.CHASNI_KYIVCAKE = "Kievsky"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KYIVCAKE = "Ukrainian butter-filled cakes"
STRINGS.NAMES.CHASNI_EMPANADAS = "Empanadas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EMPANADAS = "Latin American savory pastries"
STRINGS.NAMES.CHASNI_KIMCHI = "Ogórki kiszone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KIMCHI = "Polish pickled cucumbers"
STRINGS.NAMES.CHASNI_ANZAC = "Anzac Biscuits"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANZAC = "Australian and  New Zealand sweet oat cookies"
STRINGS.NAMES.CHASNI_MOPANE = "Mopane stew"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOPANE = "An eccentric African delicacy"
-- SONG
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Stanza Bonanza"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Soak up your tools with more charges."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_RECHARGE = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_RECHARGE_BUFF = "\"Get all the strength thru melody\""
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "Interrupted Leitmotif"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "No encore today."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_STOPMOVE_BUFF = "\"Strong verbose poetry, dazed audience\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_LUNAR = "Selemene Serenades"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_LUNAR = "For the service of Selemene."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_LUNAR = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_LUNAR_BUFF = "\"The moon waxes, and my mercy wanes\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Requiem of Sonnets"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Demonic tunes that consume your soul"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_SHADOW = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_SHADOW_BUFF = "\"Ozh gluth izh. Arkosh izh-domosh.\""
STRINGS.NAMES.CHASNI_BATTLESONG_SAILOR = "Hymns of the Pirates"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_SAILOR = "Batten the hatches!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_SAILOR = "only_used_by_wathgrithr "
STRINGS.NAMES.CHASNI_BATTLESONG_LIGHTNING = "Energized Overtune"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_LIGHTNING = "Core of a grand opera!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_LIGHTNING = "only_used_by_wathgrithr "
STRINGS.NAMES.SONGFOLDER = "Папка с нотами"
STRINGS.RECIPE_DESC.SONGFOLDER = "Полна мелодии"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "Я не могу услышать звук отсюда"
-- BOOK
STRINGS.NAMES.CHASNI_BOOK_GATHER = "Автоматизация 101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = "Лишает ручного труда."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "Work smarter not harder."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "Пропавшая девушка"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "Made of teleportation scrolls tapped together"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "Куда я попаду?"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "Соревновательное программирование 3"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "Легенды гласят, что эта книга защитит тебя от монстров."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "I feel save"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "The Darkhold"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = "Where knowledge meets damnation.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = "A cursed tome, promising power at a perilous price."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "Book of the Vishanti"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "Wisdom and protection intertwined."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "A beacon of light against the darkness"
STRINGS.NAMES.BOOKPACK = "Рюкзак для книг"
STRINGS.RECIPE_DESC.BOOKPACK = "Рай для библиотекаря."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK = "Full of knowledge"
-- WATCHES
STRINGS.NAMES.WATCHCASE = "Футляр для часов"
STRINGS.RECIPE_DESC.WATCHCASE = "Контейнер для твоих часов"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "Сохраняет антикварные часы в безопасности"
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "Цветущие часы"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "Прямо как весной."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "Использовалось только Вандой"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "Нет времени! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "Уверен там куча интересного внутри "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "Еще не время! "
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "Опаленные часы"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "Полезно в летнее время."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "Использовалось только Вандой"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "Нет времени!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "Уверен там куча интересного внутри "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "Еще не время! "
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "Испорченные часы"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "Никогда не порть течение времени."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "Использовалось только вандой"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = "Нет времени!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "Уверен там куча интересного внутри "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "Еще не время! "
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "Легко разбираемые часы"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "Вещь которую невозможно собрать."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "Использовалось только вандой"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "Нет времени!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "Уверен там куча интересного внутри "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "Еще не время! "
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "Часы от протечек"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "Никогда не хорошее время, чтобы утонуть."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "Использовалось только Вандой"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "Нет времени!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "Уверен там куча интересного внутри "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "Еще не время! "
STRINGS.NAMES.CHASNI_POCKETWATCH_REFRESHER = "Refresher Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REFRESHER = "If waiting isn't your cup of tea."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REFRESHER_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REFRESHER_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_MULTIVERSE = "Multiverse Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_MULTIVERSE = "Infinite timelines, infinite possibilities."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.RECHARGING = "It's not the time yet! "
-- PERSEPHONE BLESSING 
STRINGS.NAMES.NATURE_HAT = "Лесная корона"
STRINGS.RECIPE_DESC.NATURE_HAT = "Символ смотрителя леса."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "Ощущается более натуральной"
STRINGS.NAMES.NATURE_STAFF = "Посох фотосинтеза"
STRINGS.RECIPE_DESC.NATURE_STAFF = "Посох омолаживания и роста."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "Используется для призыва лечащих духов леса."
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "Я не имею благословения от самой Персефоны."
STRINGS.NAMES.WORMWOOD_SALVE = "Слизь Вормвуда"
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "Из какой части тела оно пришло?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "Скользкое и вонючее"
STRINGS.NAMES.BRAMBLETOWER = "Колючая башня"
STRINGS.RECIPE_DESC.BRAMBLETOWER = "Дерево защитника энтов"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "Никогда не знаешь точно когда и кому нужна защита."
STRINGS.NAMES.BRAMBLECHEST = "Колючий сундук"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "Сундук с встроенной анти-воровской системой"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "Хорошо защищенное хранилище."
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "Шлем нижнего мира"
STRINGS.RECIPE_DESC.HELL_HAT = "Головной убор из ада."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "Сильный шлем мертвых."
STRINGS.NAMES.HELL_ARMOR = "Демоническая мантия"
STRINGS.RECIPE_DESC.HELL_ARMOR = "Выкованная в глубинах."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "Безупречная мантия, которая питается борьбой, чтобы усилить своего владельца."
STRINGS.NAMES.HELL_STAFF = "Скипетр Глаза Саурона"
STRINGS.RECIPE_DESC.HELL_STAFF = "Символ Темного Лорда."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "Не смотри в глаз!"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "Нужно больше адской энергии."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "Я не имею благословения от самого Аида."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "Я не вижу достойного противника."
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "Морская корона"
STRINGS.RECIPE_DESC.WATER_HAT = "Сделана из морских вещей"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "Что за опасно выглядящая корона"
STRINGS.NAMES.WATER_SPEAR = "Трезубец Нептуна"
STRINGS.RECIPE_DESC.WATER_SPEAR = "Разбрызгивает немного океанской воды"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "Мне интересно насколько этот артефакт стар?"
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "Мерм защитник"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "Лучше даже не подходить."
STRINGS.NAMES.CHASNI_FLUFFY = "Fluffy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "The web it weaves is as soft as a cloud!"
STRINGS.NAMES.DEER_ORANGE = "Олень с оранжевым самоцветом"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "Им управляет этот монстр!"
STRINGS.NAMES.DEER_YELLOW = "Олень с желтым самоцветом"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "Им управляет этот монстр!"
STRINGS.NAMES.DEER_GREEN = "Олень с зеленым самоцветом"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "Им управляет этот монстр!"
STRINGS.NAMES.DEER_PURPLE = "Purple Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "It's being controlled by that beast!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "Enchanted Loot Stash"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = "What dark treasures lie within?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "Golden Stag Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "What wonders will you reveal?"
STRINGS.NAMES.CHASNI_KLAUS = "Золотой Клаус"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "Что это за чертовщина!"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "Ancient Ink Blight"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "Metaphisical end-ity."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "Lava Pool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = "A bit hot for my tastes."
STRINGS.NAMES.CHASNI_SEALNADO = "Sealnado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALNADO = "I thought it was strangely windy around here."
STRINGS.NAMES.CHASNI_SEAL = "Seal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL = "D'aww."
STRINGS.NAMES.CHASNI_ANCIENT_HULK = "Iron Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_HULK = "I regret causing that."
STRINGS.NAMES.CHASNI_HULK_ASSEMBLY = "????"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_ASSEMBLY = "Well that's cool."
STRINGS.NAMES.CHASNI_HULK_SPIDER = "Hulk Ribs"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_SPIDER = "What is that thing?"
STRINGS.NAMES.CHASNI_HULK_CLAW = "Hulk Arm"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_CLAW = "Its an unusual tech."
STRINGS.NAMES.CHASNI_HULK_LEG = "Hulk Leg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_LEG = "Is that a leg?"
STRINGS.NAMES.CHASNI_HULK_HEAD = "Hulk Head"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_HEAD = "Cant decide if its futuristic or ancient"
STRINGS.NAMES.CHASNI_BASALT = "Basalt Eruption"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BASALT = "A rock infused with other rocks."
STRINGS.NAMES.CRABQUEEN = "Crab Queen"
STRINGS.NAMES.CHASNI_FIRECRABKING_CLAW = "Fire Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FIRECRABKING_CLAW = "Let's freeze it."
STRINGS.NAMES.CHASNI_WATERCRABKING_CLAW = "Water Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCRABKING_CLAW = "It seems vulnerable to electric damage."
STRINGS.NAMES.CHASNI_ICECRABKING_CLAW = "Ice Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICECRABKING_CLAW = "Let's burn it."
STRINGS.NAMES.CHASNI_ELECTRICCRABKING_CLAW = "Electric Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICCRABKING_CLAW = "Drenching it might cause a short circuit."
STRINGS.NAMES.CHASNI_SHADOWCRABKING_CLAW = "Shadow Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SHADOWCRABKING_CLAW = "Only the insane people can defeat it."
STRINGS.NAMES.CHASNI_LUNARCRABKING_CLAW = "Lunar Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_LUNARCRABKING_CLAW = "I must maintain my sanity to defeat it."

STRINGS.NAMES.GRONEHOG_SNOW = "Snow Gronehog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GRONEHOG_SNOW = "Its little body covered in snow."
STRINGS.NAMES.GRONEHOG_SAND = "Sand Gronehog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GRONEHOG_SAND = "Its little body covered in sand."
STRINGS.NAMES.CHASNI_PLASMABLOB = "Zapperpillar"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB = "Creature with full energy charge."

STRINGS.NAMES.CHASNI_WARGFANT = "Коаловарг"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "Это варг или коалослон?"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "Щелкающий дракон"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "Гибрид растения и дракона"
STRINGS.NAMES.CHASNI_SLIP = "Сон"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "Посмотри на это! Демон моего сонного паралича."
STRINGS.NAMES.CHASNI_SLIPSTOR = "Сонник"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "Маленький демон из сонного паралича."
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "Летняя птшшшшшк"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "Теплокровные птицы/"
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "Зимняя птшшшшшк"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "Холоднокровные птицы."
STRINGS.NAMES.CHASNI_BLACKFLY = "Большая Черная Муха"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "Это огромная муха!"
STRINGS.NAMES.CHASNI_FROG_POISON = "Ядовитая лягушка"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "Неплохо выглядит."
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "Ядовитый комар"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "Необычный маленький кровосос."
STRINGS.NAMES.CHASNI_SPIDER_POISON = "Ядовитый паук"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "Ненавижу пауков."
STRINGS.NAMES.CHASNI_GIANTGRUB = "Огромная гусеница"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "Я никуда не пойду около нее"
STRINGS.NAMES.CHASNI_WEEVOLE = "Долгоносик"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "Не суй свой нос куда не надо"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "Паук Годзилла"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "Это слишком высоко"
STRINGS.NAMES.CHASNI_CROCODOG = "Крокопес"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "Я бы лучше не видел его."
STRINGS.NAMES.CHASNI_WATERCROCODOG = "Синий крокопес"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "Пахнет как мокрая собака."
STRINGS.NAMES.CHASNI_POISONCROCODOG = "Желтый крокопес"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "Какими ядовитыми цветами он питался?"
STRINGS.NAMES.CHASNI_PANGOLDEN = "Pangolden"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN = "It likes rich food."
STRINGS.NAMES.CHASNI_ADULTFLYTRAP = "Snaptooth Flytrap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ADULTFLYTRAP = "Science could not have done this."
STRINGS.NAMES.CHASNI_GRABBINGVINE = "Hanging Vine"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRABBINGVINE = "Always hanging around."
STRINGS.NAMES.CHASNI_TREEGUARD = "Palm Treeguard"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TREEGUARD = "Someone gimme a hand with this palm!"
STRINGS.NAMES.CHASNI_HIPPOPOTAMOOSE = "Hippopotamoose"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPOPOTAMOOSE = "Large and pointy-headed."
STRINGS.NAMES.CHASNI_WATERBISHOP = "Floaty Boaty Bishop"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERBISHOP = "Electricity and water? That's not a good mix!"
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "Старейшая мандрагора"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "Большая и крикливая."
STRINGS.MANDRAKEMAN_BATTLECRY = {
    "ROT!",
    "SOIL!",
    "COMPOST!",
    "MOLD",
}
STRINGS.MANDRAKEMAN_MANDRAKE_BATTLECRY = {
    "THIEF!",
    "ROBBER!",
    "CROOK!",
    "CHEAT!",
}
STRINGS.MANDRAKEMAN_GIVEUP = {
    "WHAT DOING?",
    "TIRED",
    "SLEEPY",
    "WORN",
}
-- NEW ITEM
STRINGS.NAMES.DIRTPILE_BOSS = "Необычайно подозрительная кучка грязи"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "Это кучка грязи... или это ОН?"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "След"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "След оставленный едой. Я имею ввиду... животным."
STRINGS.NAMES.JELLYBEAN_YELLOW = "Желтый желейный боб"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "На половину желтое желе, на половину желтый боб."
STRINGS.NAMES.JELLYBEAN_GREEN = "Зеленый желейный боб"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = "На половину зеленое желе, на половину зеленый боб."
STRINGS.NAMES.JELLYBEAN_RED = "Красный желейный боб"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = "На половину красное желе, на половину красный боб."
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "Навозная куча"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "Без слов"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "Oh no! the birdddd just make a poo-lution",
    DESTORY = {
        DONE = "Phew, it seems that was the last one!",
        NOTDONE1 = "One poop gone, ",
        NOTDONE2 = " more to go", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "Отравленные гланды"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "Ты можешь приготовить это, что бы сделать антидот."
STRINGS.NAMES.POISON_ANTIDOTE = "Антидот"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "Магическая смесь способная излечить любой смертельный яд."
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "Venomous Switcherdoodle"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "Guaranteed to have a killer taste!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "Who wants a cookie?"
STRINGS.NAMES.CHASNI_RO_BIN = "Ro Bin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "Carryin' bird."
STRINGS.NAMES.CHASNI_ROBIN_STONE = "Ro Bin Gizzard Stone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "How does this even happen?"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "Stone Egg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "Perhaps I should incubate this."
STRINGS.NAMES.CHASNI_ICYWEED = "Icy Tumbleweed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICYWEED = "A frozen Tumbleweed."

-- NEW RoG item
STRINGS.NAMES.CHASNI_COCOONTREE = "Cocoon Tree"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREE = "I prefer fruit producing tree."
STRINGS.NAMES.CHASNI_COCOONTREESEED = "Cocoon Tree Seed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREESEED = "It's an odd seed."

STRINGS.NAMES.CHASNI_SNAPDRAGON_PETAL = "Pink Petal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_PETAL = "What an alluring fragrance."
STRINGS.NAMES.CHASNI_SNAPDRAGON_SEED = "Snap Dragon Seed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_SEED = "I shall plant this."
STRINGS.NAMES.CHASNI_SNAPDRAGON_FLOWER = "Snap Dragon Flower"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_FLOWER = "It's full of nectar."
STRINGS.NAMES.UPGRADED_FARMPLOT = "Enchanted Farm"
STRINGS.RECIPE_DESC.UPGRADED_FARMPLOT = "Grows seeds auto-magically"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FARMPLOT = "Go plants go!"
STRINGS.NAMES.MEDICALKIT = "Med-Kit"
STRINGS.RECIPE_DESC.MEDICALKIT = "Essential medical gear for immediate care."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MEDICALKIT = "Contains a life-saving equipment collection"
STRINGS.NAMES.CHASNI_REPAIRKIT = "Tool Box"
STRINGS.RECIPE_DESC.CHASNI_REPAIRKIT = "Essential set of tools."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_REPAIRKIT = "This is handy."

STRINGS.NAMES.CHASNI_WARGFANT_FUR = "Wargfant Fur"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_FUR = "It conveys a sense of foreboding."
STRINGS.NAMES.CHASNI_WARGFANT_TOOTH = "Huge Hound's Tooth"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_TOOTH = "It's Piercing!"
STRINGS.NAMES.UPGRADED_BATBAT = "Cursed Bat Bat"
STRINGS.RECIPE_DESC.UPGRADED_BATBAT = "A mighty bat bat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BATBAT = "Interesting. This weapon appears to be alive."
STRINGS.NAMES.ROTTENPACK = "Rottenpack"
STRINGS.RECIPE_DESC.ROTTENPACK = "Infused with dark energies."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ROTTENPACK = "Looks like something you'd find in a garbage heap."

STRINGS.NAMES.CHASNI_GRUB_JAW = "Grub Jaw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_JAW = "Sharper than a blade."
STRINGS.NAMES.CHASNI_GRUB_SKULL = "Grub Skull"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_SKULL = "Harder than a shield."
STRINGS.NAMES.UPGRADED_SHOVEL = "Grovel"
STRINGS.RECIPE_DESC.UPGRADED_SHOVEL = "A mighty shovel"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL = "There's a lot going on underground."
STRINGS.NAMES.UPGRADED_SHOVEL_GROUND = "Temporary Sinkhole"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL_GROUND = "I bet there's all sorts of things to discover down there."
STRINGS.NAMES.UPGRADED_MINERHAT = "Majer Hat"
STRINGS.RECIPE_DESC.UPGRADED_MINERHAT = "A mighty miner hat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_MINERHAT = "A hands-free way to brighten your day."

STRINGS.NAMES.CHASNI_EXORT_FEATHER = "Exort Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EXORT_FEATHER = "Exort Tri-Solar!"
STRINGS.NAMES.CHASNI_QUAS_FEATHER = "Quas Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_QUAS_FEATHER = "Quas Frigoris!"
STRINGS.NAMES.UPGRADED_AMULET = "Exort Amulet"
STRINGS.RECIPE_DESC.UPGRADED_AMULET = "Sadron's Protracted Frisson."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_AMULET = "I feel Toasty."
STRINGS.NAMES.UPGRADED_BLUEAMULET = "Quas Amulet"
STRINGS.RECIPE_DESC.UPGRADED_BLUEAMULET = "Harlek's Incantation of Incineration."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BLUEAMULET = "I feel Frosty."
STRINGS.NAMES.VOLCANIC_HAT = "Volcano hat"
STRINGS.RECIPE_DESC.VOLCANIC_HAT = "As hot as fire."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOLCANIC_HAT = "This boils my head."
STRINGS.NAMES.ARCTIC_HAT = "Iceberg Circlet"
STRINGS.RECIPE_DESC.ARCTIC_HAT = "As cold as ice."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARCTIC_HAT = "Keeping my head cool."
STRINGS.NAMES.UPGRADED_FEATHERHAT = "Deluxe Feather Hat"
STRINGS.RECIPE_DESC.UPGRADED_FEATHERHAT = "A gown for your head."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FEATHERHAT = "I AM THE LEADER OF THE BIRDS!"
STRINGS.NAMES.POOFAN = "Foo~"
STRINGS.RECIPE_DESC.POOFAN = "Clean the poolution."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POOFAN = "Let's clean the world."
STRINGS.CHARACTERS.GENERIC.POOFAN_NO_DUNGPILE = "The world is free from poolution."

STRINGS.NAMES.CHASNI_PANGOLDEN_SCALE = "Golden Scale"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN_SCALE = "I am rich!"
STRINGS.NAMES.ARMORGOLD = "Golden Scalemail"
STRINGS.RECIPE_DESC.ARMORGOLD = "Armor with goldy temper"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARMORGOLD = "Gold mail!"
STRINGS.NAMES.UPGRADED_FENCEROTATOR = "Golden Fencing Sword"
STRINGS.RECIPE_DESC.UPGRADED_FENCEROTATOR = "A sword, used for fencing."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FENCEROTATOR = "Enguard! Re-post!"
STRINGS.NAMES.UPGRADED_BOOMERANG = "Doomerang"
STRINGS.RECIPE_DESC.UPGRADED_BOOMERANG = "This will probably come back to bite me later."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOOMERANG = "Your doom is inevitable."

STRINGS.NAMES.CHASNI_HIPPO_ANTLER = "Hippopotamoose Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_ANTLER = "Well, it'd make a good hat rack."
STRINGS.NAMES.CHASNI_HIPPO_SKIN = "Hippopotamoose Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_SKIN = "Well, it'd make a good hat."
STRINGS.NAMES.OAR_STOPPER = "Anch-Oar"
STRINGS.RECIPE_DESC.OAR_STOPPER = "Like a portable anchor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.OAR_STOPPER = "Designed for cessation, not propulsion"

STRINGS.NAMES.TRAP_FLYTRAP = "Pakkun"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRAP_FLYTRAP = "Aw, what a cute little plant!"
STRINGS.NAMES.DUG_TRAP_FLYTRAP = "Pakkun trap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUG_TRAP_FLYTRAP = "I should find a place to put it."
STRINGS.NAMES.CHASNI_GAS = "LPG"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GAS = "This looks explosive."

STRINGS.NAMES.CHASNI_PALMTREEGUARD_LOG = "Palm Log"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PALMTREEGUARD_LOG = "A bit more sturdy than usual log."
STRINGS.NAMES.UPGRADED_BOAT_ITEM = "Reinforced Boat Kit"
STRINGS.RECIPE_DESC.UPGRADED_BOAT_ITEM = "Let the ocean be your domain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT_ITEM = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_BOAT = "Reinforced Boats"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_TREASURECHEST = "Spacious Chest"
STRINGS.RECIPE_DESC.UPGRADED_TREASURECHEST = "A spacious container."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_TREASURECHEST = "It's a bigger trunk for more junk."

STRINGS.NAMES.CHASNI_CROCODOG_SKIN = "Crocodog Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG_SKIN = "This'll be good as a designer bags."
STRINGS.NAMES.CROCKIT = "Crock Kit"
STRINGS.RECIPE_DESC.CROCKIT = "Durable dock kit"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCKIT = "No i can build a dock everywhere."
STRINGS.NAMES.CROCPACK = "Expensive leather bag"
STRINGS.RECIPE_DESC.CROCPACK = "All in 1 fashion and protection"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCPACK = "Its not cruelty if they bite you first."

STRINGS.NAMES.CHASNI_SLIPSTOR_FUR = "Slipstor Fur"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR_FUR = "Soft velvety touch!"
STRINGS.NAMES.UPGRADED_CATCOONHAT = "MystiCat Cap"
STRINGS.RECIPE_DESC.UPGRADED_CATCOONHAT = "For those who value warm cuddly friends."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_CATCOONHAT = "Magical Ears hat!"
STRINGS.NAMES.CHASNI_KITCOON_HEALER = "Cleric Kitten"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KITCOON_HEALER = "Awwwww!"
STRINGS.NAMES.UPGRADED_WHIP = "Beastmaster's Whip"
STRINGS.RECIPE_DESC.UPGRADED_WHIP = "A beast-commanding lash."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_WHIP = "Its echoing lash, taming the creatures to obedience."
STRINGS.NAMES.SLIPSCRAFT = "Slipscraft"
STRINGS.RECIPE_DESC.SLIPSCRAFT = "Made out of the softest fur."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SLIPSCRAFT = "Warm my neck, and my soul."

STRINGS.NAMES.CHASNI_PLASMABLOB_BLOB = "Electrict Blob"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB_BLOB = "Have electric currents inside."
STRINGS.NAMES.BLOB_LANTERN = "Light Blob"
STRINGS.RECIPE_DESC.BLOB_LANTERN = "Light the way."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BLOB_LANTERN = "Looks squishy."
STRINGS.NAMES.CHASNI_ELECTRICDART = "Shock Dart"
STRINGS.RECIPE_DESC.CHASNI_ELECTRICDART = "Will shock you."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICDART = "This is a shocking discovery."

STRINGS.NAMES.DARK_BEEGUARD = "Cursed Grumble Bee"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DARK_BEEGUARD = "Oh. Creepy Buzz"

STRINGS.NAMES.CHASNI_ANCIENT_REMNANT = "Ancient Tatters"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_REMNANT = "A potent fragment of a shadowy figure."
STRINGS.NAMES.CHASNI_SEAL_FUR = "Wex Wool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL_FUR = "Wex magnelectros!"
STRINGS.NAMES.CHASNI_HULK_METALBIT = "Hulk Chunk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_METALBIT = "Futuristic!"

STRINGS.NAMES.CHASNI_WOODENPIGSTATUE = "Wooden Pig Statue"
STRINGS.RECIPE_DESC.CHASNI_WOODENPIGSTATUE = "A perfect give for the king"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WOODENPIGSTATUE = "His majesty might appreciate it."
STRINGS.NAMES.CHASNI_WINDCONCH = "Wind Conch"
STRINGS.RECIPE_DESC.CHASNI_WINDCONCH = "Whisper a gentle wind into it, and brace for the hurricane!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINDCONCH = "I can hear the wind trapped within."
STRINGS.NAMES.CHASNI_BIRDWHISTLE = "Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLE = "For hunting and what not"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLE = "It produces a sound that beckons beasts."
STRINGS.NAMES.CHASNI_BIRDWHISTLECORRUPTED = "Nightmarish Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLECORRUPTED = "For hunting(?) or being hunted?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLECORRUPTED = "It has a most haunting sound."
STRINGS.NAMES.TRINKET_CHASNI_1 = "Mini Arcade"
STRINGS.RECIPE_DESC.TRINKET_CHASNI_1 = "A pocket arcade."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRINKET_CHASNI_1 = "Looks futuristic, but sounds retro."
STRINGS.NAMES.HULKGLOVES = "Robot Arm"
STRINGS.RECIPE_DESC.HULKGLOVES = "Shot lasers."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HULKGLOVES = "Looks futuristic, but feels dangerous."
STRINGS.NAMES.HULKHAT = "Robot Headgear"
STRINGS.RECIPE_DESC.HULKHAT = "Protective device from the future."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HULKHAT = "Looks futuristic, but smells funny."
STRINGS.NAMES.UPGRADED_ICEBOX = "Spacious Ice Box"
STRINGS.RECIPE_DESC.UPGRADED_ICEBOX = "A spacious cold container."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_ICEBOX = "It's a bigger space for your taste."
STRINGS.NAMES.PONDSTRUCTION = "Pondstruction"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PONDSTRUCTION = "Nah, let's finish this later."
STRINGS.NAMES.PONDSTRUCTION_PLANS = "Pondstuction Plan"
STRINGS.RECIPE_DESC.PONDSTRUCTION_PLANS = "A plan for magical pond."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PONDSTRUCTION_PLANS = "Backyard pond is the dream!"
STRINGS.NAMES.UPGRADED_POND = "Magical Pond"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_POND = "Wait, is that a rare fish!?"
STRINGS.NAMES.TINKERTOWER = "Tinker Workshop"
STRINGS.RECIPE_DESC.TINKERTOWER = "Tinkering about"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TINKERTOWER = "Are you thinking what I'm thinking?"
STRINGS.ACTIONS.OPEN_CRAFTING.TINKERING = "Thinking"
STRINGS.UI.CRAFTING_STATION_FILTERS.TINKER_TOWER = "Tinker Tower"
STRINGS.UI.CRAFTING_FILTERS.TINKER_TOWER = "Tinker Tower"

STRINGS.NAMES.CHASNI_GEMPORTAL = "Prismatic Outpost"
STRINGS.RECIPE_DESC.CHASNI_GEMPORTAL = "Made out of vibrant colored rocks."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GEMPORTAL = "It has moon power in it."
STRINGS.CHASNI_GEMPORTAL_DESC = "Have {red} red, {blue} blue, {purple} purple, {green} green, {yellow} yellow, {orange} orange"
STRINGS.CHASNI_GEMPORTAL_DEF = "It has moon power in it"
STRINGS.NAMES.CHASNI_HEATER = "Electric heater"
STRINGS.RECIPE_DESC.CHASNI_HEATER = "A great heat source."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HEATER = "I can reheat my food with this."
STRINGS.NAMES.DUMBBELL_TINKER = "Tinker-Bell"
STRINGS.RECIPE_DESC.DUMBBELL_TINKER = "For training your brain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUMBBELL_TINKER = "This dumbell focus on muscle on your brain."
STRINGS.NAMES.CHASNI_SOLAR_PANEL = "Solar Panel"
STRINGS.RECIPE_DESC.CHASNI_SOLAR_PANEL = "Collect power from the sun."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SOLAR_PANEL = "Need the sun to recharge."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_SOLAR = "Solar energy is empty"
STRINGS.CHASNI_SOLAR_PANEL_DESC = "Solar battery is on {charge}"
STRINGS.NAMES.CHASNI_GEARS_CHARGED = "Charged Gears"
STRINGS.NAMES.CHASNI_GOGGLESSHOOT = "Sparktacles 200"
STRINGS.RECIPE_DESC.CHASNI_GOGGLESSHOOT = "Static shock focusing apparatus."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GOGGLESSHOOT = "Tiny spheres of static energy make a marvelous shocking projectile."
STRINGS.NAMES.AXE_AXE = "Axe/Axe"
STRINGS.RECIPE_DESC.AXE_AXE = "Tainted version of Lucy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.AXE_AXE = "Axe bring the Axe."

STRINGS.NAMES.CHASNI_BOOK_VOKER = "Ka'el Sacred Scriptures"
STRINGS.RECIPE_DESC.CHASNI_BOOK_VOKER = "Beacon of knowledge blazing out across a black sea of ignorance."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_VOKER = "Glorious invocation!"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ.FAIL_VOKER = "This spell works nowise!"
STRINGS.CHARACTERS.GENERIC.FAIL_VOKER = "This spell works nowise!"
STRINGS.NAMES.VOKER_FORGESPIRIT = "Forge Spirit"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_FORGESPIRIT = "Culween's Most Cunning Fabrications."
STRINGS.NAMES.VOKER_ICEWALL = "Ice Wall"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_ICEWALL = "Killing Wall of Koryx."
STRINGS.NAMES.WARF_EMITTER = "Waft Emitter"
STRINGS.RECIPE_DESC.WARF_EMITTER = "A provocative building."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARF_EMITTER = "Do we need to use this?"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_EMITTER_ITEM = "Can't attract using those."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_WARF_EMITTER_COOLDOWN = "It is not ready yet."

STRINGS.NAMES.CHASNI_SEALLOONS = "Balloonado"
STRINGS.RECIPE_DESC.CHASNI_SEALLOONS = "Can only be blown by a tornado."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALLOONS = "Much wealthier clown currency."
STRINGS.NAMES.BALLOON_CHASNI_RED = "Drilling Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_RED = "Filled with dense air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_RED = "To destroy the rocks or destroy by the rocks."
STRINGS.NAMES.BALLOON_CHASNI_YELLOW = "Egg Yolk Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_YELLOW = "Filled with balmy air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_YELLOW = "Hope they not hatched into monsters."
STRINGS.NAMES.BALLOON_CHASNI_GREEN = "Green Goop Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_GREEN = "Filled with poluted air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_GREEN = "Filled with green gas, what could it be?"
STRINGS.NAMES.BALLOON_CHASNI_BLUE = "Ice Pop Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_BLUE = "Filled with breezy air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_BLUE = "isn't it cold in here?"
STRINGS.NAMES.BALLOON_CHASNI_PURPLE = "Magical Leaf Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_PURPLE = "Filled with magical air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_PURPLE = "Call upon the nature."
STRINGS.NAMES.CHASNI_WEBBALL = "Silken Bola"
STRINGS.RECIPE_DESC.CHASNI_WEBBALL = "Sticky ball."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEBBALL = "I don't wanna touch that."
STRINGS.NAMES.HEALINGWARD = "Healing Ward"
STRINGS.RECIPE_DESC.HEALINGWARD = "Yurnero here."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HEALINGWARD = "The rituals learned at the Isle of Masks."
STRINGS.ACTIONS.CALLHEALINGWARD = "Toggle follower"

STRINGS.NAMES.CHASNI_SCOUTBADGES_ATTACK = "Merit Badges"
STRINGS.RECIPE_DESC.CHASNI_SCOUTBADGES_ATTACK = "Given to experienced scouts."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SCOUTBADGES_ATTACK = "This symbolize reliability."
STRINGS.NAMES.SOULAMULET = "Soul Amulet"
STRINGS.RECIPE_DESC.SOULAMULET = "Romanoff died for this."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SOULAMULET = "Holds the essence of departed souls."
STRINGS.NAMES.UPGRADED_GREENAMULET = "Production Amulet"
STRINGS.RECIPE_DESC.UPGRADED_GREENAMULET = "Craft with a freebie."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_GREENAMULET = "It gets even better!"
STRINGS.NAMES.PIPSPOOK_STAFF = "Ghostaff"
STRINGS.RECIPE_DESC.PIPSPOOK_STAFF = "Conduit for the departed."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PIPSPOOK_STAFF = "Why bother reversing the inevitable."
STRINGS.NAMES.CHASNI_READINGGLASSES = "Reading glasses"
STRINGS.RECIPE_DESC.CHASNI_READINGGLASSES = "Scholars accessory."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_READINGGLASSES = "Tiny glasses for tiny words."
STRINGS.NAMES.CHASNI_MERM_HAT = "Merm Capt Cap"
STRINGS.RECIPE_DESC.CHASNI_MERM_HAT = "Designed for fish people."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MERM_HAT = "Looks like something a soggy fish person would wear."

STRINGS.NAMES.WATCHPAINT = "Timeless Paintbrush"
STRINGS.RECIPE_DESC.WATCHPAINT = "A tool for expression."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHPAINT = "Adding color to this dreary world."
STRINGS.ACTIONS.CHASNI_PAINT = "Paint"
STRINGS.NAMES.WATCHPAINT_BLACK = "BLACK"
STRINGS.NAMES.WATCHPAINT_BLUE = "BLUE"
STRINGS.NAMES.WATCHPAINT_BROWN = "BROWN"
STRINGS.NAMES.WATCHPAINT_GRAY = "GRAY"
STRINGS.NAMES.WATCHPAINT_GREEN = "GREEN"
STRINGS.NAMES.WATCHPAINT_INDIGO = "INDIGO"
STRINGS.NAMES.WATCHPAINT_LIME = "LIME"
STRINGS.NAMES.WATCHPAINT_MINT = "MINT"
STRINGS.NAMES.WATCHPAINT_MOON = "MOON"
STRINGS.NAMES.WATCHPAINT_ORANGE = "ORANGE"
STRINGS.NAMES.WATCHPAINT_PINK = "PINK"
STRINGS.NAMES.WATCHPAINT_PURPLE = "PURPLE"
STRINGS.NAMES.WATCHPAINT_RED = "RED"
STRINGS.NAMES.WATCHPAINT_SHADOW = "SHADOW"
STRINGS.NAMES.WATCHPAINT_TOSCA = "TOSCA"
STRINGS.NAMES.WATCHPAINT_WHITE = "WHITE"
STRINGS.NAMES.WATCHPAINT_YELLOW = "YELLOW"
STRINGS.NAMES.WATCHPAINT_FLOWER = "FLOWER"
STRINGS.NAMES.WATCHPAINT_LOVE = "LOVE"
STRINGS.NAMES.WATCHPAINT_SMILE = "SMILE"
STRINGS.NAMES.WATCHPAINT_THUMB = "THUMB"
STRINGS.NAMES.WATCHPAINT_STAR = "STAR"
STRINGS.NAMES.WATCHPAINT_BALLOON = "BALLOON"
STRINGS.NAMES.WATCHPAINT_BUBBLE = "BUBBLE"
STRINGS.NAMES.WATCHPAINT_EGG = "EGG"
STRINGS.NAMES.WATCHPAINT_ROCKET = "ROCKET"
STRINGS.NAMES.WATCHPAINT_PLANE = "PLANE"
STRINGS.NAMES.WATCHPAINT_PLANT = "PLANT"
STRINGS.NAMES.WATCHPAINT_CACTUS = "CACTUS"
STRINGS.NAMES.WATCHPAINT_MERM = "MERM"
STRINGS.NAMES.WATCHPAINT_UNICORN = "UNICORN"

STRINGS.NAMES.WARLYPHONE = "Delivery Phone"
STRINGS.RECIPE_DESC.WARLYPHONE = "Feeds the needs."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARLYPHONE = "Someone hungry might call."
STRINGS.CHARACTERS.GENERIC.WARLYPHONE_FAIL = "Damn it, they're hung up already"
STRINGS.WARLYPHONE_NAMES = {"Milson.", "Millow.", "Marly.", "Malter.", "Minona.", "Milba.", "Milbur.", "Malani."}
STRINGS.WARLYPHONE_GREETINGS1 = {"Hi! I'm ", "Helo~ My name is ", "Yo! I'm ", "Sup! It's me ", "Bonjour, you can call me "}
STRINGS.WARLYPHONE_GREETINGS2 = {"Howdy! Can you deliver now?", "Greetings!", "Hiya!", "Hola~", "Hey there.", "Shalom.", "Assalamualaikum.", "Namaste.", "P"}
STRINGS.WARLYPHONE_ORDERS1 = {"I want ", "I would like ", "I was hoping to get ", "Kindly send ", "I'd like to request ", "I want to order ", "Send me "}
STRINGS.WARLYPHONE_ORDERS2 = {" please. I'm near ", " please. I'm next to ", " please. I am close to ", " sir. I'm next to ", " now. I'm near ", " ASAP! I'm next to "}
STRINGS.WARLYPHONE_ANNOUNCEMENT1 = "Delivery order : "
STRINGS.WARLYPHONE_ANNOUNCEMENT2 = " near "
STRINGS.ACTIONS.PICKUP_WARLYPHONE = "Pick Up Order"
STRINGS.NAMES.CUSTOMER_GOATMUM = "Mommy Goat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CUSTOMER_GOATMUM = "She looks hungry."
STRINGS.NAMES.CUSTOMER_GOATKID = "Goat Kid"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CUSTOMER_GOATKID = "He looks hungry."
STRINGS.CUSTOMER_DESC = "{gender} wanted {food}"

STRINGS.NAMES.WATER_CRABAMULET = "Mystic Water"
STRINGS.RECIPE_DESC.WATER_CRABAMULET = "A Mysterious Droplet."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_CRABAMULET = "This is so pure."
STRINGS.NAMES.PHASEBELL_SHADOW = "Provoke Bell"
STRINGS.RECIPE_DESC.PHASEBELL_SHADOW = "A Haunting toll."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PHASEBELL_SHADOW = "What a hellish sound."
STRINGS.NAMES.PHASEBELL_LUNAR = "Soothe Bell"
STRINGS.RECIPE_DESC.PHASEBELL_LUNAR = "A comforting chime."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PHASEBELL_LUNAR = "What a heavenly sound."

STRINGS.NAMES.CHASNI_CRAB_ELECTRICORGAN = "Electric Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_ELECTRICORGAN = "This one is jolty."
STRINGS.NAMES.CHASNI_CRAB_WATERORGAN = "Liquid Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_WATERORGAN = "This one is misty."
STRINGS.NAMES.CHASNI_CRAB_ICEORGAN = "Ice Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_ICEORGAN = "This one is shivery."
STRINGS.NAMES.CHASNI_CRAB_FIREORGAN = "Fire Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_FIREORGAN = "This one is scorchy."
STRINGS.NAMES.CHASNI_CRAB_SHADOWORGAN = "Shadow Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_SHADOWORGAN = "This one is murky."
STRINGS.NAMES.CHASNI_CRAB_LUNARORGAN = "Lunar Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_LUNARORGAN = "This one is glimmery."
STRINGS.NAMES.CRABSTAFF_ELECTRIC = "Charged Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_ELECTRIC = "The storm obeys."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ELECTRIC = "This will come as a shock!"
STRINGS.NAMES.CRABSTAFF_ELECTRICTURRET = "Electric Energy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ELECTRICTURRET = "Angry zap-zappy friends."
STRINGS.NAMES.CRABSTAFF_WATER = "Splash Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_WATER = "Fast, but soggy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_WATER = "Whoa! Teleportation! ...Wait, why am I all wet?."
STRINGS.NAMES.CRABSTAFF_ICE = "Winter's Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_ICE = "The cold numbs the pain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ICE = "Brrr! But hey, not dying is pretty nice."
STRINGS.NAMES.CRABSTAFF_FIRE = "Molten Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_FIRE = "Burn, baby, burn."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_FIRE = "Is like tiny fireball cannon."
STRINGS.NAMES.CRABSTAFF_SHADOW = "Underlord Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_SHADOW = "Step into the abyss... if you dare."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_SHADOW = "I’d prefer a safer mode of transit."
STRINGS.NAMES.CRABSTAFF_LUNAR = "Luminous Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_LUNAR = "Moon's blessings."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_LUNAR = "Huh. Saves me some duct tape, I guess."
STRINGS.ACTIONS.CASTSPELL_MAP = "Create Portal"
STRINGS.CHARACTERS.GENERIC.CRABSTAFF_ICE_FAIL = "No target to be saved"
STRINGS.NAMES.CRABSTAFF_SHADOW_PORTAL = "Fiend's Gate"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_SHADOW_PORTAL = "Shall i jump?"

-- Global string changes
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ = STRINGS.CHARACTERS.WICKERBOTTOM.ACTIONFAIL.READ

-- Global string addition 
-- Failed instant perk
STRINGS.CHARACTERS.GENERIC.ADDSTAT_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.REVIVEALL_FAILED = "There are no dead player."
STRINGS.CHARACTERS.GENERIC.LEVELUP_FAILED = "I dont have any experiences and level system."
STRINGS.CHARACTERS.GENERIC.MATERIAL_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.ROBINEGG_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.KILLHOUND_FAILED = "There are no hound nearby."
STRINGS.CHARACTERS.GENERIC.OPENRIFT_FAILED = "Rift cannot be oppened at this momment."
STRINGS.CHARACTERS.GENERIC.OPENRIFT_SUCCESS = "Rift has been opened!."

STRINGS.NAMES.TRINKETSLOT = "<THIS IS A BUG>"
