GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI = {
    ["complA"] = "完成成就 【",
    ["br2"] = "】",
    ["space"] = "   ",
    ["obt"] = "获得 ",
    ["points"] = " 分",
    ["br1"] = "【",
    ["viewA"] = "查看成就",
    ["viewR"] = "查看奖励",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "已完成: ",
    ["obta"] = "获得：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "暗影骑士:",
    ["sbish"] = "暗影主教:",
    ["srook"] = "暗影战车:",
    ["twin1"] = "Retinazor:",
    ["twin2"] = "Spazmatism:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "麋鹿鹅:",
    ["season2"] = "蚁狮:",
    ["season3"] = "熊獾:",
    ["season4"] = "巨鹿:",
    ["mutated1"] = "Varg:",
    ["mutated2"] = "Bearger:",
    ["mutated3"] = "Deerclops:",
    ["set"] = "设置",
    ["zoomI"] = "放大",
    ["zoomO"] = "缩小",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "成就点数",
    ["taskTitle"] = "Seasonal Tasks",
    ["levelTitle"] = "等级经验 (v7.0.4)",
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
    ["close"] = "关闭",
    ["resetR"] = "重置奖励",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "重置",
    ["resetinfo"] = "重置后将清空所有奖励并只返还 "..math.ceil(reset_refund_percentage*100).."% 的成就点数。 你还会受到暂时的血量上限惩罚。",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "食物",
    ["life"] = "生存",
    ["hurt"] = "Hurt",
    ["work"] = "工作",
    ["have"] = "拥有",
    ["stat"] = "Stat",
    ["bond"] = "交友",
    ["talk"] = "Talk",
    ["vile"] = "邪恶",
    ["slay"] = "诛戮",
    ["duel"] = "狩猎",
    ["boss"] = "首领",
    ["misc"] = "杂项",
    ["mile"] = "里程",
    ["task"] = "Task",
    ["attributes"] = "属性",
    ["abilities"] = "能力",
    ["expert"] = "技能1",
    ["expert2"] = "技能2",
    ["expert3"] = "技能3",
    ["crafting"] = "制作",
    ["single"] = "科学",
    ["global"] = "全局",
    ["attributelabels"] = "饥饿:\n精神:\n生命:\n伤害:\n防御:\n速度:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "升级不会影响到物品的基础属性值。\n此处显示的数值为计算所有加成后的数值。",
    ["availablePoints"] = "可用 点数: ",
    ["overallxp"] = "已获取经验值: ",
    ["eatkitschyidol"] = "俗气雕像清单",
    ["foodwarly"] = "沃利食物清单",
    ["feedwebber"] = "蜘蛛清单",
    ["giantplant"] = "巨大植物清单",
    ["glassmaker"] = "Giant Glasses",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "走过的地皮",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "消耗",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "美食家",
        ["description"] = "吃下 "..ach_lists.supereat.current.." 个食物",
        ["info"] = "吃掉了 "..ach_lists.supereat.current.." 个食物",
    },
    ["eathot"] = {
        ["name"] = "寒风瑟瑟",
        ["description"] = "在过冷状态吃下增温的食物",
        ["info"] = "在过冷状态吃下了增温的食物",
    },
    ["eatcold"] = {
        ["name"] = "夏日炎炎",
        ["description"] = "在过热状态吃下降温的食物",
        ["info"] = "在过热状态吃下了降温的食物",
    },
    ["eatmandrake"] = {
        ["name"] = "吃完一起躺板板",
        ["description"] = "吃下煮熟的曼德拉草",
        ["info"] = "吃到了煮熟的曼德拉草",
    },
    ["eatguardianhorn"] = {
        ["name"] = "手滑？",
        ["description"] = "吃下守护者之角",
        ["info"] = "吃掉了守护者之角",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "我的内心毫无波澜",
        ["description"] = "一分钟内吃下 "..ach_lists.eatmonsterlasagna.current.." 个怪物千层饼",
        ["info"] = "在一分钟内吃掉了 "..ach_lists.eatmonsterlasagna.current.." 个怪物千层饼！",
    },
    ["eatfavourite"] = {
        ["name"] = "美味",
        ["description"] = "吃下 "..ach_lists.eatfavourite.current.." 个角色最喜欢的食物",
        ["info"] = "吃掉了 "..ach_lists.eatfavourite.current.." 个角色最喜欢的食物",
    },
    ["eatgear"] = {
        ["name"] = "系统升级",
        ["description"] = "吃下 "..ach_lists.eatgear.current.." 个齿轮",
        ["info"] = "吃掉了 "..ach_lists.eatgear.current.." 个齿轮",
    },
    ["eatkitschyidol"] = {
        ["name"] = "“饭”困",
        ["description"] = "吃下所有俗气雕像",
        ["info"] = "吃了所有俗气雕像",
    },
    ["feedplayer"] = {
        ["name"] = "吃播",
        ["description"] = "给其他玩家喂食 "..ach_lists.feedplayer.current.." 次料理",
        ["info"] = "喂了伙伴 "..ach_lists.feedplayer.current.." 次料理",
    },
    ["feedwebber"] = {
        ["name"] = "巫毒切换",
        ["description"] = "给蜘蛛喂食所有变身涂鸦",
        ["info"] = "给蜘蛛喂了所有变身涂鸦",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "我是萌新",
        ["description"] = "死于黑暗",
        ["info"] = "黑死了",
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
        ["name"] = "腐坏",
        ["description"] = "死于孢子云",
        ["info"] = "被毒死了",
    },
    ["death"] = {
        ["name"] = "人被杀就会死",
        ["description"] = "死亡 "..ach_lists.death.current.." 次",
        ["info"] = "已经死 "..ach_lists.death.current.." 次了",
    },
    ["reviveeffigy"] = {
        ["name"] = "重生",
        ["description"] = "复活自肉身雕像",
        ["info"] = "从肉身雕像复活了",
    },
    ["revivewanda"] = {
        ["name"] = "第二次机会",
        ["description"] = "复活自第二次机会表",
        ["info"] = "被第二次机会表复活了",
    },
    ["reviveamulet"] = {
        ["name"] = "我救我自己",
        ["description"] = "作祟生命护符复活 "..ach_lists.reviveamulet.current.." 次",
        ["info"] = "复活自生命护符 "..ach_lists.reviveamulet.current.." 次",
    },
    ["revive"] = {
        ["name"] = "救死扶伤",
        ["description"] = "复活其他玩家 "..ach_lists.revive.current.." 次",
        ["info"] = "复活了其他玩家 "..ach_lists.revive.current.." 次",
    },
    ["healtillweed"] = {
        ["name"] = "麻药",
        ["description"] = "用犁地草膏治疗",
        ["info"] = "用犁地草膏治疗",
    },
    ["healwortox"] = {
        ["name"] = "地狱治疗术",
        ["description"] = "被灵魂治疗 "..ach_lists.healwortox.current.." 次",
        ["info"] = "被灵魂治疗了 "..ach_lists.healwortox.current.." 次",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "和平主义者",
        ["description"] = "保持 "..(ach_lists.pacifist.current/60).." 分钟没有造成伤害",
        ["info"] = "超过 "..(ach_lists.pacifist.current/60).." 分钟没有造成伤害",
    },
    ["damagedeal"] = {
        ["name"] = "战斗狂人",
        ["description"] = "累计造成 "..(ach_lists.damagedeal.current/10000).."万 伤害",
        ["info"] = "累计造成超过 "..(ach_lists.damagedeal.current/10000).."万 伤害",
    },
    ["tank"] = {
        ["name"] = "皮糙肉厚",
        ["description"] = "累计受到 "..(ach_lists.tank.current/10000).."万 伤害",
        ["info"] = "累计受到超过 "..(ach_lists.tank.current/10000).."万 伤害",
    },
    ["dmgnodmg"] = {
        ["name"] = "闪避点满",
        ["description"] = "累计造成 "..(ach_lists.dmgnodmg.current/10000).."万 伤害而不受伤",
        ["info"] = "累计造成超过 "..(ach_lists.dmgnodmg.current/10000).."万 伤害而不受伤",
    },
    ["burn"] = {
        ["name"] = "红红火火",
        ["description"] = "身上着火",
        ["info"] = "身上着火了",
    },
    ["freeze"] = {
        ["name"] = "活体冰雕",
        ["description"] = "被冻住",
        ["info"] = "被冻住了",
    },
    ["drown"] = {
        ["name"] = "加油，奥利给！",
        ["description"] =  "尝试在海里游泳",
        ["info"] = "溺水了",
    },
    ["lightning"] = {
        ["name"] = "天打雷劈",
        ["description"] = "被雷击中",
        ["info"] = "被雷劈了",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "绿水青山",
        ["description"] = "栽种 "..ach_lists.plantmaster.current.." 次",
        ["info"] = "栽种了 "..ach_lists.plantmaster.current.." 次",
    },
    ["fishmaster"] = {
        ["name"] = "钓鱼佬绝不空军",
        ["description"] = "钓鱼 "..ach_lists.fishmaster.current.." 次",
        ["info"] = "钓了 "..ach_lists.fishmaster.current.." 条鱼",
    },
    ["pickmaster"] = {
        ["name"] = "辛勤劳作",
        ["description"] = "采集 "..ach_lists.pickmaster.current.." 次",
        ["info"] = "采集了 "..ach_lists.pickmaster.current.." 次",
    },
    ["chopmaster"] = {
        ["name"] = "伐伐伐伐伐木工",
        ["description"] = "砍倒树或挖树根 "..ach_lists.chopmaster.current.." 棵",
        ["info"] = "砍了 "..ach_lists.chopmaster.current.." 棵树",
    },
    ["minemaster"] = {
        ["name"] = "黄金矿工",
        ["description"] = "挖矿 "..ach_lists.minemaster.current.." 座",
        ["info"] = "挖了 "..ach_lists.minemaster.current.." 座矿",
    },
    ["cookmaster"] = {
        ["name"] = "中华小当家",
        ["description"] = "烹饪 "..ach_lists.cookmaster.current.." 次",
        ["info"] = "烹饪了 "..ach_lists.cookmaster.current.." 个食物",
    },
    ["buildmaster"] = {
        ["name"] = "鲁班再世",
        ["description"] = "制造 "..ach_lists.buildmaster.current.." 次",
        ["info"] = "制造了 "..ach_lists.buildmaster.current.." 次",
    },
    ["honeymaster"] = {
        ["name"] = "养蜂人",
        ["description"] = "采收溢出的蜂箱（6/6） "..ach_lists.honeymaster.current.." 次",
        ["info"] = "采收了 "..ach_lists.honeymaster.current.." 次溢出的蜂箱",
    },
    ["jerkymaster"] = {
        ["name"] = "Sunbather",
        ["description"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
        ["info"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
    },
    ["flowermaster"] = {
        ["name"] = "花匠",
        ["description"] = "种花 "..ach_lists.flowermaster.current.." 朵",
        ["info"] = "种了 "..ach_lists.flowermaster.current.." 朵花",
    },
    ["fertilizemaster"] = {
        ["name"] = "园艺家",
        ["description"] = "给植物施肥 "..ach_lists.fertilizemaster.current.." 次",
        ["info"] = "给植物施肥了 "..ach_lists.fertilizemaster.current.." 次",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "树艺师",
        ["description"] = "给疙瘩树施肥 "..ach_lists.fertilizebigmaster.current.." 次",
        ["info"] = "给疙瘩树施肥了 "..ach_lists.fertilizebigmaster.current.." 次",
    },
    ["wallmaster"] = {
        ["name"] = "总统",
        ["description"] = "建造围墙 "..ach_lists.wallmaster.current.." 次",
        ["info"] = "建造了围墙 "..ach_lists.wallmaster.current.." 次",
    },
    ["picktumbleweed"] = {
        ["name"] = "杂草入侵",
        ["description"] = "采集 "..ach_lists.picktumbleweed.current.." 次风滚草",
        ["info"] = "采集了 "..ach_lists.picktumbleweed.current.." 次风滚草",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "植物标本馆",
        ["description"] = "收集草、树枝、木头各 "..ach_lists.logs.current.." 个",
        ["info"] = "拥有了草、树枝、木头各 "..ach_lists.logs.current.." 个",
    },
    ["rocks"] = {
        ["name"] = "业余地质学",
        ["description"] = "收集岩石和燧石各 "..ach_lists.rocks.current.." 个",
        ["info"] = "拥有了岩石和燧石各 "..ach_lists.rocks.current.." 个",
    },
    ["spore"] = {
        ["name"] = "捕捉孢子",
        ["description"] = "收集 "..ach_lists.spore.current.." 份三色孢子",
        ["info"] = "拥有了 "..ach_lists.spore.current.." 份三色孢子",
    },
    ["cursedtrinket"] = {
        ["name"] = "吉吉国王",
        ["description"] = "收集 "..ach_lists.cursedtrinket.current.." 个诅咒饰品",
        ["info"] = "身上有 "..ach_lists.cursedtrinket.current.." 个诅咒饰品",
    },
    ["equipingkrampussack"] = {
        ["name"] = "欧皇附体",
        ["description"] = "拥有一个坎普斯背包",
        ["info"] = "获得了一个坎普斯背包",
    },
    ["equipingskin"] = {
        ["name"] = "氪金玩家",
        ["description"] = "装备带有皮肤的物品",
        ["info"] = "装备了带有皮肤的物品",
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
        ["name"] = "大获丰收",
        ["description"] = "收集所有巨型作物",
        ["info"] = "获得了所有巨型作物",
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
        ["name"] = "五光十色",
        ["description"] = "制作彩虹宝石",
        ["info"] = "制作出了彩虹宝石",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "保持冷静",
        ["description"] = "保持 95% 以上理智值达 "..(ach_lists.fullsanity.current/60).." 分钟",
        ["info"] = "保持 95% 以上理智值超过 "..(ach_lists.fullsanity.current/60).." 分钟",
    },
    ["fullhunger"] = {
        ["name"] = "饱荒",
        ["description"] = "保持 95% 以上饥饿值达 "..(ach_lists.fullhunger.current/60).." 分钟",
        ["info"] = "保持 95% 以上饥饿值超过 "..(ach_lists.fullhunger.current/60).." 分钟",
    },
    ["fullmighty"] = {
        ["name"] = "健身达人",
        ["description"] = "保持 95% 以上健身值达 "..(ach_lists.fullmighty.current/60).." 分钟",
        ["info"] = "保持 95% 以上健身值超过 "..(ach_lists.fullmighty.current/60).." 分钟",
    },
    ["fullsinginsp"] = {
        ["name"] = "女中音",
        ["description"] = "保持 95% 以上激励值达 "..(ach_lists.fullsinginsp.current/60).." 分钟",
        ["info"] = "保持 95% 以上激励值超过 "..(ach_lists.fullsinginsp.current/60).." 分钟",
    },
    ["sanitymaxwell"] = {
        ["name"] = "精神病患",
        ["description"] = "最大理智值低于 50% 达 "..(ach_lists.sanitymaxwell.current/60).." 分钟",
        ["info"] = "最大理智值低于 50% 超过 "..(ach_lists.sanitymaxwell.current/60).." 分钟",
    },
    ["nosanity"] = {
        ["name"] = "人工智障",
        ["description"] = "陷入疯狂达 "..(ach_lists.nosanity.current/60).." 分钟",
        ["info"] = "陷入疯狂超过 "..(ach_lists.nosanity.current/60).." 分钟",
    },
    ["lunacy"] = {
        ["name"] = "头脑清醒",
        ["description"] = "满启蒙值达 "..(ach_lists.lunacy.current/60).." 分钟",
        ["info"] = "满启蒙值超过 "..(ach_lists.lunacy.current/60).." 分钟",
    },
    ["starve"] = {
        ["name"] = "饥荒",
        ["description"] = "空腹达 "..(ach_lists.starve.current/60).." 分钟",
        ["info"] = "空腹超过 "..(ach_lists.starve.current/60).." 分钟",
    },
    ["icebody"] = {
        ["name"] = "寒霜侵袭",
        ["description"] = "过冷状态达 "..(ach_lists.icebody.current/60).." 分钟",
        ["info"] = "过冷状态超过 "..(ach_lists.icebody.current/60).." 分钟",
    },
    ["firebody"] = {
        ["name"] = "熔岩入体",
        ["description"] = "过热状态达 "..(ach_lists.firebody.current/60).." 分钟",
        ["info"] = "过热状态超过 "..(ach_lists.firebody.current/60).." 分钟",
    },
    ["moistbody"] = {
        ["name"] = "湿身诱惑",
        ["description"] = "满潮湿度达 "..(ach_lists.moistbody.current/60).." 分钟",
        ["info"] = "满潮湿度超过 "..(ach_lists.moistbody.current/60).." 分钟",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "你对我就像哥哥一样",
        ["description"] = "与 "..ach_lists.friendbunny.current.." 只兔兔交朋友",
        ["info"] = "与 "..ach_lists.friendbunny.current.." 只兔兔交了朋友",
    },
    ["friendmerm"] = {
        ["name"] = "让鱼人族更加强大！",
        ["description"] = "与 "..ach_lists.friendbunny.current.." 只鱼人交朋友",
        ["info"] = "与 "..ach_lists.friendbunny.current.." 只鱼人交了朋友",
    },
    ["friendcat"] = {
        ["name"] = "噬元兽与猫奴",
        ["description"] = "与 "..ach_lists.friendcat.current.." 只猫猫交朋友",
        ["info"] = "与 "..ach_lists.friendcat.current.." 只猫猫交了朋友",
    },
    ["friendrocky"] = {
        ["name"] = "拳击教练",
        ["description"] = "与 "..ach_lists.friendrocky.current.." 只石虾交朋友",
        ["info"] = "与 "..ach_lists.friendrocky.current.." 只石虾交了朋友",
    },
    ["friendclockwork"] = {
        ["name"] = "开盲盒",
        ["description"] = "修复出 "..ach_lists.friendclockwork.current.." 只破碎的暗影战车",
        ["info"] = "修复出了 "..ach_lists.friendclockwork.current.." 只破碎的暗影战车",
    },
    ["mandrake"] = {
        ["name"] = "森林精灵",
        ["description"] = "与 "..ach_lists.mandrake.current.." 棵曼德拉草交朋友",
        ["info"] = "与 "..ach_lists.mandrake.current.." 棵曼德拉草交了朋友",
    },
    ["snowchester"] = {
        ["name"] = "移动冰箱",
        ["description"] = "使切斯特变身冰切斯特",
        ["info"] = "让切斯特变身成了冰切斯特",
    },
    ["musichutch"] = {
        ["name"] = "派对时间",
        ["description"] = "使哈奇变身音乐哈奇",
        ["info"] = "让哈奇变身成了音乐哈奇",
    },
    ["smallbird"] = {
        ["name"] = "年轻的叛逆者",
        ["description"] = "孵化出一只高脚鸟",
        ["info"] = "孵化出了一只高脚鸟",
    },
    ["friendlylavae"] = {
        ["name"] = "温暖的朋友",
        ["description"] = "孵化出一只超级可爱岩浆虫",
        ["info"] = "孵化出了一只超级可爱岩浆虫",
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
        ["name"] = "你你你你要跳舞吗",
        ["description"] = "向其他玩家表达你的感受",
        ["info"] = "和朋友玩的很开心",
    },
    ["pipspook"] = {
        ["name"] = "鬼马小精灵",
        ["description"] = "帮助 "..ach_lists.pipspook.current.." 次小惊吓",
        ["info"] = "帮助了 "..ach_lists.pipspook.current.." 次小惊吓",
    },
    ["dodgecharlie"] = {
        ["name"] = "相煎何太急",
        ["description"] = "躲避 "..ach_lists.dodgecharlie.current.." 次查理的袭击",
        ["info"] = "躲开了 "..ach_lists.dodgecharlie.current.." 次查理的袭击",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "小黄油游戏",
        ["description"] = "杀死 "..ach_lists.killbutterfly.current.." 只蝴蝶",
        ["info"] = "杀死了 "..ach_lists.killbutterfly.current.." 只蝴蝶",
    },
    ["killbird"] = {
        ["name"] = "恐鸟症",
        ["description"] = "杀死 "..ach_lists.killbird.current.." 只鸟",
        ["info"] = "杀死了 "..ach_lists.killbird.current.." 只鸟",
    },
    ["killgloomer"] = {
        ["name"] = "First Blood",
        ["description"] = "打死格罗姆",
        ["info"] = "打死了格罗姆",
    },
    ["killchester"] = {
        ["name"] = "Double Kill",
        ["description"] = "打死切斯特",
        ["info"] = "打死了切斯特",
    },
    ["killhutch"] = {
        ["name"] = "Tripple Kill",
        ["description"] = "以不到 10 点生命值杀死河豚形态的哈奇",
        ["info"] = "以不到 10 点生命值杀死了河豚形态的哈奇",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "Ultra Kill",
        ["description"] = "打死友好果蝇",
        ["info"] = "打死了友好果蝇",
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
        ["name"] = "阿飘飘飘",
        ["description"] = "作祟 "..ach_lists.hauntpig.current.." 只猪猪",
        ["info"] = "作祟了 "..ach_lists.hauntpig.current.." 只猪猪",
    },
    ["passtrinket"] = {
        ["name"] = "遗愿",
        ["description"] = "将诅咒饰品传给其他玩家",
        ["info"] = "将诅咒饰品传给了其他玩家",
    },
    ["waterballoon"] = {
        ["name"] = "打水仗",
        ["description"] = "向其他玩家扔 "..ach_lists.waterballoon.current.." 个水球",
        ["info"] = "向其他玩家扔了 "..ach_lists.waterballoon.current.." 个水球",
    },
    ["vilewormwood"] = {
        ["name"] = "破坏环境",
        ["description"] = "在沃姆伍德附近损毁 "..ach_lists.vilewormwood.current.." 棵植物",
        ["info"] = "在沃姆伍德附近损毁了 "..ach_lists.vilewormwood.current.." 棵植物",
    },
    ["playwes"] = {
        ["name"] = "小丑竟是我自己",
        ["description"] = "用维斯玩游戏",
        ["info"] = "在用维斯玩游戏",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "咩咩咩？",
        ["description"] = "杀死 "..ach_lists.lightninggoat.current.." 头充电的伏特羊",
        ["info"] = "杀死了 "..ach_lists.lightninggoat.current.." 头充电的伏特羊",
    },
    ["beefalo"] = {
        ["name"] = "庖丁解牛",
        ["description"] = "杀死 "..ach_lists.beefalo.current.." 头发情的比弗娄牛",
        ["info"] = "杀死了 "..ach_lists.beefalo.current.." 头发情的比弗娄牛",
    },
    ["koalefant"] = {
        ["name"] = "蓝色象征",
        ["description"] = "杀死 "..ach_lists.koalefant.current.." 只蓝色考拉象",
        ["info"] = "杀死了 "..ach_lists.koalefant.current.." 只蓝色考拉象",
    },
    ["saladmander"] = {
        ["name"] = "火龙果",
        ["description"] = "杀死 "..ach_lists.saladmander.current.." 只红色的沙拉蝾螈",
        ["info"] = "杀死了 "..ach_lists.saladmander.current.." 只红色的沙拉蝾螈",
    },
    ["horrorhound"] = {
        ["name"] = "生化危机",
        ["description"] = "杀死 "..ach_lists.horrorhound.current.." 只恐怖猎犬",
        ["info"] = "杀死了 "..ach_lists.horrorhound.current.." 只恐怖猎犬",
    },
    ["werepig"] = {
        ["name"] = "免费猪皮来啦",
        ["description"] = "杀死 "..ach_lists.werepig.current.." 只头疯猪",
        ["info"] = "杀死了 "..ach_lists.werepig.current.." 头疯猪",
    },
    ["beardlord"] = {
        ["name"] = "兔兔辣么可爱",
        ["description"] = "杀死 "..ach_lists.beardlord.current.." 个毛毛王",
        ["info"] = "杀死了 "..ach_lists.beardlord.current.." 个毛毛王",
    },
    ["mosling"] = {
        ["name"] = "小鸭子嘎嘎叫",
        ["description"] = "杀死 "..ach_lists.mosling.current.." 只愤怒的麋鹿鹅幼崽",
        ["info"] = "杀死了 "..ach_lists.mosling.current.." 只愤怒的麋鹿鹅幼崽",
    },
    ["birchnut"] = {
        ["name"] = "有本事你来追我",
        ["description"] = "砍倒 "..ach_lists.birchnut.current.." 棵桦树精",
        ["info"] = "砍倒了 "..ach_lists.birchnut.current.." 棵桦树精",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "杀虫",
        ["description"] = "单杀 "..ach_lists.lavae.current.." 岩浆虫",
        ["info"] = "单杀了 "..ach_lists.lavae.current.." 岩浆虫",
    },
    ["spiderqueen"] = {
        ["name"] = "征服蜘蛛精",
        ["description"] = "单杀 "..ach_lists.spiderqueen.current.." 只蜘蛛女王",
        ["info"] = "单杀了 "..ach_lists.spiderqueen.current.." 只蜘蛛女王",
    },
    ["pengul"] = {
        ["name"] = "极地漫步",
        ["description"] = "单杀 "..ach_lists.pengul.current.." 只月岛企鸥",
        ["info"] = "单杀了 "..ach_lists.pengul.current.." 只月岛企鸥",
    },
    ["tentapillar"] = {
        ["name"] = "入口在哪里呀",
        ["description"] = "单杀 "..ach_lists.tentapillar.current.." 根大触手",
        ["info"] = "单杀了 "..ach_lists.tentapillar.current.." 根大触手",
    },
    ["seaweed"] = {
        ["name"] = "除草",
        ["description"] = "单杀 "..ach_lists.seaweed.current.." 个海草",
        ["info"] = "单杀了 "..ach_lists.seaweed.current.." 个海草",
    },
    ["grassgator"] = {
        ["name"] = "缝合怪",
        ["description"] = "单杀 "..ach_lists.grassgator.current.." 只草鳄鱼",
        ["info"] = "单杀了 "..ach_lists.grassgator.current.." 只草鳄鱼",
    },
    ["ewecus"] = {
        ["name"] = "蛇皮走位",
        ["description"] = "单杀钢羊",
        ["info"] = "单杀了钢羊",
    },
    ["ghost"] = {
        ["name"] = "孤魂野鬼",
        ["description"] = "单杀幽灵",
        ["info"] = "单杀了幽灵",
    },
    ["gnarwail"] = {
        ["name"] = "断角独角鲸",
        ["description"] = "单杀一角鲸",
        ["info"] = "单杀了一角鲸",
    },
    ["rockjaw"] = {
        ["name"] = "鲨鱼袭击",
        ["description"] = "单杀岩石大白鲨",
        ["info"] = "单杀了岩石大白鲨",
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
        ["name"] = "圣诞礼物",
        ["description"] = "击杀克劳斯",
        ["info"] = "击杀了克劳斯",
    },
    ["dragonflybeequeen"] = {
        ["name"] = "Insecticide",
        ["description"] = "Defeat insect bosses",
        ["info"] = "defeated dragonfly and bee queen",
    },
    ["malbatrosscrabking"] = {
        ["name"] = "Watery Grave",
        ["description"] = "Defeat ocean bosses",
        ["info"] = "defeated malbatross and crab king",
    },
    ["shadowpieche"] = {
        ["name"] = "暗影杀手",
        ["description"] = "击杀第三阶段的三基佬",
        ["info"] = "击杀了第三阶段的三基佬",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient bosses",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "月食来临",
        ["description"] = "击杀天体英雄三阶段",
        ["info"] = "击杀了天体英雄三阶段",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "展示真正的实力！",
        ["description"] = "击杀悲惨的毒菌蟾蜍",
        ["info"] = "击杀了悲惨毒菌",
    },
    ["twinterror"] = {
        ["name"] = "以眼还眼",
        ["description"] = "击杀双子魔眼",
        ["info"] = "击杀了双子魔眼",
    },
    ["seasonboss"] = {
        ["name"] = "四季领主",
        ["description"] = "击杀所有季节 BOSS",
        ["info"] = "击杀了所有季节 BOSS",
    },
    ["mutationboss"] = {
        ["name"] = "Mutational Fighter",
        ["description"] = "Kill all mutated bosses",
        ["info"] = "defeated all mutated bosses",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = "寻宝者",
        ["description"] = "打开一个沉底的宝箱",
        ["info"] = "打开了一个沉底的宝箱",
    },
    ["piratechest"] = {
        ["name"] = "藏宝地",
        ["description"] = "挖掘一个海盗藏宝地",
        ["info"] = "挖掘了一个海盗藏宝地",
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
        ["name"] = "缝缝补补又三年",
        ["description"] = "使用针线包",
        ["info"] = "使用了针线包",
    },
    ["wither"] = {
        ["name"] = "被遗忘的",
        ["description"] = "采集 "..ach_lists.wither.current.." 朵枯萎的花",
        ["info"] = "采集了 "..ach_lists.wither.current.." 朵枯萎的花",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "洋娃娃和小熊",
        ["description"] = "使伯尼变大",
        ["info"] = "让伯尼变大了",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "新的开始",
        ["description"] = "成功进入游戏",
        ["info"] = "成功进入了游戏",
    },
    ["starspent"] = {
        ["name"] = "成就明星",
        ["description"] = "花费 "..ach_lists.starspent.current.." 颗奖励之星",
        ["info"] = "花了 "..ach_lists.starspent.current.." 颗奖励之星",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "日月如梭",
        ["description"] = "生存 "..ach_lists.oldage.current.." 天",
        ["info"] = "生存了 "..ach_lists.oldage.current.." 天",
    },
    ["walkalot"] = {
        ["name"] = "生命在于运动",
        ["description"] = "行走 "..(ach_lists.walkalot.current/60).." 分钟",
        ["info"] = "走了 "..(ach_lists.walkalot.current/60).." 分钟",
    },
    ["stopalot"] = {
        ["name"] = "一动不动是王八",
        ["description"] = "停止不动并活着 "..(ach_lists.stopalot.current/60).." 分钟",
        ["info"] = "停止不动并活着超过 "..(ach_lists.stopalot.current/60).." 分钟",
    },
    ["caveage"] = {
        ["name"] = "山顶洞人",
        ["description"] = "在洞穴停留 "..(ach_lists.caveage.current/60).." 分钟",
        ["info"] = "在洞穴停留超过 "..(ach_lists.caveage.current/60).." 分钟",
    },
    ["waterage"] = {
        ["name"] = "水手",
        ["description"] = "在海上停留 "..(ach_lists.waterage.current/60).." 分钟",
        ["info"] = "在海上停留 "..(ach_lists.waterage.current/60).." 分钟",
    },
    ["rider"] = {
        ["name"] = "牛仔",
        ["description"] = "骑牛 "..(ach_lists.rider.current/60).." 分钟",
        ["info"] = "骑牛超过 "..(ach_lists.rider.current/60).." 分钟",
    },
    ["riderwoby"] = {
        ["name"] = "大狗勾",
        ["description"] = "骑沃比 "..(ach_lists.riderwoby.current/60).." 分钟",
        ["info"] = "骑沃比超过 "..(ach_lists.riderwoby.current/60).." 分钟",
    },
    ["walkturf"] = {
        ["name"] = "探索者",
        ["description"] = "走过40个不同的地皮",
        ["info"] = "走过了40个不同的地皮",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "我毕业啦",
        ["description"] = "完成所有的成就",
        ["info"] = "完成了所有的成就",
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
        ["name"]="提升饱腹",
        ["description"]="增加 "..allachiv_coindata["hungerup"].." 点饥饿上限",
    },
    ["healthup"] = {
        ["name"]="提升血量",
        ["description"]="增加 "..allachiv_coindata["healthup"].." 点生命上限",
    },
    ["sanityup"] = {
        ["name"]="提升精神",
        ["description"]="增加 "..allachiv_coindata["sanityup"].." 点精神上限",
    },
    ["healthregenup"] = {
        ["name"]="自然回血",
        ["description"]="增加生命回复能力，每1秒 +"..allachiv_coindata["healthregenup"],
    },
    ["hungerrateup"] = {
        ["name"]="延缓饥饿",
        ["description"]="延缓 "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."% 饥饿自然下降速率",
    },
    ["sanityregenup"] = {
        ["name"]="自然回脑",
        ["description"]="增加精神回复能力，每1秒 +"..allachiv_coindata["sanityregenup"],
    },
    ["speedup"] = {
        ["name"]="提升速度",
        ["description"]="增加 "..(math.ceil(allachiv_coindata["speedup"]*100)).."% 移动速度加成",
    },
    ["absorbup"] = {
        ["name"]="提升防御",
        ["description"]="增加 "..(math.ceil(allachiv_coindata["absorbup"]*100)).."% 防御值",
    },
    ["damageup"] = {
        ["name"]="提升攻击",
        ["description"]="增加 "..(math.ceil(allachiv_coindata["damageup"]*100)).."% 伤害值",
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
        ["name"]="暴击概率",
        ["description"]="增加 "..(math.ceil(allachiv_coindata["criticalup"]*100)).."% 双倍伤害概率",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="攻击吸血",
        ["description"]="增加 "..(math.ceil(allachiv_coindata["lifestealup"]*1000)/10).."% 攻击吸血",
    },
    ["fireflylightup"] = {
        ["name"]="萤火微光",
        ["description"]="身上发出一定范围的光照",
    },
    ["scaleup"] = {
        ["name"]="长大！",
        ["description"]="使人物变大 "..(math.ceil(allachiv_coindata["scaleup"]*100)).."%",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="纳米修复",
        ["description"]="装备与武器会慢恢复耐久",
    },
    ["repairmagiup"] = {
        ["name"]="大魔导师",
        ["description"]="装备的魔法物品会缓慢恢复耐久",
    },
    ["repairfoodup"] = {
        ["name"]="延缓变质",
        ["description"]="携带的食物缓慢恢复新鲜度",
    },
    ["krampussackup"] = {
        ["name"]="Sack Seeker",
        ["description"]="Increase the drop chance of Krampus Sack by "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."%",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="无形之伞",
        ["description"]="不会因下雨而身上变得潮湿",
    },
    ["icemaster"] = {
        ["name"]="低温免疫",
        ["description"]="不会过冷",
    },
    ["firemaster"] = {
        ["name"]="高温免疫",
        ["description"]="不会过热",
    },
    ["fastworker"] = {
        ["name"]="无影手",
        ["description"]="快速采集和制造",
    },
    ["minefaster"] = {
        ["name"]="一键挖矿",
        ["description"]="一下挖掉矿",
    },
    ["chopfaster"] = {
        ["name"]="一键砍树",
        ["description"]="一下砍倒树",
    },
    ["fishfaster"] = {
        ["name"]="垂钓圣手",
        ["description"]="池塘钓鱼立刻上钩",
    },
    ["cookfaster"] = {
        ["name"]="烹调圣手",
        ["description"]="食材放进锅里后立刻煮好",
    },
    ["warlychef"] = {
        ["name"]="法国大厨",
        ["description"]="获得使用红色厨具的能力",
    },
    ["trinketowner"] = {
        ["name"]="Enchantmemento",
        ["description"]="Able to equip trinkets to gain ability",
    },
    ["strongergrip"] = {
        ["name"]="强抓地力",
        ["description"]="超强抓地力，不会被击飞",
    },
    ["doublehealed"] = {
        ["name"]="快速治疗",
        ["description"]="治疗物品拥有双倍治疗效果",
    },
    ["doublepick"] = {
        ["name"]="双倍采集",
        ["description"]="采集收获两份产品",
    },
    ["doubledrop"] = {
        ["name"]="双倍掉落",
        ["description"]="击杀多掉落一份份战利品",
    },
    ["doubleworkdrop"] = {
        ["name"]="Effective worker",
        ["description"]="Gain double loot from tree and boulders",
    },
    ["buildcheaper"] = {
        ["name"]="偷工减料",
        ["description"]="制作材料消耗减半",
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
        ["name"]="月眼可食用",
        ["description"]="威尔逊可以吃月眼               以获得永久属性",
    },
    ["expertwilson2"] = {
        ["name"]="无限宝石",
        ["description"]="威尔逊携带宝石                 以获得额外BUFF",
    },
    ["expertwes1"] = {
        ["name"]="喜剧之王",
        ["description"]="使用维斯可获得 100% 经验值",
    },
    ["expertwes2"] = {
        ["name"]="保持初心",
        ["description"]="维斯可以制作更多气球",
    },
    ["expertwoodie1"] = {
        ["name"]="被驯服的野兽",
        ["description"]="伍迪完全控制变身",
    },
    ["expertwoodie2"] = {
        ["name"]="咔嚓咔嚓",
        ["description"]="伍迪可以吃木头获得属性",
    },
    ["expertwoodie3"] = {
        ["name"]="变身！！！",
        ["description"]="伍迪的变身效果更强大",
    },
    ["expertwinona1"] = {
        ["name"]="高级工程师",
        ["description"]="薇诺娜可以建造更多建筑",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="蛛蛛召唤者",
        ["description"]="韦伯戴蜘蛛帽时会生成随机的蜘蛛",
    },
    ["expertwebber2"] = {
        ["name"]="毛绒绒耳语者",
        ["description"]="韦伯可以与毛绒绒交朋友并且为毛绒绒搭窝",
    },
    ["expertwebber3"] = {
        ["name"]="Arachne Blessing",
        ["description"]="韦伯可以制作特殊面具",
    },
    ["expertwx1"] = {
        ["name"]="WX-24",
        ["description"]="WX-78的插槽增加到 24",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="WX-78的电路无限耐久",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]="Can craft upgraded J1-M1 that can scan new creature data",
    },
    ["expertwillow3"] = {
        ["name"]="火神赐福",
        ["description"]="薇洛可以制造特殊武器",
    },
    ["expertwillow4"] = {
        ["name"]="Ember Spirit",
        ["description"]="Can use Ethereal Embers to cast new spells",
    },
    ["expertwathg1"] = {
        ["name"]="神王赐福",
        ["description"]="薇格弗徳可以制造特殊武器",
    },
    ["expertwathg2"] = {
        ["name"]="歌剧天后",
        ["description"]="薇格弗徳可以制作更多战歌",
    },
    ["expertwendy1"] = {
        ["name"]="（不）稳定配方",
        ["description"]="增强灵药",
    },
    ["expertwendy2"] = {
        ["name"]="灵丹妙药",
        ["description"]="可以制作新灵药",
    },
    ["expertwendy3"] = {
        ["name"]="灵魂契约",
        ["description"]="姐妹骨灰罐获得额外效果",
    },
    ["expertwolf1"] = {
        ["name"]="登峰造极",
        ["description"]="沃尔夫冈健身值                     更容易增长且更慢下降",
    },
    ["expertwolf2"] = {
        ["name"]="战神赐福",
        ["description"]="沃尔夫冈可以制造特殊武器",
    },
    ["expertwalter1"] = {
        ["name"]="忠诚伙伴",
        ["description"]="沃比一直保持大形态",
    },
    ["expertwalter3"] = {
        ["name"]="Hermes Blessing",
        ["description"]="沃尔特可以制造特殊武器",
    },
    ["expertwalter4"] = {
        ["name"]="Projectile Prodigy",
        ["description"]="Can craft special slingshot ammo",
    },
    ["expertwicker2"] = {
        ["name"]="神秘学·卷一",
        ["description"]="薇克巴顿的魔法书效果增强",
    },
    ["expertwicker3"] = {
        ["name"]="神秘学·卷二",
        ["description"]="薇克巴顿可以制作更多书",
    },
    ["expertwaxwell2"] = {
        ["name"]="哥特",
        ["description"]="在阴影中伤害增加，受伤减少，但。。。",
    },
    ["expertwaxwell3"] = {
        ["name"]="黑暗神赐福",
        ["description"]="可以制作更多特殊工具",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="炊事班长",
        ["description"]="沃利可以制作特殊武器",
    },
    ["expertwarly4"] = {
        ["name"]="Cultured Chef",
        ["description"]="Can craft new portable griller that can cook new stuff",
    },
    ["expertworm1"] = {
        ["name"]="冥后赐福",
        ["description"]="沃姆伍德可以制作特殊工具",
    },
    ["expertworm2"] = {
        ["name"]="徒手施肥",
        ["description"]="沃姆伍德可以用手给植物施肥",
    },
    ["expertwortox1"] = {
        ["name"]="快乐瞬移",
        ["description"]="沃托克斯地图上灵魂跳跃总是花费 5 ",
    },
    ["expertwortox3"] = {
        ["name"]="冥王赐福",
        ["description"]="沃托克斯可以制造特殊武器",
    },
    ["expertwanda1"] = {
        ["name"]="高级钟表匠",
        ["description"]="旺达可以制作更多怀表",
    },
    ["expertwanda2"] = {
        ["name"]="大师钟表匠",
        ["description"]="怀表效果更强",
    },
    ["expertwurt1"] = {
        ["name"]="海神赐福",
        ["description"]="沃特可以制作特殊武器",
    },
    ["expertwurt2"] = {
        ["name"]="鱼人女王",
        ["description"]="生成一个贴身保镖以及鱼人王加成更强",
    },
    ["expertwonk1"] = {
        ["name"]="猴爪",
        ["description"]="芜猴可以在地下挖掘和移动",
    },
    ["expertwonk2"] = {
        ["name"]="月亮码头真正的力量",
        ["description"]="拥有的诅咒饰品越多，芜猴越强大",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="远古使者",
        ["description"]="可制作远古伪科学物品",
    },
    ["lunarcraft"] = {
        ["name"]="月球领主",
        ["description"]="可制作天体物品",
    },
    ["pearlcraft"] = {
        ["name"]="珍珠挚友",
        ["description"]="可制作瓶罐交易物品",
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
        ["name"]="疯狂科学家",
        ["description"]="可制作疯狂科学物品",
    },
    ["eventcraft"] = {
        ["name"]="过年好！",
        ["description"]="可制作春节活动物品",
    },
    ["carnivalcraft"] = {
        ["name"]="游乐园",
        ["description"]="可制作嘉年华活动物品",
    },
    ["klaussackbuilder"] = {
        ["name"]="圣诞老人",
        ["description"]="可制作赃物袋和鹿角",
    },
    ["bossitemcraft"] = {
        ["name"]="传奇铁匠",
        ["description"]="可制作 BOSS 掉落的装备",
    },
    ["dencraft"] = {
        ["name"]="宝可梦",
        ["description"]="可制作动物巢穴",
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
        ["name"]="新的开始",
        ["description"]="立即将饥饿、健康和精神恢复为最大值",
    },
    ["reviveall"] = {
        ["name"]="亡灵法师",
        ["description"]="立即复活所有玩家",
    },
    ["levelup"] = {
        ["name"]="有经验的冒险者",
        ["description"]="立即获得5000经验值",
    },
    ["material"] = {
        ["name"]="有准备的冒险者",
        ["description"]="立即获得基础资源和食物",
    },
    ["robinegg"] = {
        ["name"]="亲代铭印",
        ["description"]="获得岩蛋",
    },
    ["killhound"] = {
        ["name"]="猎犬走了！",
        ["description"]="杀死附近所有猎犬",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="不死鸟",
        ["description"]="鸟笼中鸟无需喂食",
    },
    ["eternalicebox"] = {
        ["name"]="永鲜",
        ["description"]="冰箱里的食物会缓慢恢复新鲜度",
    },
    ["eternalthermal"] = {
        ["name"]="暖石无耐久",
        ["description"]="（几乎）无限使用暖石",
    },
    ["easyfarm"] = {
        ["name"]="超强肥力",
        ["description"]="更容易种出巨大作物",
    },
    ["easybeef"] = {
        ["name"]="轻松驯牛",
        ["description"]="驯牛更容易",
    },
    ["icyweed"] = {
        ["name"]="Icy-Breezy",
        ["description"]="Spawn Icy Tumbleweed randomly from tree/stump on winter",
    },
    ["bosshunting"] = {
        ["name"]="巨人国",
        ["description"]="可疑的土堆可以追踪到新添加的BOSS",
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
        ["name"]="更大",
        ["description"]="根据存活天数按比例                     缩放 BOSS 的生命值",
    },
    ["bossdmg"] = {
        ["name"]="更强",
        ["description"]="根据存活天数按比例                     缩放 BOSS 的伤害值",
    },
    ["mermbuff"] = {
        ["name"]="鱼人崛起",
        ["description"]="根据存活天数按比例                     缩放鱼人的生命值和伤害值",
    },
    ["spiderbuff"] = {
        ["name"]="蜘蛛侵扰",
        ["description"]="根据存活天数按比例                     缩放蜘蛛的生命值和伤害值",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "奖励"
STRINGS.CHEAT_ACTIVATED = "测试模式启动！自动获得 9999 成就点数"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "I am not blessed to use this"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "内含四次元空间。"
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "无眼鹿角的形状。"
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "兔子洞。"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "可再生高脚鸟，以及产生高脚鸟蛋。"
STRINGS.RECIPE_DESC.HOUNDMOUND = "会生成猎犬。"
STRINGS.RECIPE_DESC.MOLEHILL = "里面有一只鼹鼠和一些石头。"
STRINGS.RECIPE_DESC.CATCOONDEN = "浣猫的家，掏掏可能会有好东西。"
STRINGS.RECIPE_DESC.MONKEYBARREL = "穴居猴的家，暴动的时候要注意。"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "蛞蝓龟窝。"
STRINGS.RECIPE_DESC.WALRUS_CAMP = "海象营地。"
STRINGS.RECIPE_DESC.WASPHIVE = "嗡嗡嗡。"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "海上蜘蛛巢。"
STRINGS.RECIPE_DESC.SPIDERHOLE = "蜘蛛岩。"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "破碎的蜘蛛巢。"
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
STRINGS.NAMES.BALLOON_BEEFALO = "牛牛气球"
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "爆炸惊喜！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_BUNNYMAN = "兔兔气球"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "军队要出现了！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_BUTTERFLY = "蝴蝶气球"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "花香气球。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_HOUND = "猎犬气球"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "无伤大雅的恶作剧。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_MERM = "鱼人气球"
STRINGS.RECIPE_DESC.BALLOON_MERM = "或许有人喜欢。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_PIG = "猪猪气球"
STRINGS.RECIPE_DESC.BALLOON_PIG = "送给国王的完美礼物。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_TENTACLE = "触手气球"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "某种武器。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "他们怎么漂浮的？"
STRINGS.NAMES.BALLOON_SPIDER = "蜘蛛气球"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "我可以用这个偷溜过去。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "他们怎么漂浮的？"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "毛绒绒窝"
STRINGS.RECIPE_DESC.FLUFFYHOUSE = "一个皇家毛绒绒"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FLUFFYHOUSE = "我想知道它里面藏着什么？"
STRINGS.ACTIONS.CALLFLUFFY = "呼叫毛绒绒"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL1 = "毛绒绒需要更多时间休息。"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL2 = "毛绒绒出门了。"
STRINGS.ACTIONS.WEBBERMASKING = "伪装领域"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CAST_SPELLBOOK.NO_RECIPE = "我需要先研究对应物种。"
STRINGS.NAMES.WEBBERMASK_NORMAL = "蜘蛛面具"
STRINGS.RECIPE_DESC.WEBBERMASK_NORMAL = "融入网络爬虫。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_NORMAL = "已经是万圣节了吗？"
STRINGS.NAMES.WEBBERMASK_WARRIOR = "蜘蛛战士面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "希望这可以给我蜘蛛感应。"
STRINGS.NAMES.WEBBERMASK_DROPPER = "穴居悬蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "完美欺诈和治疗。"
STRINGS.NAMES.WEBBERMASK_HIDER = "洞穴蜘蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "遮盖丑陋面容。"
STRINGS.NAMES.WEBBERMASK_SPITTER = "喷射蜘蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER = "这是一只蜘蛛吐唾沫的形象。"
STRINGS.NAMES.WEBBERMASK_MOON = "破碎蜘蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "哇！真吓人！"
STRINGS.NAMES.WEBBERMASK_HEALER = "护士蜘蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "这个很平静。"
STRINGS.NAMES.WEBBERMASK_WATER = "海黾面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "呃！这怎么是湿的？"
STRINGS.NAMES.WEBBERMASK_POISON = "毒蜘蛛面具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "戴这个脸很痒。"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "Thermoregulator Serum"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = "Its warm but also cold in some degrees."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "Like a iced hot coffee."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "Kinetic Brew"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = "Contain electrical charges that decelerates motion."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "Will come in handy when chasing or being chased."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "月光药剂"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "被施了魔法的液体。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "用以于异世界交流"
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "暗影补药"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "直面内心的阴暗。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "闪烁着永恒黑暗的本质。"
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "我做不到。"
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "I can't transform yet."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "雷电之盔"
STRINGS.RECIPE_DESC.THUNDER_HAT = "闪闪发光的头盔。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "众神之王赋予的力量！"
STRINGS.NAMES.THUNDER_SPEAR = "闪电长矛"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "闪闪发光的长矛。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "我想知道这件文物有多古老？"
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "需要更多电。"
STRINGS.NAMES.THUNDER_ARMOR = "雷神斗篷"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "闪闪发光的斗篷。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "一件配得上战士的斗篷！"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "火龙盔"
STRINGS.RECIPE_DESC.FIRE_HAT = "火龙尸首。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "谁有这样的能力屠龙？"
STRINGS.NAMES.FIRE_SPEAR = "火神剑"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "一把用特殊金属锻造的剑。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "由火神亲自锻造。"
STRINGS.NAMES.FIRE_ARMOR = "纳兹围巾"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "火龙纳兹的围巾。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "传说中火之灭龙魔导士使用过它。"
STRINGS.NAMES.FIRE_STAFF = "流星法杖"
STRINGS.RECIPE_DESC.FIRE_STAFF = "加强版火魔杖"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "标签上写着：放在儿童够不着的地方。"
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "需要更多能量。"
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "我没有得到火神的赐福。"
STRINGS.NAMES.FIRE_ROCK = "火神金属"
STRINGS.RECIPE_DESC.FIRE_ROCK = "用于锻造强大武器的贵金属。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "这是一块着火的石头。"
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "Fire Remnant (3 Embers)"
STRINGS.WILLOW_SPELL_BLINK = "Activate Near Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_TELEPORT = "Activate Far Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_SHIELD = "Flame Guard (2 Embers)"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "Cannot find active remnant"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "大理石火腿棒"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "制造它需要食物。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "用来重击。"
STRINGS.NAMES.MARBLED_ARMOR = "战神胸甲"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "重装铠甲。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "好重。。。"
STRINGS.NAMES.MARBLED_HAT = "角斗士头盔"
STRINGS.RECIPE_DESC.MARBLED_HAT = "为血之竞技场战斗而准备的头盔。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "凶残的头盔"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "暗影斧头"
STRINGS.RECIPE_DESC.SHADOW_AXE = "砍掉你的脑袋。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "为什么有人会用这个？太可怕了。"
STRINGS.NAMES.SHADOW_PICKAXE = "暗影鹤嘴锄"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "打破你的思维。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "为什么有人会用这个？太可怕了。"
STRINGS.NAMES.SHADOW_HAMMER = "暗影锤子"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "粉碎你的思想。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = "为什么有人会用这个？太可怕了。"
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
STRINGS.NAMES.CHASNI_BASEFAN = "摆动风扇"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "缓解花粉症，保持干燥。"
STRINGS.NAMES.CHASNI_SPRINKLER = "洒水器"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "滋润植物。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "你以为那是用来喝水的吗？"
STRINGS.NAMES.CHASNI_CITY_LAMP = "路灯"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "不敢相信我居然可以做这个。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "普通火，没什么科技含量。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "灯灭了。"
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "翘鼻蛇怪洞穴"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "战利品传送器。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "嗯。。。这看起来有点不吉利。"
STRINGS.ROPEMAKER = "绳子制造机3000"
STRINGS.NAMES.ROPEMAKER = "绳子制造机3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "建筑工人用制绳机。"
STRINGS.BOARDSMAKER = "木板制造机3000"
STRINGS.NAMES.BOARDSMAKER = "木板制造机3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "建筑工人用木工器械。"
STRINGS.CUTSTONEMAKER = "石砖制造机3000"
STRINGS.NAMES.CUTSTONEMAKER = "石砖制造机3000"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "建筑工人用制石机。"
STRINGS.GEMMAKER = "宝石制造机3000"
STRINGS.NAMES.GEMMAKER = "宝石制造机3000"
STRINGS.RECIPE_DESC.GEMMAKER = "建筑工人用宝石制造机。"
STRINGS.NAMES.CHASNI_TELEBRELLA = "传送伞"
STRINGS.NAMES.CHASNI_TELIPAD = "传送坪板"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "由科学驱动。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "把我带离这里吧。"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "一个革命性的出行工具"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "一个革命性的站台"
STRINGS.NAMES.CHASNI_THUMPER = "震地仪"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "为我做所有艰苦的工作吧。"
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "一个革命性的收割机"
STRINGS.ACTIONS.CHASNI_SMELT = "冶炼"
STRINGS.NAMES.CHASNI_SMELTER = "炼钢炉"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "我闻到了冶炼的气味！"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "用于合成武器和盔甲"
STRINGS.NAMES.PROPELOMATIC = "盐气机"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "推进！"
STRINGS.RECIPE_DESC.PROPELOMATIC = "推啊推。"
STRINGS.NAMES.CHRONOFLUX = "Cosmiguration Artifact"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHRONOFLUX = "Looks scientifically apocalyptic."
STRINGS.RECIPE_DESC.CHRONOFLUX = "A complex form of clockwork."
STRINGS.NAMES.ACCOMPLISHRINE = "Accomploshrine "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ACCOMPLISHRINE = "I want to use it, and I want the world to know that I did."
STRINGS.RECIPE_DESC.ACCOMPLISHRINE = "A timer for speed runners."
STRINGS.CHARACTERS.GENERIC.ACCOMPLISHRINESUCCESS = "Lets start the grind!"
STRINGS.NAMES.CRAFTERCHEST = "Crafting Chest "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRAFTERCHEST = "This will come in handy when doing handiwork."
STRINGS.RECIPE_DESC.CRAFTERCHEST = "A chest built by a builder, for a builder. (max 1 per shard)."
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
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "放大镜"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "一个很好的探险工具。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "科学降临！"
STRINGS.ACTIONS.CHASNI_RESEARCH = "研究"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "我最近已经研究过了。"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "我无法对此进行研究。"
STRINGS.NAMES.WETPAPER = "Wet Papper"
STRINGS.RECIPE_DESC.WETPAPER = "Drenched papyrus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "For wiping an error encountered along our research journey."
STRINGS.ACTIONS.CHASNI_WIPE = "Wipe"
STRINGS.NAMES.CAMPINGBAG = "帆布包"
STRINGS.RECIPE_DESC.CAMPINGBAG = "露营用包。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "你永远不会嫌口袋太多！"
STRINGS.NAMES.ADVENTURE_HAT = "遮阳帽"
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "一顶合适的探险帽。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "一顶合适的探险帽。"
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
STRINGS.NAMES.CHEFHAT = "厨师帽"
STRINGS.RECIPE_DESC.CHEFHAT = "烹饪专业人士的装扮。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "那是戈登帽吗？"
STRINGS.NAMES.CHEFPACKRED = "红色厨师袋"
STRINGS.RECIPE_DESC.CHEFPACKRED = "让你的菜变得新鲜。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "厨师的红袋子把戏！"
STRINGS.NAMES.FRYINGPAN = "煎锅"
STRINGS.RECIPE_DESC.FRYINGPAN = "用于制作厨师美食。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "每次翻炒都散发着美味的气息。"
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
STRINGS.NAMES.SONGFOLDER = "乐谱活页夹"
STRINGS.RECIPE_DESC.SONGFOLDER = "充满旋律。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "我能听到这里的曲调"
-- BOOK
STRINGS.NAMES.CHASNI_BOOK_GATHER = "自动化101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = "减少体力劳动。           （自动拾取、采集、砍树挖矿挖树根）"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "Work smarter not harder."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "消失的女孩"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "Made of teleportation scrolls tapped together"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "我要去哪里？"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "竞争性编程3"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "传说，这本书可以保护你免受怪物的伤害。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "I feel save"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "The Darkhold"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = "Where knowledge meets damnation.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = "A cursed tome, promising power at a perilous price."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "Book of the Vishanti"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "Wisdom and protection intertwined."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "A beacon of light against the darkness"
STRINGS.NAMES.BOOKPACK = "书包"
STRINGS.RECIPE_DESC.BOOKPACK = "图书管理员必备品。          （快速恢复书籍耐久）"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK = "Full of knowledge"
-- WATCHES
STRINGS.NAMES.WATCHCASE = "表盒"
STRINGS.RECIPE_DESC.WATCHCASE = "怀表的容器。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "保存古董怀表。"
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "绽放表"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "春天的气息。           （施肥并催熟植物）"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "仅限旺达使用"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "现在不是时候！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "我打赌里面有很多有趣的科学。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "现在还不是时候！"
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "灰烬表"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "夏天很方便。           （修复被烧毁的建筑）"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "仅限旺达使用"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "现在不是时候！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "我打赌里面有很多有趣的科学。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "现在还不是时候！"
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "腐坏表"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "不要打乱时间连续性。"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "仅限旺达使用"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = "现在不是时候！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "我打赌里面有很多有趣的科学。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "现在还不是时候！"
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "分解表"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "不制造物品。"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "仅限旺达使用"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "现在不是时候！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "我打赌里面有很多有趣的科学。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "现在还不是时候！"
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "防漏表"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "溺水从来都不是好时机。            （补漏，相当于树果酱）"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "仅限旺达使用"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "现在不是时候！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "我打赌里面有很多有趣的科学。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "现在还不是时候！"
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
STRINGS.NAMES.NATURE_HAT = "森林皇冠"
STRINGS.RECIPE_DESC.NATURE_HAT = "森林管理员的象征。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "感觉更自然。"
STRINGS.NAMES.NATURE_STAFF = "光合法杖"
STRINGS.RECIPE_DESC.NATURE_STAFF = "复兴与成长的法杖。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "用于召唤森林精灵"
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "我没有得到冥后的赐福。"
STRINGS.NAMES.WORMWOOD_SALVE = "沃姆伍德粘液"
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "它来自身体的哪个部位？"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "咕噜咕噜~ 臭烘烘。"
STRINGS.NAMES.BRAMBLETOWER = "荆棘塔"
STRINGS.RECIPE_DESC.BRAMBLETOWER = "一颗具有保护作用的树。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "任何人都无法确定究竟时什么需要被保护。"
STRINGS.NAMES.BRAMBLECHEST = "荆棘箱子"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "内置防盗系统的箱子。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "良好的保护存储箱。"
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "冥府头盔"
STRINGS.RECIPE_DESC.HELL_HAT = "来自地狱的头饰。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "死灵的强力头盔。"
STRINGS.NAMES.HELL_ARMOR = "恶魔长袍"
STRINGS.RECIPE_DESC.HELL_ARMOR = "在幽冥深处锻造而成。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "一种原始的长袍，以冲突为食，赋予其主人权力。"
STRINGS.NAMES.HELL_STAFF = "索伦之眼权杖"
STRINGS.RECIPE_DESC.HELL_STAFF = "黑暗领主的象征。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "不要直视眼睛！"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "需要更多的能量。"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "我没有得到冥王的赐福。"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "我没看到有价值的敌人。"
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "海皇冠"
STRINGS.RECIPE_DESC.WATER_HAT = "由海洋材料制成。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "危险的帽子。"
STRINGS.NAMES.WATER_SPEAR = "尼普顿三叉戟"
STRINGS.RECIPE_DESC.WATER_SPEAR = "泼洒一些海水。"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "我想知道这件文物有多古老？"
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "鱼人典狱长"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "你最好老实呆着。"
STRINGS.NAMES.CHASNI_FLUFFY = "毛绒绒"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "它织的网像云朵一样柔软！"
STRINGS.NAMES.DEER_ORANGE = "橙宝石鹿"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "它被那头野兽控制着！"
STRINGS.NAMES.DEER_YELLOW = "黄宝石鹿"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "它被那头野兽控制着！"
STRINGS.NAMES.DEER_GREEN = "绿宝石鹿"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "它被那头野兽控制着！"
STRINGS.NAMES.DEER_PURPLE = "Purple Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "It's being controlled by that beast!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "Enchanted Loot Stash"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = "What dark treasures lie within?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "Golden Stag Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "What wonders will you reveal?"
STRINGS.NAMES.CHASNI_KLAUS = "黄金克劳斯"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "那究竟是什么东西！"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "Ancient Ink Blight"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "Metaphisical end-ity."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "Lava Pool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = "A bit hot for my tastes."
STRINGS.NAMES.CHASNI_SEALNADO = "Sealnado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALNADO = "I thought it was strangely windy around here."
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

STRINGS.NAMES.CHASNI_SEAL = "Seal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL = "D'aww."
STRINGS.NAMES.CHASNI_WARGFANT = "狼象"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "这是座狼还是考拉象？"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "龙头花"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "龙与植物的杂交种。"
STRINGS.NAMES.CHASNI_SLIP = "魇"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "快看！鬼压床的元凶。"
STRINGS.NAMES.CHASNI_SLIPSTOR = "梦魇"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "区区压床鬼。"
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "夏鸟"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "温血鸟。"
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "冬鸟"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "冷血鸟。"
STRINGS.NAMES.CHASNI_BLACKFLY = "黑蝇"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "一只大苍蝇！"
STRINGS.NAMES.CHASNI_FROG_POISON = "箭毒蛙"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "他挂了。"
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "毒蚊子"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "讨厌的小吸血鬼。"
STRINGS.NAMES.CHASNI_SPIDER_POISON = "毒蜘蛛"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "我讨厌蜘蛛。"
STRINGS.NAMES.CHASNI_GIANTGRUB = "巨型蛆虫"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "我是不会靠近它的！"
STRINGS.NAMES.CHASNI_WEEVOLE = "象鼻鼠虫"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "喂！"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "蜘蛛猴"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "那玩意相当的大！"
STRINGS.NAMES.CHASNI_CROCODOG = "鳄狗"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "我最好还是避开那个家伙。"
STRINGS.NAMES.CHASNI_WATERCROCODOG = "蓝色鳄狗"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "它闻起来像落水狗。"
STRINGS.NAMES.CHASNI_POISONCROCODOG = "黄色鳄狗"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "你的血管流淌着什么毒液？"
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
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "曼德拉长者"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "大而尖声怪气。"
STRINGS.MANDRAKEMAN_BATTLECRY = {
    "腐败！",
    "泥土！",
    "肥料！",
    "腐殖土！",
}
STRINGS.MANDRAKEMAN_MANDRAKE_BATTLECRY = {
    "小偷！",
    "强盗！",
    "坏蛋！",
    "骗子！",
}
STRINGS.MANDRAKEMAN_GIVEUP = {
    "你要干什么？",
    "真累",
    "好困",
    "累坏了",
}
-- NEW ITEM
STRINGS.NAMES.DIRTPILE_BOSS = "可疑的BOSS土堆"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "这是一堆土...还是？"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "BOSS足迹"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "食物留下的踪迹。我指的是...一只动物。"
STRINGS.NAMES.JELLYBEAN_YELLOW = "黄色糖豆"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "一份黄果冻，一份黄豆。"
STRINGS.NAMES.JELLYBEAN_GREEN = "绿色糖豆"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = "一份绿果冻，一份绿豆。"
STRINGS.NAMES.JELLYBEAN_RED = "红色糖豆"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = "一份红果冻，一份红豆。"
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "粪堆"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "一大堆粪便！"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "哦不！它拉便便了",
    DESTORY = {
        DONE = "哇，看来是最后一个了！",
        NOTDONE1 = "1个粪堆消失，剩余 ",
        NOTDONE2 = " 个", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "毒腺"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "你可以用它制作解毒剂。"
STRINGS.NAMES.POISON_ANTIDOTE = "毒药膏"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "一种神奇的药膏，可以迅速治愈甚至是最致命的毒药。"
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "毒蜘蛛变身涂鸦"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "保证有杀手级的味道！"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "有谁想要一个饼干吗？"
STRINGS.NAMES.CHASNI_RO_BIN = "露比"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "能运物的鸟儿。"
STRINGS.NAMES.CHASNI_ROBIN_STONE = "露比的砂囊石"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "这块石头是怎么生成的呢？"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "岩蛋"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "也许我应该孵化它。"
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
