local ach_tab_counts = {
    food = 13, life = 11, hurt = 8, work = 14, have = 13, stat = 11, bond = 10, talk = 7,
    vile = 13, slay = 9, duel = 12, boss = 11, misc = 8, mile = 13
}
local ach_tab_names = { "food", "life", "hurt", "work", "have", "stat", "bond", "talk", "vile", "slay", "duel", "boss", "misc", "mile" }

local perk_tab_counts = {
    attributes = 18, abilities = 19, expert = 17, expert2 = 11, expert3 = 16,
    crafting = 13, single = 7, global = 14
}
local perk_tab_names = { "attributes", "abilities", "expert", "expert2", "expert3", "crafting", "single", "global" }

local ach_names = {
    --Food 13
    "supereat", "eathot", "eatcold", "eatmandrake", "eatguardianhorn", "eatnightberry", "eatmonsterlasagna", "eatfavourite", "eatgear", "eatkitschyidol", "feedplayer", "feedwebber", "foodwarly",
    --Life 11
    "diecharlie", "diemeteor", "dierose", "diepoison", "death", "reviveeffigy", "revivewanda", "reviveamulet", "revive", "healtillweed", "healwortox",
    --Hurt 8
     "pacifist", "damagedeal", "tank", "dmgnodmg", "burn", "freeze", "drown", "lightning",
    --Work 14
    "plantmaster", "fishmaster", "pickmaster", "chopmaster", "minemaster", "cookmaster", "buildmaster", "honeymaster", "jerkymaster", "flowermaster", "fertilizemaster", "fertilizebigmaster", "wallmaster", "picktumbleweed",
    --Have 13
    "logs", "rocks", "spore", "cursedtrinket", "equipingkrampussack", "equipingskin", "darkheart", "luckyrabbit", "giantplant", "glassmaker", "craftnet", "iridescentgems", "wickerbook",
    --Stat 11
    "fullsanity", "fullhunger", "fullmighty", "fullsinginsp", "sanitymaxwell", "nosanity", "lunacy", "starve", "icebody", "firebody", "moistbody",
    --Bond 10
    "friendbunny", "friendmerm", "friendcat", "friendrocky", "friendclockwork", "mandrake", "snowchester", "musichutch", "smallbird", "friendlylavae",
    --Talk 7
    "pigkingtrading", "icetrading", "pearltrading", "wagstafftrading", "dance", "pipspook", "dodgecharlie",
    --Vile 12
    "killbutterfly", "killbird", "killgloomer", "killchester", "killhutch", "killfriendlyfruitfly", "killotterhouse", "hitstagehand", "hauntpig", "passtrinket", "waterballoon", "vilewormwood", "playwes",
    --Slay 9
    "lightninggoat", "beefalo", "koalefant", "saladmander", "horrorhound", "werepig", "beardlord", "mosling", "birchnut",
    --Duel 12
    "lavae", "spiderqueen", "pengul", "tentapillar", "seaweed", "grassgator", "ewecus", "ghost", "gnarwail", "rockjaw", "bigworm", "soloyourself",
    --Boss 11
    "santaklaus", "dragonflybeequeen", "malbatrosscrabking", "shadowpieche", "ancientguardianancientfuelweaver", "celestialchampion", "werepigs", "toadstool", "twinterror", "seasonboss", "mutationboss",
    --Misc 8
    "opentreasure", "piratechest", "sitting", "sacrificecotl", "sewing", "wither", "aquarium", "bernie",
    --Mile 13
    "intogame", "starspent", "didtask", "oldage", "walkalot", "stopalot", "caveage", "waterage", "rider", "riderwoby", "walkturf", "oceanfish", "complete"
}

local perk_names = {
    -- Attributes [speedup, absorbup, damageup]
    "hungerup", "healthup", "sanityup", "healthregenup", "hungerrateup", "sanityregenup", "planarabsorbup", "planardamageup", "criticalup", "criticaldmgup", "lifestealup", "fireflylightup", "scaleup", "xpmultup", "repairitemup", "repairmagiup", "repairfoodup", "krampussackup",
    -- Ability [sharemap, strongergrip]
    "nomoist", "icemaster", "firemaster", "fastworker", "minefaster", "chopfaster", "fishfaster", "cookfaster", "warlychef", "trinketowner", "doublehealed", "doublepick", "doubledrop", "doubleworkdrop", "buildcheaper", "supercritter", "blueprintextractor", "itemmerger", "itemcleaner",
    -- Expert [expertwicker1]
    "expertwilson1", "expertwilson2", "expertwes1", "expertwes2", "expertwolf1", "expertwolf2", "expertwoodie1", "expertwoodie2", "expertwoodie3", "expertwebber1", "expertwebber2", "expertwebber3", "expertwx1", "expertwx2", "expertwx4", "expertwarly3", "expertwarly4",
    "expertwendy1", "expertwendy2", "expertwendy3", "expertwathg1", "expertwathg2", "expertwillow3", "expertwillow4", "expertwinona1", "expertwinona2", "expertwicker2", "expertwicker3",
    "expertwaxwell2", "expertwaxwell3", "expertwaxwell4", "expertwalter1", "expertwalter3", "expertwalter4", "expertwortox1", "expertwortox3", "expertworm1", "expertworm2", "expertwurt1", "expertwurt2", "expertwanda1", "expertwanda2", "expertwonk1", "expertwonk2",
    -- Crafting [carpentercraft]
    "ancientstation", "lunarcraft", "pearlcraft", "rabbitkingcraft", "crittercraft", "madsciencecraft", "eventcraft", "carnivalcraft", "klaussackbuilder", "bossitemcraft", "dencraft", "clustercraft", "multicraft",
    -- Instant
    "addstat", "reviveall", "levelup", "material", "robinegg", "killhound", "openrift",
    -- Global
    "eternalcage", "eternalicebox", "eternalthermal", "easyfarm", "easybeef", "icyweed", "bosshunting", "stackinfinite", "insightinfinite", "bosshp", "bossdmg", "mermbuff", "spiderbuff", "riftcontroller"
}
local perk_character_exceptions = {
    healthup = { wanda = true },
    healthregenup = { wanda = true },
    lifestealup = { wanda = true },
    strongergrip = { wurt = true },
    warlychef = { warly = true },
}
local character_name_map = {
    wathg = "wathgrithr", wonk = "wonkey", wolf = "wolfgang",
    wax = "waxwell", wicker = "wickerbottom", wx = "wx78", worm = "wormwood"
}

local hideperk_config = TUNING.CHASNI_CONFIG and TUNING.CHASNI_CONFIG.HIDEPERK or {}
local function get_hideperk_value(key)
    return hideperk_config[key] or false
end

local function create_perk(name, exception, only)
    local final_exception = exception or {}
    final_exception.all = get_hideperk_value(string.upper(name))
    return {
        name = name,
        exception = final_exception,
        only = only
    }
end

local perk_list = {}
for _, name in ipairs(perk_names) do
    local char, _ = name:match("^expert([a-zA-Z]+)(%d+)$")
    if char then
        char = character_name_map[char] or char
        table.insert(perk_list, create_perk(name, perk_character_exceptions[name], char))
    else
        table.insert(perk_list, create_perk(name, perk_character_exceptions[name]))
    end
end
local function generate_table(names, counts)
    local result = {}
    local start_index = 1
    for _, name in ipairs(names) do
        table.insert(result, {
            name = name,
            count = counts[name],
            start = start_index
        })
        start_index = start_index + counts[name]
    end
    return result
end

return {
    ach_tab = generate_table(ach_tab_names, ach_tab_counts),
    ach_list = ach_names,

    --completeamount = self.owner.currentcomplete:value(),
    perk_tab = generate_table(perk_tab_names, perk_tab_counts),
    perk_list = perk_list
}

--example data :
--[[
tabs = {
    ["name"] = "food",
    ["count"] = 5,
    ["start"] = 1,
},
perk_list {
    name = name,
    exception = exception or { all = get_hideperk_value(string.upper(name)) },
    only = only
}
]]--