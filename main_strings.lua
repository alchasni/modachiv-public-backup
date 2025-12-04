GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI = {
    ["complA"] = "Completed Achievement [",
    ["br2"] = "]",
    ["space"] = "   ",
    ["obt"] = "Obtained ",
    ["points"] = " Points",
    ["br1"] = "[",
    ["viewA"] = "View Achievements",
    ["viewR"] = "View Rewards",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "Completed: ",
    ["obta"] = "Obtained：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "Knight:",
    ["sbish"] = "Bishop:",
    ["srook"] = "Rook:",
    ["twin1"] = "Retinazor:",
    ["twin2"] = "Spazmatism:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "Moose/Goose:",
    ["season2"] = "Antlion:",
    ["season3"] = "Bearger:",
    ["season4"] = "Deerclops:",
    ["mutated1"] = "Varg:",
    ["mutated2"] = "Bearger:",
    ["mutated3"] = "Deerclops:",
    ["set"] = "Settings",
    ["zoomI"] = "Zoom in",
    ["zoomO"] = "Zoom out",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "Achievements",
    ["taskTitle"] = "Seasonal Tasks",
    ["levelTitle"] = "Level (v7.0.4)",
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
    ["close"] = "Close",
    ["resetR"] = "Reset Rewards",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "Reset",
    ["resetinfo"] = "Resetting will remove all upgrades and refund "..math.ceil(reset_refund_percentage*100).."% points. You also get a temporary health penalty.",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "Food",
    ["life"] = "Life",
    ["hurt"] = "Hurt",
    ["work"] = "Work",
    ["have"] = "Have",
    ["stat"] = "Stat",
    ["bond"] = "Bond",
    ["talk"] = "Talk",
    ["vile"] = "Vile",
    ["slay"] = "Slay",
    ["duel"] = "Duel",
    ["boss"] = "Boss",
    ["misc"] = "Misc",
    ["mile"] = "Mile",
    ["task"] = "Task",
    ["attributes"] = "Attributes",
    ["abilities"] = "Abilities",
    ["expert"] = "Expertise",
    ["expert2"] = "Expertise 2",
    ["expert3"] = "Expertise 3",
    ["crafting"] = "Produce",
    ["single"] = "Instant",
    ["global"] = "Global",
    ["attributelabels"] = "Hunger:\nSanity:\nHealth:\nDamage:\nDefence:\nSpeed:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "Upgrades are applied to the base values without items.\nValues shown here are final values after applying all effects.",
    ["availablePoints"] = "Available Points: ",
    ["overallxp"] = "Overall XP: ",
    ["eatkitschyidol"] = "Uneaten Kitschy Idols:",
    ["foodwarly"] = "Uncook Food:",
    ["feedwebber"] = "Missing Spider:",
    ["giantplant"] = "Remaining Giant Plants:",
    ["glassmaker"] = "Giant Glasses Needed:",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "Walked Turfs:",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "Cost",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "Connoisseur",
        ["description"] = "Eat "..ach_lists.supereat.current.." food",
        ["info"] = "ate "..ach_lists.supereat.current.." food",
    },
    ["eathot"] = {
        ["name"] = "Cold Windy Night",
        ["description"] = "Eat a dish that warms you up while freezing",
        ["info"] = "ate warm food",
    },
    ["eatcold"] = {
        ["name"] = "Hot Sunny Day",
        ["description"] = "Eat a dish that cools you down while overheating",
        ["info"] = "ate cold food",
    },
    ["eatmandrake"] = {
        ["name"] = "420",
        ["description"] = "Eat a cooked mandrake",
        ["info"] = "ate a cooked mandrake",
    },
    ["eatguardianhorn"] = {
        ["name"] = "Missclick?",
        ["description"] = "Eat a guardian's horn",
        ["info"] = "ate a guardian's horn",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "Unaffected",
        ["description"] = "Eat "..ach_lists.eatmonsterlasagna.current.." monster lasagna in 60 second",
        ["info"] = "ate "..ach_lists.eatmonsterlasagna.current.." monster lasagna in 60 second",
    },
    ["eatfavourite"] = {
        ["name"] = "Yummy",
        ["description"] = "Eat "..ach_lists.eatfavourite.current.." character's favourite food",
        ["info"] = "ate "..ach_lists.eatfavourite.current.." character's favourite food",
    },
    ["eatgear"] = {
        ["name"] = "Upgrade",
        ["description"] = "Eat "..ach_lists.eatgear.current.." gears",
        ["info"] = "ate "..ach_lists.eatgear.current.." gears",
    },
    ["eatkitschyidol"] = {
        ["name"] = "Food Coma",
        ["description"] = "Eat all kitschy idols",
        ["info"] = "ate every kitschy idol type",
    },
    ["feedplayer"] = {
        ["name"] = "Mukbang",
        ["description"] = "Feed other players "..ach_lists.feedplayer.current.." times with a dish",
        ["info"] = "fed other players "..ach_lists.feedplayer.current.." times",
    },
    ["feedwebber"] = {
        ["name"] = "Voodoo Switcheroo",
        ["description"] = "Feed roaming spiders all switcherdoodles",
        ["info"] = "fed roaming spiders switcherdoodles",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "Newbie",
        ["description"] = "Get killed by Charlie",
        ["info"] = "got killed by charlie",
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
        ["name"] = "Deteriorated",
        ["description"] = "Die from toadstool's spore clouds",
        ["info"] = "rotted away in spore clouds",
    },
    ["death"] = {
        ["name"] = "Team Burden",
        ["description"] = "Die "..ach_lists.death.current.." times",
        ["info"] = "died "..ach_lists.death.current.." times",
    },
    ["reviveeffigy"] = {
        ["name"] = "You only live twice",
        ["description"] = "Revive with a meat effigy",
        ["info"] = "revived by a meat effigy",
    },
    ["revivewanda"] = {
        ["name"] = "Second Chance",
        ["description"] = "Revive with a second chance watch",
        ["info"] = "revived by second chance watch",
    },
    ["reviveamulet"] = {
        ["name"] = "Reflection",
        ["description"] = "Revive "..ach_lists.reviveamulet.current.." times with an amulet",
        ["info"] = "revived "..ach_lists.reviveamulet.current.." times with an amulet",
    },
    ["revive"] = {
        ["name"] = "Messiah",
        ["description"] = "Revive other players "..ach_lists.revive.current.." times",
        ["info"] = "revived others "..ach_lists.revive.current.." times",
    },
    ["healtillweed"] = {
        ["name"] = "Hophead Remedy",
        ["description"] = "Heal with a tillweed salve",
        ["info"] = "healed by a tillweed salve",
    },
    ["healwortox"] = {
        ["name"] = "Heal from the Hell",
        ["description"] = "Heal with a Wortox soul "..ach_lists.healwortox.current.." times",
        ["info"] = "healed by a wortox soul "..ach_lists.healwortox.current.." times",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "Pacifist",
        ["description"] = "Do no damage for "..(ach_lists.pacifist.current/60).." minutes",
        ["info"] = "did no damage for "..(ach_lists.pacifist.current/60).." minutes",
    },
    ["damagedeal"] = {
        ["name"] = "Savage",
        ["description"] = "Deal "..ach_lists.damagedeal.current.." damage",
        ["info"] = "dealt over "..ach_lists.damagedeal.current.." damage",
    },
    ["tank"] = {
        ["name"] = "Tank",
        ["description"] = "Take "..ach_lists.tank.current.." damage",
        ["info"] = "took over "..ach_lists.tank.current.." damage",
    },
    ["dmgnodmg"] = {
        ["name"] = "Dodgemaster",
        ["description"] = "Deal "..(ach_lists.dmgnodmg.current/1000).."k damage without taking damage",
        ["info"] = "dodged attacks and dealt "..ach_lists.dmgnodmg.current.." damage",
    },
    ["burn"] = {
        ["name"] = "As Hot as Fire",
        ["description"] = "Catch fire",
        ["info"] = "caught on fire",
    },
    ["freeze"] = {
        ["name"] = "As Cold as Ice",
        ["description"] = "Get frozen",
        ["info"] = "got frozen",
    },
    ["drown"] = {
        ["name"] = "Back Stroke",
        ["description"] =  "Try to swim in the ocean",
        ["info"] = "drowned while trying to swim",
    },
    ["lightning"] = {
        ["name"] = "Nimbus",
        ["description"] = "Get struck by lightning",
        ["info"] = "got struck by a lightning",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "Gardener",
        ["description"] = "Plant "..ach_lists.plantmaster.current.." trees or seeds",
        ["info"] = "planted "..ach_lists.plantmaster.current.." trees or seeds",
    },
    ["fishmaster"] = {
        ["name"] = "Fisherman",
        ["description"] = "Catch "..ach_lists.fishmaster.current.." fish",
        ["info"] = "caught "..ach_lists.fishmaster.current.." fish",
    },
    ["pickmaster"] = {
        ["name"] = "Hoarder",
        ["description"] = "Gather "..ach_lists.pickmaster.current.." times",
        ["info"] = "gathered "..ach_lists.pickmaster.current.." times",
    },
    ["chopmaster"] = {
        ["name"] = "Woodcutter",
        ["description"] = "Chop or dig "..ach_lists.chopmaster.current.." trees",
        ["info"] = "chopped or dug "..ach_lists.chopmaster.current.." trees",
    },
    ["minemaster"] = {
        ["name"] = "Miner",
        ["description"] = "Mine "..ach_lists.minemaster.current.." times",
        ["info"] = "mined "..ach_lists.minemaster.current.." times",
    },
    ["cookmaster"] = {
        ["name"] = "Executive Chef",
        ["description"] = "Make "..ach_lists.cookmaster.current.." crock pot dishes",
        ["info"] = "made "..ach_lists.cookmaster.current.." crock pot dishes",
    },
    ["buildmaster"] = {
        ["name"] = "Artisan",
        ["description"] = "Craft "..ach_lists.buildmaster.current.." times",
        ["info"] = "crafted "..ach_lists.buildmaster.current.." times",
    },
    ["honeymaster"] = {
        ["name"] = "Beekeeper",
        ["description"] = "Harvest honey from a full beebox "..ach_lists.honeymaster.current.." times",
        ["info"] = "harvested honey from a full beebox "..ach_lists.honeymaster.current.." times",
    },
    ["jerkymaster"] = {
        ["name"] = "Sunbather",
        ["description"] = "Harvest drying racks "..ach_lists.jerkymaster.current.." times",
        ["info"] = "harvested drying racks "..ach_lists.jerkymaster.current.." times",
    },
    ["flowermaster"] = {
        ["name"] = "Florist",
        ["description"] = "Plant a flower "..ach_lists.flowermaster.current.." times",
        ["info"] = "planted a flower "..ach_lists.flowermaster.current.." times",
    },
    ["fertilizemaster"] = {
        ["name"] = "Horticulturists",
        ["description"] = "Fertilize plants "..ach_lists.fertilizemaster.current.." times",
        ["info"] = "fertilized plants "..ach_lists.fertilizemaster.current.." times",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "Arborist",
        ["description"] = "Fertilize big trees "..ach_lists.fertilizebigmaster.current.." times",
        ["info"] = "Fertilized big trees "..ach_lists.fertilizebigmaster.current.." times",
    },
    ["wallmaster"] = {
        ["name"] = "President",
        ["description"] = "Build walls "..ach_lists.wallmaster.current.." times",
        ["info"] = "built walls "..ach_lists.wallmaster.current.." times",
    },
    ["picktumbleweed"] = {
        ["name"] = "Landscaper",
        ["description"] = "Pick "..ach_lists.picktumbleweed.current.." tumbleweeds",
        ["info"] = "picked "..ach_lists.picktumbleweed.current.." tumbleweeds",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "Herbarium",
        ["description"] = "Have "..ach_lists.logs.current.." twigs, logs and cut grass each",
        ["info"] = "has "..ach_lists.logs.current.." twigs, logs and cut grass",
    },
    ["rocks"] = {
        ["name"] = "Amateur Geology",
        ["description"] = "Have "..ach_lists.rocks.current.." rocks and flint each",
        ["info"] = "has "..ach_lists.rocks.current.." rock and flint",
    },
    ["spore"] = {
        ["name"] = "Fungus Catchus",
        ["description"] = "Have "..ach_lists.spore.current.." red, green and blue spores each",
        ["info"] = "has "..ach_lists.spore.current.." red, green and blue Spores",
    },
    ["cursedtrinket"] = {
        ["name"] = "Monke",
        ["description"] = "Have "..ach_lists.cursedtrinket.current.." accursed trinkets",
        ["info"] = "has "..ach_lists.cursedtrinket.current.." accursed trinkets",
    },
    ["equipingkrampussack"] = {
        ["name"] = "Top 1%",
        ["description"] = "Equip a krampus sack",
        ["info"] = "equipped a krampus sack",
    },
    ["equipingskin"] = {
        ["name"] = "Pay to Win",
        ["description"] = "Equip an item with a skin",
        ["info"] = "equipped an item with a skin",
    },
    ["darkheart"] = {
        ["name"] = "Hollow Heart",
        ["description"] = "Catch a possessed shadow atrium",
        ["info"] = "catched a possessed shadow atrium",
    },
    ["luckyrabbit"] = {
        ["name"] = "Oswald the Lucky Rabbit",
        ["description"] = "Catch a fortuitous rabbit",
        ["info"] = "catched a fortuitous rabbit",
    },
    ["giantplant"] = {
        ["name"] = "Green Thumb",
        ["description"] = "Carry each giant crop",
        ["info"] = "carried each giant crop",
    },
    ["glassmaker"] = {
        ["name"] = "Glassblower",
        ["description"] = "Carry each glass spike and castle in your hands",
        ["info"] = "carried each giant glass",
    },
    ["craftnet"] = {
        ["name"] = "High Net Worth",
        ["description"] = "Craft a thulecite bug net",
        ["info"] = "crafted a thulecite bug net",
    },
    ["iridescentgems"] = {
        ["name"] = "Multicoloured",
        ["description"] = "Transmute an iridescent gem",
        ["info"] = "transmuted an iridescent gem",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "Sophisticated",
        ["description"] = "Have > 95% sanity for "..(ach_lists.fullsanity.current/60).." minutes",
        ["info"] = "had over 95% sanity for "..(ach_lists.fullsanity.current/60).." minutes",
    },
    ["fullhunger"] = {
        ["name"] = "Glutton",
        ["description"] = "Have > 95% hunger for "..(ach_lists.fullhunger.current/60).." minutes",
        ["info"] = "had over 95% hunger for "..(ach_lists.fullhunger.current/60).." minutes",
    },
    ["fullmighty"] = {
        ["name"] = "100 Reps",
        ["description"] = "Have > 95% mightiness for "..(ach_lists.fullmighty.current/60).." minutes",
        ["info"] = "had over 95% mightiness for "..(ach_lists.fullmighty.current/60).." minutes",
    },
    ["fullsinginsp"] = {
        ["name"] = "Mezzo-soprano",
        ["description"] = "Have > 95% Inspiration for "..(ach_lists.fullsinginsp.current/60).." minutes",
        ["info"] = "had over 95% inspiration for "..(ach_lists.fullsinginsp.current/60).." minutes",
    },
    ["sanitymaxwell"] = {
        ["name"] = "Mental Disorder",
        ["description"] = "Reduce max sanity by 50% for "..(ach_lists.sanitymaxwell.current/60).." minutes",
        ["info"] = "reduced max sanity by 50% for "..(ach_lists.sanitymaxwell.current/60).." minutes",
    },
    ["nosanity"] = {
        ["name"] = "No Sane No Gain",
        ["description"] = "Insane for "..(ach_lists.nosanity.current/60).." minutes",
        ["info"] = "stayed insane for "..(ach_lists.nosanity.current/60).." minutes",
    },
    ["lunacy"] = {
        ["name"] = "Lunatic",
        ["description"] = "Enlightened for "..(ach_lists.lunacy.current/60).." minutes",
        ["info"] = "stayed enlightened for "..(ach_lists.lunacy.current/60).." minutes",
    },
    ["starve"] = {
        ["name"] = "Do Starve Together",
        ["description"] = "Starve for "..(ach_lists.starve.current/60).." minutes",
        ["info"] = "starved for "..(ach_lists.starve.current/60).." minutes",
    },
    ["icebody"] = {
        ["name"] = "Hypothermia",
        ["description"] = "Freeze for "..(ach_lists.icebody.current/60).." minutes",
        ["info"] = "froze for "..(ach_lists.icebody.current/60).." minutes",
    },
    ["firebody"] = {
        ["name"] = "Hyperthermia",
        ["description"] = "Overheat for "..(ach_lists.firebody.current/60).." minutes",
        ["info"] = "overheat for "..(ach_lists.firebody.current/60).." minutes",
    },
    ["moistbody"] = {
        ["name"] = "Soaking Wet",
        ["description"] = "Stay completely wet for "..(ach_lists.moistbody.current/60).." minutes",
        ["info"] = "stay wet for "..(ach_lists.moistbody.current/60).." minutes",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "Bunny Leader",
        ["description"] = "Befriend "..ach_lists.friendbunny.current.." bunnymen",
        ["info"] = "befriended bunnymen "..ach_lists.friendbunny.current.." times",
    },
    ["friendmerm"] = {
        ["name"] = "Merm leader",
        ["description"] = "Befriend "..ach_lists.friendmerm.current.." merms",
        ["info"] = "befriended merms "..ach_lists.friendmerm.current.." times",
    },
    ["friendcat"] = {
        ["name"] = "Cat Person",
        ["description"] = "Befriend "..ach_lists.friendcat.current.." catcoons",
        ["info"] = "befriended catcoons "..ach_lists.friendcat.current.." times",
    },
    ["friendrocky"] = {
        ["name"] = "Sparring Partner",
        ["description"] = "Befriend "..ach_lists.friendrocky.current.." rock lobsters",
        ["info"] = "befriended rock lobsters "..ach_lists.friendrocky.current.." times",
    },
    ["friendclockwork"] = {
        ["name"] = "Name?",
        ["description"] = "Befriend "..ach_lists.friendclockwork.current.." clockwork rook",
        ["info"] = "befriended clockwork rooks "..ach_lists.friendclockwork.current.." times",
    },
    ["mandrake"] = {
        ["name"] = "Elf of the Forest",
        ["description"] = "Befriend "..ach_lists.mandrake.current.." mandrakes",
        ["info"] = "befriended "..ach_lists.mandrake.current.." mandrakes",
    },
    ["snowchester"] = {
        ["name"] = "Cool Guy",
        ["description"] = "Transform chester into a freezer",
        ["info"] = "transformed chester into a freezer",
    },
    ["musichutch"] = {
        ["name"] = "Party",
        ["description"] = "Transform hutch into a music player",
        ["info"] = "transformed hutch into a music player",
    },
    ["smallbird"] = {
        ["name"] = "Angry Teenager",
        ["description"] = "Incubate a tallbird egg",
        ["info"] = "incubated a tallbird egg",
    },
    ["friendlylavae"] = {
        ["name"] = "Warm Friend",
        ["description"] = "Incubate a hot lavae egg",
        ["info"] = "incubated a lavae egg",
    },
    -- # TALK
    ["pigkingtrading"] = {
        ["name"] = "Trader",
        ["description"] = "Give "..ach_lists.pigkingtrading.current.." trinkets to pig king",
        ["info"] = "gave "..ach_lists.pigkingtrading.current.." trinkets to pig king",
    },
    ["icetrading"] = {
        ["name"] = "Trader But Cold",
        ["description"] = "Give "..ach_lists.icetrading.current.." heavy fish to frostjaw",
        ["info"] = "gave "..ach_lists.icetrading.current.." heavy fish to frostjaw",
    },
    ["pearltrading"] = {
        ["name"] = "She Sells Seashells",
        ["description"] = "Give "..ach_lists.pearltrading.current.." items other than fish to Pearl",
        ["info"] = "gave "..ach_lists.pearltrading.current.." items to Pearl",
    },
    ["wagstafftrading"] = {
        ["name"] = "Reliable Assistant",
        ["description"] = "Give "..ach_lists.wagstafftrading.current.." tools to the grainy transmission",
        ["info"] = "gave "..ach_lists.wagstafftrading.current.." tools to the grainy transmission",
    },
    ["dance"] = {
        ["name"] = "Dancing Star",
        ["description"] = "Dance with your friends",
        ["info"] = "danced with friends",
    },
    ["pipspook"] = {
        ["name"] = "Casper the Friendly Ghost",
        ["description"] = "Help pipspooks "..ach_lists.pipspook.current.." times",
        ["info"] = "helped pipspooks "..ach_lists.pipspook.current.." times",
    },
    ["dodgecharlie"] = {
        ["name"] = "Sibling Rivalry",
        ["description"] = "Dodge "..ach_lists.dodgecharlie.current.." attacks from your sister, Charlie",
        ["info"] = "dodged "..ach_lists.dodgecharlie.current.." charlie attacks",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "Murder-Fly",
        ["description"] = "Murder "..ach_lists.killbutterfly.current.." butterflies",
        ["info"] = "murdered "..ach_lists.killbutterfly.current.." butterflies",
    },
    ["killbird"] = {
        ["name"] = "Ornithophobia",
        ["description"] = "Murder "..ach_lists.killbird.current.." non hostile birds",
        ["info"] = "murdered "..ach_lists.killbird.current.." birds",
    },
    ["killgloomer"] = {
        ["name"] = "First Blood",
        ["description"] = "Murder Glommer",
        ["info"] = "murdered glommer",
    },
    ["killchester"] = {
        ["name"] = "Double Kill",
        ["description"] = "Murder Chester",
        ["info"] = "murdered chester",
    },
    ["killhutch"] = {
        ["name"] = "Tripple Kill",
        ["description"] = "Murder Fugu Hutch while dying",
        ["info"] = "murdered fugu hutch while having less than 10 health",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "Ultra Kill",
        ["description"] = "Murder the friendly fruit fly",
        ["info"] = "murdered the friendly fruit fly",
    },
    ["killotterhouse"] = {
        ["name"] = "Home Wrecker",
        ["description"] = "Destroy marotter den",
        ["info"] = "Destroyed marotter den",
    },
    ["hitstagehand"] = {
        ["name"] = "Oh No.. Our Table, It's Broken",
        ["description"] = "Hammer the stagehand until it drops something",
        ["info"] = "got the endtable blueprint violently...",
    },
    ["hauntpig"] = {
        ["name"] = "Paranormal Activity",
        ["description"] = "Haunt "..ach_lists.hauntpig.current.." pigmen",
        ["info"] = "haunted "..ach_lists.hauntpig.current.." pigmen",
    },
    ["passtrinket"] = {
        ["name"] = "Last Will",
        ["description"] = "Pass a cursed trinket to another player",
        ["info"] = "passed a cursed trinket to another player",
    },
    ["waterballoon"] = {
        ["name"] = "Water Fight",
        ["description"] = "Throw "..ach_lists.waterballoon.current.." water balloons at another player",
        ["info"] = "threw "..ach_lists.waterballoon.current.." water balloons at another player",
    },
    ["vilewormwood"] = {
        ["name"] = "Deforestation",
        ["description"] = "Destroy "..ach_lists.vilewormwood.current.." plants near Wormwood",
        ["info"] = "destroyed "..ach_lists.vilewormwood.current.." plants near wormwood",
    },
    ["playwes"] = {
        ["name"] = "Joker",
        ["description"] = "Play as Wes",
        ["info"] = "played as wes",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "Short Circuit",
        ["description"] = "Kill "..ach_lists.lightninggoat.current.." charged volt goats",
        ["info"] = "killed "..ach_lists.lightninggoat.current.." charged volt goats",
    },
    ["beefalo"] = {
        ["name"] = "Butcher",
        ["description"] = "Kill "..ach_lists.beefalo.current.." beefalos that are in heat",
        ["info"] = "killed "..ach_lists.beefalo.current.." beefalos in heat",
    },
    ["koalefant"] = {
        ["name"] = "Ivory Hunter",
        ["description"] = "Kill "..ach_lists.koalefant.current.." winter koalefants",
        ["info"] = "killed "..ach_lists.koalefant.current.." winter koalefants",
    },
    ["saladmander"] = {
        ["name"] = "Ripe Salad",
        ["description"] = "Kill "..ach_lists.saladmander.current.." ripe saladmanders",
        ["info"] = "killed "..ach_lists.saladmander.current.." ripe saladmanders",
    },
    ["horrorhound"] = {
        ["name"] = "Zombies",
        ["description"] = "Kill "..ach_lists.horrorhound.current.." horror hounds",
        ["info"] = "killed "..ach_lists.horrorhound.current.." horror hounds",
    },
    ["werepig"] = {
        ["name"] = "Lycanthropy",
        ["description"] = "Kill "..ach_lists.werepig.current.." werepigs",
        ["info"] = "killed "..ach_lists.werepig.current.." werepigs",
    },
    ["beardlord"] = {
        ["name"] = "Cuniculture",
        ["description"] = "Kill "..ach_lists.beardlord.current.." bunnyman while insane",
        ["info"] = "killed "..ach_lists.beardlord.current.." bunnyman while insane",
    },
    ["mosling"] = {
        ["name"] = "Chicken Dinner",
        ["description"] = "Kill "..ach_lists.mosling.current.." angry moslings",
        ["info"] = "killed "..ach_lists.mosling.current.." angry moslings",
    },
    ["birchnut"] = {
        ["name"] = "Deez nuts",
        ["description"] = "Chop down "..ach_lists.birchnut.current.." poison birchnut trees",
        ["info"] = "chopped "..ach_lists.birchnut.current.." posion birchnut trees",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "Larvicide",
        ["description"] = "Solo kill "..ach_lists.lavae.current.." lavaes",
        ["info"] = "solo killed "..ach_lists.lavae.current.." lavaes",
    },
    ["spiderqueen"] = {
        ["name"] = "Queen Gambit",
        ["description"] = "Solo kill "..ach_lists.spiderqueen.current.." spiderqueens",
        ["info"] = "solo killed "..ach_lists.spiderqueen.current.." spiderqueens",
    },
    ["pengul"] = {
        ["name"] = "The Walking Dead",
        ["description"] = "Solo kill "..ach_lists.pengul.current.." moonrock pengulls",
        ["info"] = "solo killed "..ach_lists.pengul.current.." moonrock pengulls",
    },
    ["tentapillar"] = {
        ["name"] = "Hentai Collection",
        ["description"] = "Solo kill "..ach_lists.tentapillar.current.." tentapillars",
        ["info"] = "solo killed "..ach_lists.tentapillar.current.." tentapillars",
    },
    ["seaweed"] = {
        ["name"] = "Water Weeding",
        ["description"] = "Solo kill "..ach_lists.seaweed.current.." sea weed",
        ["info"] = "solo killed "..ach_lists.seaweed.current.." sea weed",
    },
    ["grassgator"] = {
        ["name"] = "Florida Man",
        ["description"] = "Solo kill "..ach_lists.grassgator.current.." grass gator",
        ["info"] = "solo killed "..ach_lists.grassgator.current.." grass gator",
    },
    ["ewecus"] = {
        ["name"] = "Sticky Situation",
        ["description"] = "Solo kill an ewecus",
        ["info"] = "solo killed an ewecus",
    },
    ["ghost"] = {
        ["name"] = "Ghostbusters",
        ["description"] = "Solo kill a ghost",
        ["info"] = "solo killed a ghost",
    },
    ["gnarwail"] = {
        ["name"] = "Narfail",
        ["description"] = "Solo kill a gnarwail",
        ["info"] = "solo killed a gnarwail",
    },
    ["rockjaw"] = {
        ["name"] = "Shark Finning",
        ["description"] = "Solo kill a rockjaw",
        ["info"] = "solo killed a rockjaw",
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
        ["name"] = "The Grinch",
        ["description"] = "Defeat Klaus",
        ["info"] = "defeated klaus",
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
        ["name"] = "Check Mate",
        ["description"] = "Defeat all level 3 shadow chess pieces",
        ["info"] = "defeated all level 3 shadow chess pieces",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient bosses",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "Eclipse",
        ["description"] = "Defeat the Celestial Champion",
        ["info"] = "defeated the celestial champion",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "Cuisses de Grenouille",
        ["description"] = "Defeat Misery Toadstool",
        ["info"] = "defeated misery toadstool",
    },
    ["twinterror"] = {
        ["name"] = "An Eye for An Eye",
        ["description"] = "Defeat Retinazor and Spazmatism",
        ["info"] = "defeated retinazor and spazmatism",
    },
    ["seasonboss"] = {
        ["name"] = "Seasonal Fighter",
        ["description"] = "Defeat all seasonal bosses",
        ["info"] = "defeated all seasonal bosses",
    },
    ["mutationboss"] = {
        ["name"] = "Mutational Fighter",
        ["description"] = "Defeat all mutated bosses",
        ["info"] = "defeated all mutated bosses",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = "Salvage-ou Mashira!",
        ["description"] = "Open a sunken chest",
        ["info"] = "opened a sunken chest",
    },
    ["piratechest"] = {
        ["name"] = "X Marks the Spot",
        ["description"] = "Dig a pirate stash",
        ["info"] = "dug a pirate stash",
    },
    ["sitting"] = {
        ["name"] = "Witnessing Chair",
        ["description"] = "Sit",
        ["info"] = "sat down",
    },
    ["sacrificecotl"] = {
        ["name"] = "Cult Member",
        ["description"] = "Cook a rabbit over the lamb idol",
        ["info"] = "cooked a rabbit over the lamb idol",
    },
    ["sewing"] = {
        ["name"] = "Sewer?",
        ["description"] = "Use a sewing kit",
        ["info"] = "used a sewing kit",
    },
    ["wither"] = {
        ["name"] = "The Forgotten One",
        ["description"] = "Gather "..ach_lists.wither.current.." withered flowers",
        ["info"] = "gathered "..ach_lists.wither.current.." withered flowers",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "Annabear Doll",
        ["description"] = "Transform Bernie into BERNIE!",
        ["info"] = "transformed bernie into BERNIE!",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "New Beginning",
        ["description"] = "Enter the constant",
        ["info"] = "entered the constant",
    },
    ["starspent"] = {
        ["name"] = "Super Star",
        ["description"] = "Spend "..ach_lists.starspent.current.." stars",
        ["info"] = "spent "..ach_lists.starspent.current.." stars on perks",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "Dedicated",
        ["description"] = "Survive "..ach_lists.oldage.current.." days",
        ["info"] = "survived for "..ach_lists.oldage.current.." days",
    },
    ["walkalot"] = {
        ["name"] = "Hiker",
        ["description"] = "Walk for "..(ach_lists.walkalot.current/60).." minutes",
        ["info"] = "walked for "..(ach_lists.walkalot.current/60).." minutes",
    },
    ["stopalot"] = {
        ["name"] = "Statue",
        ["description"] = "Stand "..(ach_lists.stopalot.current/60).." minutes",
        ["info"] = "remained immobile for "..(ach_lists.stopalot.current/60).." minutes",
    },
    ["caveage"] = {
        ["name"] = "Caveman",
        ["description"] = "Stay in the caves for "..(ach_lists.caveage.current/60).." minutes",
        ["info"] = "stayed in the caves for "..(ach_lists.caveage.current/60).." minutes",
    },
    ["waterage"] = {
        ["name"] = "Sailor",
        ["description"] = "Stay off land for "..(ach_lists.waterage.current/60).." minutes",
        ["info"] = "stayed off land for "..(ach_lists.waterage.current/60).." minutes",
    },
    ["rider"] = {
        ["name"] = "Cowboy",
        ["description"] = "Ride a beefalo for "..(ach_lists.rider.current/60).." minutes",
        ["info"] = "rode a beefalo for "..(ach_lists.rider.current/60).." minutes",
    },
    ["riderwoby"] = {
        ["name"] = "Big Doggo",
        ["description"] = "Ride Woby for "..(ach_lists.riderwoby.current/60).." minutes",
        ["info"] = "rode woby for "..(ach_lists.riderwoby.current/60).." minutes",
    },
    ["walkturf"] = {
        ["name"] = "Explorer",
        ["description"] = "Walk over "..ach_lists.walkturf.current.." different turfs",
        ["info"] = "walked over "..ach_lists.walkturf.current.." different turfs",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "Graduation",
        ["description"] = "Complete all achievements",
        ["info"] = "completed every achievement",
    },
    -- # TASK
    ["task1"] = {
        ["name"] = "Seasonal task 1",
        ["description"] = 1,
        ["info"] = "completed seasonal task 1",
    },
    ["task2"] = {
        ["name"] = "Seasonal task 2",
        ["description"] = 2,
        ["info"] = "completed seasonal task 2",
    },
    ["task3"] = {
        ["name"] = "Seasonal task 3",
        ["description"] = 3,
        ["info"] = "completed seasonal task 3",
    },
    ["task4"] = {
        ["name"] = "Seasonal task 4",
        ["description"] = 4,
        ["info"] = "completed seasonal task 4",
    },
    ["task5"] = {
        ["name"] = "Seasonal task 5",
        ["description"] = 5,
        ["info"] = "completed seasonal task 5",
    },
    ["task6"] = {
        ["name"] = "Seasonal task 6",
        ["description"] = 6,
        ["info"] = "completed seasonal task 6",
    },
}

STRINGS.PERKS={
    -- # ATTRIBUTE
    ["hungerup"] = {
        ["name"]="Hunger +",
        ["description"]="Increase hunger by "..allachiv_coindata["hungerup"],
    },
    ["healthup"] = {
        ["name"]="Health +",
        ["description"]="Increase health by "..allachiv_coindata["healthup"],
    },
    ["sanityup"] = {
        ["name"]="Sanity +",
        ["description"]="Increase sanity by "..allachiv_coindata["sanityup"],
    },
    ["healthregenup"] = {
        ["name"]="Health Regen +",
        ["description"]="Increase health regen by "..allachiv_coindata["healthregenup"].."/s",
    },
    ["hungerrateup"] = {
        ["name"]="Hunger Rate -",
        ["description"]="Decrease hunger rate by "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."%",
    },
    ["sanityregenup"] = {
        ["name"]="Sanity Regen +",
        ["description"]="Increase sanity regen by "..allachiv_coindata["sanityregenup"].."/s",
    },
    ["speedup"] = {
        ["name"]="Speed +",
        ["description"]="Increase movement speed by "..(math.ceil(allachiv_coindata["speedup"]*100)).."%",
    },
    ["absorbup"] = {
        ["name"]="Defense +",
        ["description"]="Increase defense by "..(math.ceil(allachiv_coindata["absorbup"]*100)).."%",
    },
    ["damageup"] = {
        ["name"]="Damage +",
        ["description"]="Increase damage by "..(math.ceil(allachiv_coindata["damageup"]*100)).."%",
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
        ["name"]="Critical Chance +",
        ["description"]="Increase chance to deal critical damage by "..(math.ceil(allachiv_coindata["criticalup"]*100)).."%",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="Lifesteal +",
        ["description"]="Increase lifesteal by "..(math.ceil(allachiv_coindata["lifestealup"]*100)).."%",
    },
    ["fireflylightup"] = {
        ["name"]="Dim Light +",
        ["description"]="Increase light radius of off you by "..(math.ceil(allachiv_coindata["fireflylightup"])),
    },
    ["scaleup"] = {
        ["name"]="Scale +",
        ["description"]="Increase the size of your character by "..(math.ceil(allachiv_coindata["scaleup"]*100)).."%",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="Nanobots +",
        ["description"]="Increase Equipped equipments item's durability regen by "..(allachiv_coindata["repairitemup"]).."% /s",
    },
    ["repairmagiup"] = {
        ["name"]="Archmage +",
        ["description"]="Increase Equipped magical item's durability regen by "..(allachiv_coindata["repairmagiup"]).."% /s",
    },
    ["repairfoodup"] = {
        ["name"]="Re-Freshness +",
        ["description"]="Increases the freshness restoration rate of spoilable items in inventory by "..(allachiv_coindata["repairfoodup"]).." point /s",
    },
    ["krampussackup"] = {
        ["name"]="Sack Seeker +",
        ["description"]="Increase the drop chance of Krampus Sack by "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."%",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="Impermeable",
        ["description"]="Immune to wetness",
    },
    ["icemaster"] = {
        ["name"]="Cold Resist",
        ["description"]="Immune to freezing",
    },
    ["firemaster"] = {
        ["name"]="Heat Resist",
        ["description"]="Immune to overheating",
    },
    ["fastworker"] = {
        ["name"]="Swift Hands",
        ["description"]="Gather and craft faster",
    },
    ["minefaster"] = {
        ["name"]="Mine Master",
        ["description"]="Mine stone instantly",
    },
    ["chopfaster"] = {
        ["name"]="Chop Master",
        ["description"]="Chop trees instantly",
    },
    ["fishfaster"] = {
        ["name"]="Fish Master",
        ["description"]="Catch pond fish instantly",
    },
    ["cookfaster"] = {
        ["name"]="Cook Master",
        ["description"]="Produce crock pot dishes instantly",
    },
    ["warlychef"] = {
        ["name"]="Profesional Chef",
        ["description"]="Gain the ability to use red kitchenwares",
    },
    ["trinketowner"] = {
        ["name"]="Enchantmemento",
        ["description"]="Able to equip certain trinkets to gain certain special abilities",
    },
    ["strongergrip"] = {
        ["name"]="Strong Grip",
        ["description"]="Stronger grip, cannot be disarmed",
    },
    ["doublehealed"] = {
        ["name"]="Rapid Healing",
        ["description"]="Healing items heal 2x as much",
    },
    ["doublepick"] = {
        ["name"]="Harvester",
        ["description"]="Double items from gathering",
    },
    ["doubledrop"] = {
        ["name"]="Loot Goblin",
        ["description"]="Gain double loot from killing monsters",
    },
    ["doubleworkdrop"] = {
        ["name"]="Effective worker",
        ["description"]="Gain double loot from trees and boulders",
    },
    ["buildcheaper"] = {
        ["name"]="Cut Corners",
        ["description"]="Crafting requires only half the materials",
    },
    ["supercritter"] = {
        ["name"]="Super Pet",
        ["description"]="Critter following you will gain additional passives",
    },
    ["blueprintextractor"] = {
        ["name"]="Human Cartographer",
        ["description"]="Active : Deconstruct paper into materials",
    },
    ["itemmerger"] = {
        ["name"]="Human Smelter",
        ["description"]="Active : Merge inventory items durability",
    },
    ["itemcleaner"] = {
        ["name"]="Human Dumpster",
        ["description"]="Active : Clean up the world",
    },
    ["sharemap"] = {
        ["name"]="Human Navigator",
        ["description"]="Active : Share map progress to other player",
    },
    -- # EXPERTISE
    ["expertwilson1"] = {
        ["name"]="Moonlens Eater",
        ["description"]="Can eat Moonlens to gain permanent stats",
    },
    ["expertwilson2"] = {
        ["name"]="Infinity Stones",
        ["description"]="Having gems in inventory gives benefits",
    },
    ["expertwes1"] = {
        ["name"]="Jokes Character",
        ["description"]="Gain 100% More XP",
    },
    ["expertwes2"] = {
        ["name"]="Still A Joke",
        ["description"]="Can craft new balloons",
    },
    ["expertwoodie1"] = {
        ["name"]="Tamed Beast",
        ["description"]="Full transformation control",
    },
    ["expertwoodie2"] = {
        ["name"]="Human Beaver",
        ["description"]="Can eat woods to gain stats",
    },
    ["expertwoodie3"] = {
        ["name"]="Were-form on Steroid",
        ["description"]="Stronger were-forms",
    },
    ["expertwinona1"] = {
        ["name"]="Bob the Builder",
        ["description"]="Can build advanced structures",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="Crawlers Caller",
        ["description"]="Spawns a random spider while wearing a spiderhat",
    },
    ["expertwebber2"] = {
        ["name"]="Fluffy Whisperer",
        ["description"]="Can craft Fluffy's house and befriend Fluffy",
    },
    ["expertwebber3"] = {
        ["name"]="Arachne Blessing",
        ["description"]="Can craft special spider masks",
    },
    ["expertwx1"] = {
        ["name"]="WX-24",
        ["description"]="Increase max modules to 24",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="Stronger circuit effect",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]="Can craft an upgraded J1-M1 that can scan new creature's data",
    },
    ["expertwillow3"] = {
        ["name"]="Hephaestus Blessing",
        ["description"]="Can craft special equipment",
    },
    ["expertwillow4"] = {
        ["name"]="Ember Spirit",
        ["description"]="Can use ethereal embers to cast new spells",
    },
    ["expertwathg1"] = {
        ["name"]="Zeus Blessing",
        ["description"]="Can craft special equipment",
    },
    ["expertwathg2"] = {
        ["name"]="Opera Diva",
        ["description"]="Can craft new battlesongs",
    },
    ["expertwendy1"] = {
        ["name"]="(Un)Stable Concoction",
        ["description"]="Stronger ghostly elixirs",
    },
    ["expertwendy2"] = {
        ["name"]="José Valim",
        ["description"]="Can craft new elixirs",
    },
    ["expertwendy3"] = {
        ["name"]="Ghostly Bond",
        ["description"]="Sisturn gains additional effects",
    },
    ["expertwolf1"] = {
        ["name"]="Giga Chad",
        ["description"]="Easier to be mighty",
    },
    ["expertwolf2"] = {
        ["name"]="Ares Blessing",
        ["description"]="Can craft special equipment",
    },
    ["expertwalter1"] = {
        ["name"]="Woby on Steroids",
        ["description"]="Woby hunger drain is paused",
    },
    ["expertwalter3"] = {
        ["name"]="Hermes Blessing",
        ["description"]="Can craft special tools",
    },
    ["expertwalter4"] = {
        ["name"]="Projectile Prodigy",
        ["description"]="Can craft special slingshot and ammo",
    },
    ["expertwicker2"] = {
        ["name"]="Magic book Vol I",
        ["description"]="Stronger books",
    },
    ["expertwicker3"] = {
        ["name"]="Magic book Vol II",
        ["description"]="Can craft new books",
    },
    ["expertwaxwell2"] = {
        ["name"]="Goth",
        ["description"]="Strong against shadow mobs, but weak to lunar mobs",
    },
    ["expertwaxwell3"] = {
        ["name"]="Erebus Blessing",
        ["description"]="Can craft special tools",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="Prepared Chef",
        ["description"]="Can craft special equipment",
    },
    ["expertwarly4"] = {
        ["name"]="Cultured Chef",
        ["description"]="Can craft a portable griller and cook new dishes",
    },
    ["expertworm1"] = {
        ["name"]="Persephone Blessing",
        ["description"]="Can craft special tools",
    },
    ["expertworm2"] = {
        ["name"]="Hand of Poop",
        ["description"]="Can fertilize plants by hand. Fertilizing yourself give bonus effect",
    },
    ["expertwortox1"] = {
        ["name"]="Swift Blink",
        ["description"]="Map soul hopping always costs 5",
    },
    ["expertwortox3"] = {
        ["name"]="Hades Blessing",
        ["description"]="Can craft special equipment",
    },
    ["expertwanda1"] = {
        ["name"]="Time to Relax",
        ["description"]="Can craft new watches",
    },
    ["expertwanda2"] = {
        ["name"]="More time to Relax",
        ["description"]="Stronger pocket watches",
    },
    ["expertwurt1"] = {
        ["name"]="Poseidon Blessing",
        ["description"]="Can craft special equipment",
    },
    ["expertwurt2"] = {
        ["name"]="Merm Queen",
        ["description"]="Stronger mermking effect and gain a body guard",
    },
    ["expertwonk1"] = {
        ["name"]="Monkey Paw",
        ["description"]="Wonkey can dig and move under the ground",
    },
    ["expertwonk2"] = {
        ["name"]="Curses as Blessings",
        ["description"]="Wonkey gets stronger the more accursed trinkets in inventory",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="Ancient Builder",
        ["description"]="Able to craft ancient pseudoscience items",
    },
    ["lunarcraft"] = {
        ["name"]="Moon Knight",
        ["description"]="Able to craft lunar items",
    },
    ["pearlcraft"] = {
        ["name"]="Pearl BFF",
        ["description"]="Able to craft Pearls trading items",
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
        ["name"]="The Mad Scientist",
        ["description"]="Able to craft experiments",
    },
    ["eventcraft"] = {
        ["name"]="Celebrate!",
        ["description"]="Able to craft new year event items",
    },
    ["carnivalcraft"] = {
        ["name"]="Festive!",
        ["description"]="Able to craft carnival event items",
    },
    ["klaussackbuilder"] = {
        ["name"]="Christmas Gift",
        ["description"]="Able to craft loot stashes and deer antlers",
    },
    ["bossitemcraft"] = {
        ["name"]="Legendary Blacksmith",
        ["description"]="Able to craft boss equipment items",
    },
    ["dencraft"] = {
        ["name"]="Pokeball",
        ["description"]="Able to craft animal dens and nests",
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
        ["name"]="Fresh Start",
        ["description"]="Set hunger, health, and sanity to max",
    },
    ["reviveall"] = {
        ["name"]="Necromancer",
        ["description"]="Revive all players",
    },
    ["levelup"] = {
        ["name"]="Experienced Adventurer",
        ["description"]="Instantly get 500 XP",
    },
    ["material"] = {
        ["name"]="Prepared Adventurer",
        ["description"]="Get basic resources and food",
    },
    ["robinegg"] = {
        ["name"]="Filial Imprinting",
        ["description"]="Get a robin egg",
    },
    ["killhound"] = {
        ["name"]="Hound Be Gone!",
        ["description"]="Kill all nearby hounds",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="Fawkes Blessing",
        ["description"]="Birds in cages become immortal",
    },
    ["eternalicebox"] = {
        ["name"]="Chrono-fridge",
        ["description"]="Items in fridges and saltboxes slowly regain their freshness",
    },
    ["eternalthermal"] = {
        ["name"]="Thermal Stone Redux",
        ["description"]="Thermal Stone durability will not decrease",
    },
    ["easyfarm"] = {
        ["name"]="Over-fertilize",
        ["description"]="Crops have a greater chance of being giant",
    },
    ["easybeef"] = {
        ["name"]="Beefalo Educator",
        ["description"]="Beefalos can be tamed easier",
    },
    ["icyweed"] = {
        ["name"]="Icy Breezy Lemon Freezy",
        ["description"]="Spawn icy tumbleweeds randomly from trees/stumps during winter",
    },
    ["bosshunting"] = {
        ["name"]="Reign of Giants",
        ["description"]="Suspicious boss piles spawn randomly",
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
        ["name"]="Harder",
        ["description"]="Boss HP scales based on days survived",
    },
    ["bossdmg"] = {
        ["name"]="Stronger",
        ["description"]="Boss damage scales based on days survived",
    },
    ["mermbuff"] = {
        ["name"]="Merm Rising",
        ["description"]="Merm HP and damage scales based on days survived",
    },
    ["spiderbuff"] = {
        ["name"]="Spider infestation",
        ["description"]="Spider HP and damage scales based on days survived",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "Rewards"
STRINGS.CHEAT_ACTIVATED = "CHEAT ACTIVATED! Get 9999 points"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "I am not blessed enough to use this"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "Contains the fourth dimension"
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "Antler of the no eyed deer"
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "Rabbit hole"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "Tallbird Nest"
STRINGS.RECIPE_DESC.HOUNDMOUND = "Hound Mound"
STRINGS.RECIPE_DESC.MOLEHILL = "Burrow"
STRINGS.RECIPE_DESC.CATCOONDEN = "Hollow Stump"
STRINGS.RECIPE_DESC.MONKEYBARREL = "Splumonkey Pod"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "Slurtle Mound"
STRINGS.RECIPE_DESC.WALRUS_CAMP = "Walrus Camp"
STRINGS.RECIPE_DESC.WASPHIVE = "Killer Bee Hive"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "Sea Strider Nest"
STRINGS.RECIPE_DESC.SPIDERHOLE = "Spilagmite"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "Shattered Spider Hole"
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
STRINGS.NAMES.BALLOON_BEEFALO = "Beefalo Balloon"
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "Surprise on popping!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "How are they floating?"
STRINGS.NAMES.BALLOON_BUNNYMAN = "Bunnyman Balloon"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "An army may appear!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "How are they floating?"
STRINGS.NAMES.BALLOON_BUTTERFLY = "Butterfly Balloon"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "Flower scented balloon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "How are they floating?"
STRINGS.NAMES.BALLOON_HOUND = "Hound Balloon"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "A little prank wouldn't hurt"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "How are they floating?"
STRINGS.NAMES.BALLOON_MERM = "Merm Balloon"
STRINGS.RECIPE_DESC.BALLOON_MERM = "Maybe someone loves it?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "How are they floating?"
STRINGS.NAMES.BALLOON_PIG = "Pig Balloon"
STRINGS.RECIPE_DESC.BALLOON_PIG = "Perfect gift for the king"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "How are they floating?"
STRINGS.NAMES.BALLOON_TENTACLE = "Tentacle Balloon"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "Is a weapon of some sort"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "How are they floating?"
STRINGS.NAMES.BALLOON_SPIDER = "Spider Balloon"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "I can sneak past cobwebs with this"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "How are they floating?"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "Fluffy's House"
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
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "I hope this gives me spidey senses."
STRINGS.NAMES.WEBBERMASK_DROPPER = "Dangling Depth Dweller Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "Perfect for trick or treating."
STRINGS.NAMES.WEBBERMASK_HIDER = "Cave Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "To cover ugly faces."
STRINGS.NAMES.WEBBERMASK_SPITTER = "Spitter Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER = "That's a spitting image of a spider."
STRINGS.NAMES.WEBBERMASK_MOON = "Shattered Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "Woah! That's scary!"
STRINGS.NAMES.WEBBERMASK_HEALER = "Nurse Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "This one is calming."
STRINGS.NAMES.WEBBERMASK_WATER = "Sea Strider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "Uh! why is it wet?"
STRINGS.NAMES.WEBBERMASK_POISON = "Venomous Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "My face is itchy wearing this"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "Thermoregulator Serum"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = "Its warm but also cold to some degree."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "Like an ice hot coffee."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "Kinetic Brew"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = "Contains electrical charges that decelerates motion."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "Will come in handy when chasing or being chased."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "Moonlight Salve"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "Celestially enchanted liquid."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "Commune with the otherworldly."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "Umbral Tonic"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "Confront the shadows that lurk within."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "Glimmering with the essence of perpetual darkness."
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "I can't do that."
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "I can't transform yet."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "Astrape Tiara"
STRINGS.RECIPE_DESC.THUNDER_HAT = "Sparkling Headgear"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "Power gifted by the gods"
STRINGS.NAMES.THUNDER_SPEAR = "Thunderswolt"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "Sparkling Sword"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "I wonder how old this artifact is?"
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "Need more electric charges."
STRINGS.NAMES.THUNDER_ARMOR = "Thor's Cape"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "Sparkling Cape"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "A cloak worthy of a warrior!"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "Dragon-Head Hat"
STRINGS.RECIPE_DESC.FIRE_HAT = "Fire Dragon Head Carcass"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "Who has such power to slay a dragon?"
STRINGS.NAMES.FIRE_SPEAR = "Dragon-Fang Sword"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "A sword forged with special metal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "Forged by Hephaestus himself."
STRINGS.NAMES.FIRE_ARMOR = "Dragon-Eye Belt"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "Belt with a dragon gaze"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "Who has such power to slay a dragon?"
STRINGS.NAMES.FIRE_STAFF = "Meteor Staff"
STRINGS.RECIPE_DESC.FIRE_STAFF = "Stronger fire staff"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "The label says: keep out of reach of children."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "Need more fire power."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "I am not blessed by Hephaestus."
STRINGS.NAMES.FIRE_ROCK = "Metal of Hephaestus"
STRINGS.RECIPE_DESC.FIRE_ROCK = "Precious metal for forging powerful weapons."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "It's a rock made of fire."
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "Fire Remnant (3 Embers)"
STRINGS.WILLOW_SPELL_BLINK = "Activate Near Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_TELEPORT = "Activate Far Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_SHIELD = "Flame Guard (2 Embers)"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "Cannot find active remnant"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "Marbled Ham Bat"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "It takes food to make a weapon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "For bashing things."
STRINGS.NAMES.MARBLED_ARMOR = "Cuirass of Ares"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "Extra Weighted Armor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "Heavy lifting.."
STRINGS.NAMES.MARBLED_HAT = "Gladiator Galea"
STRINGS.RECIPE_DESC.MARBLED_HAT = "Helmet for fighting in the arena of blood."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "Fierce looking helmet"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "Shadow Axe"
STRINGS.RECIPE_DESC.SHADOW_AXE = "Chop down your mind"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_PICKAXE = "Shadow Pickaxe"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "Break down your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_HAMMER = "Shadow Hammer"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "Smashes your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = "Why would anyone use this? It's terrifying."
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
STRINGS.NAMES.CHASNI_BASEFAN = "Oscillating Fan"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "Keeps you dry."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "Water you think it's for?"
STRINGS.NAMES.CHASNI_SPRINKLER = "Sprinkler"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "Waters Plants."
STRINGS.NAMES.CHASNI_CITY_LAMP = "Lamp Post"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "I can't believe I can make this."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "Look like plain fire, but actually electric charged."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "Lusterless."
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "Pugalisk hole"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "Loot teleporter"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "Well that looks ominous"
STRINGS.ROPEMAKER = "Rope Maker 3000"
STRINGS.NAMES.ROPEMAKER = "Rope Maker 3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "Rope-Making machine for builders"
STRINGS.BOARDSMAKER = "Board Maker 3000"
STRINGS.NAMES.BOARDSMAKER = "Board Maker 3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "Wood-Making machine for builders"
STRINGS.CUTSTONEMAKER = "Cut Stone Maker 3000"
STRINGS.NAMES.CUTSTONEMAKER = "Cut Stone Maker 3000"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "Stone-Making machine for builders"
STRINGS.GEMMAKER = "Gem Maker 3000"
STRINGS.NAMES.GEMMAKER = "Gem Maker 3000"
STRINGS.RECIPE_DESC.GEMMAKER = "Gem-Making machine for builders"
STRINGS.NAMES.CHASNI_TELEBRELLA = "Telebrella"
STRINGS.NAMES.CHASNI_TELIPAD = "Telipad"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "Works with science."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "Bumber-shoot me away from here!"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "A revolutionary walker"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "A revolutionary platform"
STRINGS.NAMES.CHASNI_THUMPER = "Thumper"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "Does all the hard work for me."
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "A revolutionary harvester"
STRINGS.ACTIONS.CHASNI_SMELT = "Smelt"
STRINGS.NAMES.CHASNI_SMELTER = "Smelter"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "I smelt that!"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "For smelting weapons and armor"
STRINGS.NAMES.PROPELOMATIC = "Salt Scentomatic"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "Smells salty"
STRINGS.RECIPE_DESC.PROPELOMATIC = "Artificial smells that attracts a beast"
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
STRINGS.NAMES.CHASNI_WINONA_BATTERY = "Wireless Battery"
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
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "Magnifying Glass"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "A fine tool for discovery"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "Science Awaits!"
STRINGS.ACTIONS.CHASNI_RESEARCH = "Research"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "I already researched that recently."
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "I cannot research that."
STRINGS.NAMES.WETPAPER = "Wet Paper"
STRINGS.RECIPE_DESC.WETPAPER = "Drenched papyrus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "For wiping an error encountered along our research journey."
STRINGS.ACTIONS.CHASNI_WIPE = "Wipe"
STRINGS.NAMES.CAMPINGBAG = "Rucksack"
STRINGS.RECIPE_DESC.CAMPINGBAG = "A bag for camping."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "You can never have too many pockets!"
STRINGS.NAMES.ADVENTURE_HAT = "Pith Helmet"
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "A proper adventuring hat."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "A proper adventuring hat."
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
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_PILLS = "This tastes bitter."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_LUNAR = "Lunar Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_LUNAR = "Made from enlightened pebbles"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_LUNAR = "Such small pebbles contain huge lunar power."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_SHADOW = "Shadow Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_SHADOW = "Made from benighted pebbles"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_SHADOW = "Such small pebbles contain huge shadow power."
-- WX
STRINGS.NAMES.CHASNI_WX78_SCANNER = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_ITEM = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_SUCCEEDED = "Bio Scanalyzer Pro"
STRINGS.RECIPE_DESC.CHASNI_WX78_SCANNER_ITEM = "J1M1 successor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.GENERIC = "His name is James."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.HUNTING = "Get that data! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.SCANNING = "Seems like it's found something."
STRINGS.NAMES.WX78MODULE_CHASNI_SAVE = "Safe-guard circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SAVE = "A guardian angel for inanimate objects?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SAVE = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_EXP = "Experience circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_EXP = "Enhanced AI for a better experience"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_EXP = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_ACHIEV = "Achievist circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_ACHIEV = "Intended for the high-achieving robots"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_ACHIEV = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SOUL = "Gestalt circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SOUL = "This is said to draw in the souls of the moon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SOUL = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SPEAR = "Lunar Spear circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SPEAR = "The lunar spear comes to attack"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SPEAR = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_MONSTER = "Shadow circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_MONSTER = "Ward away the shadows"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_MONSTER = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_SHIELD = "Dark Shield circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_SHIELD = "The dark shield comes to protect"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_SHIELD = "So much science packed into one tiny gizmo."
-- WARLY
STRINGS.NAMES.CHEFHAT = "Toque Blanche"
STRINGS.RECIPE_DESC.CHEFHAT = "The culinary professional looks."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "Is that Gordon's hat?"
STRINGS.NAMES.CHEFPACKRED = "Red Chef Pouch"
STRINGS.RECIPE_DESC.CHEFPACKRED = "Freshen up your dishes."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "Red bag of chef's tricks!"
STRINGS.NAMES.FRYINGPAN = "Frying Pan"
STRINGS.RECIPE_DESC.FRYINGPAN = "For creating chef delicacies."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "Delicious aromas on each swing."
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
STRINGS.NAMES.SONGFOLDER = "Music Sheet's Binder"
STRINGS.RECIPE_DESC.SONGFOLDER = "Full of melody"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "I can hear the tunes form here"
-- BOOK
STRINGS.NAMES.CHASNI_BOOK_GATHER = "Automation 101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = "Reduce manual labour."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "Work smarter not harder."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "The Vanishing Girl"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "Made of teleportation scrolls tapped together"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "Where will I go?"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "Competitive Programming 3"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "Legend says, this book protects you from monsters."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "I feel safe"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "The Darkhold"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = "Where knowledge meets damnation.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = "A cursed tome, promising power at a perilous price."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "Book of the Vishanti"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "Wisdom and protection intertwined."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "A beacon of light against the darkness"
STRINGS.NAMES.BOOKPACK = "Book-pack"
STRINGS.RECIPE_DESC.BOOKPACK = "Librarian must-have."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK = "Full of knowledge"
-- WATCHES
STRINGS.NAMES.WATCHCASE = "Watch Case"
STRINGS.RECIPE_DESC.WATCHCASE = "Container for your watches"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "Keeps the antique watches safe"
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "Blooming Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "Just like in the spring time."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "Ember Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "Handy during summer time."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "Corrupted Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "Dont mess with the space time continuum."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "Disassembler Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "Unsconstruct stuff."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "Anti-Leak Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "Never good time for drowning."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "It's not the time yet! "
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
STRINGS.NAMES.NATURE_HAT = "Forest Crown"
STRINGS.RECIPE_DESC.NATURE_HAT = "A symbol of steward of the forest."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "I feel more natural"
STRINGS.NAMES.NATURE_STAFF = "Photosynthestaff"
STRINGS.RECIPE_DESC.NATURE_STAFF = "The staff of rejuvenation and growth."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "Used for summoning the whimsical spirits of the woods."
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "I am not blessed by Persephone."
STRINGS.NAMES.WORMWOOD_SALVE = "Wormwood Goop"
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "What body part did it come from?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "Gooeeyy and smelly."
STRINGS.NAMES.BRAMBLETOWER = "Bramble Tower"
STRINGS.RECIPE_DESC.BRAMBLETOWER = "A tree of the treant protector"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "One can never be too certain who, or what, might need protecting."
STRINGS.NAMES.BRAMBLECHEST = "Bramble Chest"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "Chest with built in anti theft system"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "Well protected storage."
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "Helm of The Underworld"
STRINGS.RECIPE_DESC.HELL_HAT = "Headpiece from the hell."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "A powerful helmet of the dead."
STRINGS.NAMES.HELL_ARMOR = "Diabolical Robe"
STRINGS.RECIPE_DESC.HELL_ARMOR = "Forged in the depths of the nether reaches."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "A pristine robe that feeds upon strife to empower its owner."
STRINGS.NAMES.HELL_STAFF = "Scepter of the Eye of Sauron"
STRINGS.RECIPE_DESC.HELL_STAFF = "A symbol of the Dark Lord."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "Do not look into the eye!"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "Need more hell power."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "I am not blessed by Hades."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "I see no worth it enemy."
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "Sea Crown"
STRINGS.RECIPE_DESC.WATER_HAT = "Made of Sea stuff"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "What a dangerous looking hat"
STRINGS.NAMES.WATER_SPEAR = "Neptune Trident"
STRINGS.RECIPE_DESC.WATER_SPEAR = "Splash some ocean water"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "I wonder how old this artifact is?"
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "Merm Warden"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "You better not try anything fishy."
STRINGS.NAMES.CHASNI_FLUFFY = "Fluffy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "The web it weaves is as soft as a cloud!"
STRINGS.NAMES.DEER_ORANGE = "Orange Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "It's being controlled by that beast!"
STRINGS.NAMES.DEER_YELLOW = "Yellow Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "It's being controlled by that beast!"
STRINGS.NAMES.DEER_GREEN = "Green Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "It's being controlled by that beast!"
STRINGS.NAMES.DEER_PURPLE = "Purple Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "It's being controlled by that beast!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "Grinch Loot Stash"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = "What dark treasures lie within?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "Golden Stag Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "What wonders will you reveal?"
STRINGS.NAMES.CHASNI_KLAUS = "Grinch"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "What on earth is that thing!"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "Ancient Ink Blight"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "Metaphisical end-ity."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "Lava Pool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = "A bit hot for my taste."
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

STRINGS.NAMES.CHASNI_WARGFANT = "Wargfant"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "Is that a Varg or a Koalefant?"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "Snap Dragon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "A dragon and plant hybrid"
STRINGS.NAMES.CHASNI_SLIP = "Slip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "Look at that! My sleep paralysis demon."
STRINGS.NAMES.CHASNI_SLIPSTOR = "Slipstor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "A small sleep paralysis demon."
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "Summer Brrrd"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "Warm blooded bird."
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "Winter Brrrd"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "Cold blooded bird."
STRINGS.NAMES.CHASNI_BLACKFLY = "Big Black Fly"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "That's a giant fly!"
STRINGS.NAMES.CHASNI_FROG_POISON = "Venomous Frog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "He's croaked."
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "Venomous Mosquito"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "Disgusting little bloodsucker."
STRINGS.NAMES.CHASNI_SPIDER_POISON = "Venomous Spider"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "I hate spiders."
STRINGS.NAMES.CHASNI_GIANTGRUB = "Giant Grub"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "I'm not going anywhere near that!"
STRINGS.NAMES.CHASNI_WEEVOLE = "Weevole"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "Whee!"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "Spiderilla"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "That thing is rather large!"
STRINGS.NAMES.CHASNI_CROCODOG = "Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "I'd rather stay away from the business end of that jerk."
STRINGS.NAMES.CHASNI_WATERCROCODOG = "Blue Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "Smells like wet dog."
STRINGS.NAMES.CHASNI_POISONCROCODOG = "Yellow Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "What venom flows through thy veins?"
STRINGS.NAMES.CHASNI_PANGOLDEN = "Pangolden"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN = "It likes rich food."
STRINGS.NAMES.CHASNI_ADULTFLYTRAP = "Snaptooth Flytrap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ADULTFLYTRAP = "Science could not have done this."
STRINGS.NAMES.CHASNI_GRABBINGVINE = "Hanging Vine"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRABBINGVINE = "Always hanging around."
STRINGS.NAMES.CHASNI_TREEGUARD = "Palm Treeguard"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TREEGUARD = "Someone give me a hand with this palm!"
STRINGS.NAMES.CHASNI_HIPPOPOTAMOOSE = "Hippopotamoose"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPOPOTAMOOSE = "Large and pointy headed."
STRINGS.NAMES.CHASNI_WATERBISHOP = "Floaty Boaty Bishop"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERBISHOP = "Electricity and water? That's not a good mix!"
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "Elder Mandrake"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "Large and screamy."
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
STRINGS.NAMES.DIRTPILE_BOSS = "Suspicious Boss Pile"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "It's a pile of dirt... or is it?"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "Boss Track"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "Tracks left by food. I mean... animals."
STRINGS.NAMES.JELLYBEAN_YELLOW = "Yellow Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "One part yellow jelly, one part yellow bean."
STRINGS.NAMES.JELLYBEAN_GREEN = "Green Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = "One part green jelly, one part green bean."
STRINGS.NAMES.JELLYBEAN_RED = "Red Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = "One part red jelly, one part red bean."
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "Dungpile"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "That's a load of dung!"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "Oh no! the birdddd just caused poo-lution",
    DESTORY = {
        DONE = "Phew, it seems that was the last one!",
        NOTDONE1 = "One poop gone, ",
        NOTDONE2 = " more to go", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "Poison Gland"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "You can cook it to make the antidote."
STRINGS.NAMES.POISON_ANTIDOTE = "Poison Antidote"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "A magical salve that can quickly cure even the deadliest of poison."
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "Venomous Switcherdoodle"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "Guaranteed to have a killer taste!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "Who wants a cookie?"
STRINGS.NAMES.CHASNI_RO_BIN = "Ro Bin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "Carryin' bird."
STRINGS.NAMES.CHASNI_ROBIN_STONE = "Ro Bin Gizzard Stone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "How does this even happen?"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "Stone Egg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "Perhaps I should incubate this."
STRINGS.NAMES.CHASNI_ICYWEED = "Icy Tumbleweeds"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICYWEED = "A frozen tumbleweed."

-- NEW RoG item
STRINGS.NAMES.CHASNI_COCOONTREE = "Cocoon Tree"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREE = "I prefer fruit producing trees."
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
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MEDICALKIT = "Contains life-saving equipment"
STRINGS.NAMES.CHASNI_REPAIRKIT = "Tool Box"
STRINGS.RECIPE_DESC.CHASNI_REPAIRKIT = "Essential set of tools."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_REPAIRKIT = "This is handy."

STRINGS.NAMES.CHASNI_WARGFANT_FUR = "Wargfant Fur"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_FUR = "It conveys a sense of foreboding."
STRINGS.NAMES.CHASNI_WARGFANT_TOOTH = "Wargfant Tooth"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_TOOTH = "It's Piercing!"
STRINGS.NAMES.UPGRADED_BATBAT = "Cursed Bat Bat"
STRINGS.RECIPE_DESC.UPGRADED_BATBAT = "A mighty bat bat."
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
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_MINERHAT = "A hands free way to brighten your day."

STRINGS.NAMES.CHASNI_EXORT_FEATHER = "Exort Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EXORT_FEATHER = "Exort Tri-Solar!"
STRINGS.NAMES.CHASNI_QUAS_FEATHER = "Quas Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_QUAS_FEATHER = "Quas Frigoris!"
STRINGS.NAMES.UPGRADED_AMULET = "Exort Amulet"
STRINGS.RECIPE_DESC.UPGRADED_AMULET = "Sadron's Protracted Frisson."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_AMULET = "I feel toasty."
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
STRINGS.RECIPE_DESC.ARMORGOLD = "Armor with golden temper"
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
STRINGS.NAMES.DUG_TRAP_FLYTRAP = "Pakkun Trap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUG_TRAP_FLYTRAP = "I should find a place to put it."
STRINGS.NAMES.CHASNI_GAS = "LPG"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GAS = "This looks explosive."

STRINGS.NAMES.CHASNI_PALMTREEGUARD_LOG = "Palm Log"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PALMTREEGUARD_LOG = "A bit more sturdy than the usual log."
STRINGS.NAMES.UPGRADED_BOAT_ITEM = "Reinforced Boat Kit"
STRINGS.RECIPE_DESC.UPGRADED_BOAT_ITEM = "Let the ocean be your domain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT_ITEM = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_BOAT = "Reinforced Boats"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_TREASURECHEST = "Spacious Chest"
STRINGS.RECIPE_DESC.UPGRADED_TREASURECHEST = "A spacious container."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_TREASURECHEST = "It's a bigger trunk for more junk."

STRINGS.NAMES.CHASNI_CROCODOG_SKIN = "Crocodog Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG_SKIN = "This will be good for designer bags."
STRINGS.NAMES.CROCKIT = "Crock Kit"
STRINGS.RECIPE_DESC.CROCKIT = "Durable dock kit"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCKIT = "Now I can build docks anywhere."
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
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DARK_BEEGUARD = "Oh. Creepy buzz"

STRINGS.NAMES.CHASNI_ANCIENT_REMNANT = "Ancient Tatters"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_REMNANT = "A potent fragment of a shadowy figure."
STRINGS.NAMES.CHASNI_SEAL_FUR = "Wex Wool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL_FUR = "Wex magnelectros!"
STRINGS.NAMES.CHASNI_HULK_METALBIT = "Hulk Chunk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_METALBIT = "Futuristic!"

STRINGS.NAMES.CHASNI_WOODENPIGSTATUE = "Wooden Pig Statue"
STRINGS.RECIPE_DESC.CHASNI_WOODENPIGSTATUE = "A perfect gift for the king"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WOODENPIGSTATUE = "His majesty might appreciate it."
STRINGS.NAMES.CHASNI_WINDCONCH = "Wind Conch"
STRINGS.RECIPE_DESC.CHASNI_WINDCONCH = "Whisper a gentle wind into it, and brace for the hurricane!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINDCONCH = "I can hear the wind trapped within."
STRINGS.NAMES.CHASNI_BIRDWHISTLE = "Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLE = "For hunting and whatnot"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLE = "It produces a sound that beckons beasts."
STRINGS.NAMES.CHASNI_BIRDWHISTLECORRUPTED = "Nightmarish Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLECORRUPTED = "For hunting? or being hunted?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLECORRUPTED = "It has a most haunting sound."
STRINGS.NAMES.TRINKET_CHASNI_1 = "Mini Arcade"
STRINGS.RECIPE_DESC.TRINKET_CHASNI_1 = "A portable gaming machine."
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
