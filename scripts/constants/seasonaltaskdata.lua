local function getAchievement(inst, taskID)
	if taskID < 5 then
		inst.components.allachivevent:CheckAchievement(inst, "task"..taskID, true)
	else
		inst.components.allachivevent:CountAchievement(inst, "task"..taskID, true)
	end
end

local function eatfn(inst, data, taskID, foodprefab)
	if data and data.food and data.food.prefab == foodprefab then
		getAchievement(inst, taskID)
	end
end
local function fedfn(inst, data, taskID)
	if data and data.feeder and data.feeder:HasTag("player") then
		getAchievement(inst, taskID)
	end
end
local function killfn(inst, data, taskID, victimprefab)
	if data and data.victim and data.victim.prefab == victimprefab then
		getAchievement(inst, taskID)
	end
end
local function revivefn(inst, data, taskID, reviver)
	if data and data.source and data.source.prefab == reviver then
		getAchievement(inst, taskID)
	end
end
local function killwhilefn(inst, data, taskID, victimprefab, fn, par)
	if data and data.victim and data.victim.prefab == victimprefab then
		fn(inst, data, taskID, par)
	end
end
local function killbossfn(inst, data, taskID, fn, par)
	if data and data.victim and data.victim:HasTag("epic") then
		fn(inst, data, taskID, par)
	end
end
local function builditemfn(inst, data, taskID, itemprefab)
	if data and ((data.recipe and data.recipe.product == itemprefab) or (data.item and data.item.prefab == itemprefab)) then
		getAchievement(inst, taskID)
	end
end
local function buildstructurefn(inst, data, taskID, structureprefab)
	if data and ((data.recipe and data.recipe.product == structureprefab) or (data.item and data.item.prefab == structureprefab)) then
		getAchievement(inst, taskID)
	end
end
local function workingfn(inst, data, taskID, action, prefab) -- for tree, fuck stumpt logic
	if data.target and (prefab == nil or data.target.prefab == prefab) and data.target.components.workable and data.target.components.workable.workleft <= 0 and data.target.components.workable.action == action then getAchievement(inst, taskID) end
end
local function workfn(inst, data, taskID, action, prefab)
	if data and data.action == action and ((prefab and data.target and data.target.prefab == prefab) or not prefab) then
		getAchievement(inst, taskID)
	end
end
local function pickfn(inst, data, taskID, prefab)
	if data and data.object and data.object.prefab == prefab then
		getAchievement(inst, taskID)
	end
end
local function harvestfn(inst, data, taskID, prefab)
	if data and data.object and data.object.prefab == prefab then
		getAchievement(inst, taskID)
	end
end
local function deployfn(inst, data, taskID, prefab)
	if data and data.prefab == prefab then
		getAchievement(inst, taskID)
	end
end
local function brokearmorfn(inst, data, taskID, armorprefab)
	if data and data.armor and data.armor.prefab == armorprefab then
		getAchievement(inst, taskID)
	end
end
local function attackedfn(inst, data, taskID, attackerprefab, minimumdamage)
	if data then
		local attackercheck = attackerprefab and (data.attacker and data.attacker.prefab == attackerprefab) or not attackerprefab
		local damagecheck = minimumdamage and (data.damageresolved and data.damageresolved > minimumdamage) or not minimumdamage
		if attackercheck and damagecheck then
			getAchievement(inst, taskID)
		end
	end
end
local function attackingfn(inst, data, taskID, targetprefab, minimumdamage, weaponprefab)
	if data then
		local targetcheck = targetprefab and (data.target and data.target.prefab == targetprefab) or not targetprefab
		local damagecheck = minimumdamage and (data.damageresolved and data.damageresolved > minimumdamage) or not minimumdamage
		local weaponcheck = weaponprefab and (data.weapon and data.weapon.prefab == weaponprefab) or not weaponprefab
		if targetcheck and damagecheck and weaponcheck then
			getAchievement(inst, taskID)
		end
	end
end
local function sanitychangedfn(inst, data, taskID, mode)
	if data and data.mode == mode then
		getAchievement(inst, taskID)
	end
end
local function healthchangedfn(inst, data, taskID, cause)
	if data and data.cause == cause then
		getAchievement(inst, taskID)
	end
end
local function moisturechangedfn(inst, data, taskID, value)
	if data and data.new == value then
		getAchievement(inst, taskID)
	end
end
local function mountfn(inst, data, taskID, mountprefab)
	if data and data.target and data.target.prefab == mountprefab then
		getAchievement(inst, taskID)
	end
end
local function tradefn(inst, data, taskID, itemprefab)
	if data and data.giver and data.giver:HasTag("player") and data.item and data.item.prefab == itemprefab then
		getAchievement(inst, taskID)
	end
end
local function itemranoutfn(inst, data, taskID, itemprefab)
	if data and data.prefab == itemprefab then
		getAchievement(inst, taskID)
	end
end
local function startfirefn(inst, data, taskID, targetprefab)
	if data and data.target and data.target.prefab == targetprefab then
		getAchievement(inst, taskID)
	end
end
local function monkeycursefn(inst, data, taskID, isuncurse)
	if data and data.uncurse == isuncurse then
		getAchievement(inst, taskID)
	end
end

local function whilewetfn(inst, data, taskID, iswet)
	if inst and inst.components.moisture and ((iswet and inst.components.moisture:GetMoisture() == inst.components.moisture:GetMaxMoisture()) or (not iswet and inst.components.moisture:GetMoisture() == 0)) then
		getAchievement(inst, taskID)
	end
end
local function whiletempfn(inst, data, taskID, ishot)
	if inst and inst.components.temperature and ((ishot and inst.components.temperature.current >= 70) or (not ishot and inst.components.temperature.current <= 0)) then
		getAchievement(inst, taskID)
	end
end
local function whilestarvingfn(inst, data, taskID, isstarving)
	if inst and inst.components.hunger and ((isstarving and inst.components.hunger:GetPercent() == 0) or (not isstarving and inst.components.hunger:GetPercent() == 1)) then
		getAchievement(inst, taskID)
	end
end
local function whilecrazy(inst, data, taskID, islunacy)
	if inst and inst.components.sanity and ((islunacy and inst.components.sanity:IsEnlightened()) or (not islunacy and inst.components.sanity:IsInsane())) then
		getAchievement(inst, taskID)
	end
end
local function whiledyingfn(inst, data, taskID, ishurt)
	if inst and inst.components.health and ((ishurt and inst.components.health:GetPercent() < 0.1) or (not ishurt and inst.components.health:GetPercent() == 1)) then
		getAchievement(inst, taskID)
	end
end

local function checkenabledfn(inst, data, taskID)
	if data and data.enabled then
		getAchievement(inst, taskID)
	end
end
local function nocheckfn(inst, data, taskID)
	getAchievement(inst, taskID)
end
-- ========================================= CSPECIFS =========================================
local function mightychangesfn(inst, data, taskID, state)
	if data and data.state == state then
		getAchievement(inst, taskID)
	end
end
local function liftgymfn(inst, data, taskID, result)
	if data and data.result == result then
		getAchievement(inst, taskID)
	end
end
local function whilemightyfn(inst, data, taskID, mighty)
	if inst and inst.components.mightiness and ((mighty and inst.components.mightiness:IsMighty()) or (not mighty and inst.components.mightiness:IsWimpy())) then
		getAchievement(inst, taskID)
	end
end
local function whilefullinspirationfn(inst, data, taskID)
	if inst and inst.components.singinginspiration and inst.components.singinginspiration:GetPercent() == 1 then
		getAchievement(inst, taskID)
	end
end
local function whilesingingfn(inst, data, taskID, songcount)
	if inst and inst.components.singinginspiration and #inst.components.singinginspiration.active_songs == songcount then
		getAchievement(inst, taskID)
	end
end
local function whilesongactivefn(inst, data, taskID, songname)
	if inst and inst.components.singinginspiration and inst:HasDebuff(songname.."_buff") then
		getAchievement(inst, taskID)
	end
end
local function whileweremodefn(inst, data, taskID, weremode)
	if inst and inst.components.wereness and inst.components.wereness:GetWereMode() == weremode then
		getAchievement(inst, taskID)
	end
end
local function transformwerefn(inst, data, taskID, weremode)
	if data and data.mode == weremode then
		getAchievement(inst, taskID)
	end
end
local function ghostlybondfn(inst, data, taskID)
	if data and data.level and data.level > 1 then
		getAchievement(inst, taskID)
	end
end
local function wxchargefn(inst, data, taskID, isincreasing)
	if data and data.new_level and data.old_level and ((isincreasing and data.new_level > data.old_level) or (not isincreasing and data.new_level < data.old_level)) then
		getAchievement(inst, taskID)
	end
end
local function whilemodulefn(inst, data, taskID, moduletype)
	if inst and inst.components.upgrademoduleowner and inst.components.upgrademoduleowner:GetModuleTypeCount(moduletype) > 0 then
		getAchievement(inst, taskID)
	end
end
local function equipshadowfn(inst, data, taskID, shadowlevel)
	if data and data.item and data.item.components.shadowlevel and data.item.components.shadowlevel:GetCurrentLevel() > shadowlevel then
		getAchievement(inst, taskID)
	end
end
local function readbookfn(inst, data, taskID, success, bookprefab)
	if data and data.success == success and ((bookprefab and data.book and bookprefab == data.book.prefab) or (not bookprefab))then
		getAchievement(inst, taskID)
	end
end
local function whileagefn(inst, data, taskID, agestate)
	if inst and inst.components.oldager and inst.age_state == agestate then
		getAchievement(inst, taskID)
	end
end

local chasni_seasonaltasks_spring = { --70
	-- ONEAT 14
	{
		name  = "Eat a Butter Muffin",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "butterflymuffin") end,
		event = "oneat",
	},
	{
		name  = "Eat a California Roll",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "californiaroll") end,
		event = "oneat",
	},
	{
		name  = "Eat Ceviche",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "ceviche") end,
		event = "oneat",
	},
	{
		name  = "Eat a Figgy Frogwich",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "frognewton") end,
		event = "oneat",
	},
	{
		name  = "Eat Fish Tacos",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "fishtacos") end,
		event = "oneat",
	},
	{
		name  = "Eat Fishsticks",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "fishsticks") end,
		event = "oneat",
	},
	{
		name  = "Eat a Froggle Bunwich",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "frogglebunwich") end,
		event = "oneat",
	},
	{
		name  = "Eat a Fruit Medley",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "fruitmedley") end,
		event = "oneat",
	},
	{
		name  = "Eat a Leafy Meatloaf",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "leafloaf") end,
		event = "oneat",
	},
	{
		name  = "Eat a Seafood Gumbo",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "seafoodgumbo") end,
		event = "oneat",
	},
	{
		name  = "Drink a Soothing Tea",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "sweettea") end,
		event = "oneat",
	},
	{
		name  = "Eat Unagi",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "unagi") end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Fully Wet",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, true) end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Fully Dry",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, false) end,
		event = "oneat",
	},
	{
		name  = "Eat a Mushy Cake",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "shroomcake") end,
		event = "oneat",
	},
	-- KILLED 20
	{
		name  = "Kill a Batilisk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bat") end,
		event = "killed",
	},
	{
		name  = "Kill a Baby Beefalo",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "babybeefalo") end,
		event = "killed",
	},
	{
		name  = "Kill a Bunnyman",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bunnyman") end,
		event = "killed",
	},
	{
		name  = "Kill a Depths Worm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "worm") end,
		event = "killed",
	},
	{
		name  = "Kill a Blue Hound",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "icehound") end,
		event = "killed",
	},
	{
		name  = "Kill a Merm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "merm") end,
		event = "killed",
	},
	{
		name  = "Kill a Lureplant",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "lureplant") end,
		event = "killed",
	},
	{
		name  = "Kill a Rabbit",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "rabbit") end,
		event = "killed",
	},
	{
		name  = "Kill a Terrorbeak",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "terrorbeak") end,
		event = "killed",
	},
	{
		name  = "Kill a Slurtle",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "slurtle") end,
		event = "killed",
	},
	{
		name  = "Kill a Snurtle",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "snurtle") end,
		event = "killed",
	},
	{
		name  = "Kill a Sea Strider",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_water") end,
		event = "killed",
	},
	{
		name  = "Kill a Spider Warrior",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_warrior") end,
		event = "killed",
	},
	{
		name  = "Kill a Dangling Depth Dweller",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_dropper") end,
		event = "killed",
	},
	{
		name  = "Kill a Tentacle",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "tentacle") end,
		event = "killed",
	},
	{
		name  = "Kill a Mosling",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "mossling") end,
		event = "killed",
	},
	{
		name  = "Kill a Volt Goat",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "lightninggoat") end,
		event = "killed",
	},
	{
		name  = "Kill a Grass Gekko",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "grassgekko") end,
		event = "killed",
	},
	{
		name  = "Kill Something While Fully Wet",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, true) end,
		event = "killed",
	},
	{
		name  = "Kill Something While Fully Dry",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, false) end,
		event = "killed",
	},
	-- BUILDITEM 7
	{
		name  = "Craft a Pretty Parasol",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "grass_umbrella") end,
		event = "builditem",
	},
	{
		name  = "Craft an Umbrella",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "umbrella") end,
		event = "builditem",
	},
	{
		name  = "Craft a Rain Coat",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "raincoat") end,
		event = "builditem",
	},
	{
		name  = "Craft an Eyebrella",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "eyebrellahat") end,
		event = "builditem",
	},
	{
		name  = "Craft a Rain Hat",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "rainhat") end,
		event = "builditem",
	},
	{
		name  = "Craft an Item While Fully Wet",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, true) end,
		event = "builditem",
	},
	{
		name  = "Craft an Item While Fully Dry",
		fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, false) end,
		event = "builditem",
	},
	-- WORK 8
	{
		name  = "Catch a Bee",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "bee") end,
		event = "finishedwork",
	},
	{
		name  = "Catch a Killer Bee",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "killerbee") end,
		event = "finishedwork",
	},
	{
		name  = "Dig Up a Berry Bush",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "berrybush") end,
		event = "finishedwork",
	},
	{
		name  = "Dig Up Garden Detritus",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "farm_soil_debris") end,
		event = "finishedwork",
	},
	{
		name  = "Catch a Moon Moth",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "moonbutterfly") end,
		event = "finishedwork",
	},
	{
		name  = "Chop Down a Lune Tree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "moon_tree") end,
		event = "working",
	},
	{
		name  = "Chop Down a Green Mushtree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushtree_small") end,
		event = "working",
	},
	{
		name  = "Catch a Green Mushroom Spore",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "spore_small") end,
		event = "finishedwork",
	},
	{
		name  = "Dig Up a Sapling",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "sapling") end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 5
	{
		name  = "Pick a Composting Bin",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "compostingbin") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Green Mushroom",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "green_mushroom") end,
		event = "picksomething",
	},
	{
		name  = "Pick an Eggplant Stalk",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_eggplant") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Durian Vine",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_durian") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Mysterious Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "wormlight_plant") end,
		event = "picksomething",
	},
	-- HARVESTSOMETHING 1
	{
		name  = "Harvest from a Bee Box",
		fn 	  = function(inst, data, taskID) harvestfn(inst, data, taskID, "beebox") end,
		event = "harvestsomething",
	},
	-- DEPLOYITEM 5
	{
		name  = "Plant a Flower",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "butterfly") end,
		event = "deployitem",
	},
	{
		name  = "Deploy a Garden Digamajig",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "farm_plow_item") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Fleshy Bulb",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "lureplantbulb") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Lune Tree",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "moonbutterfly") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Normal Berry Bush",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_berrybush") end,
		event = "deployitem",
	},
	-- NUTRIENTSVISION 1
	{
		name  = "Check Crops With Gardeneer Hat Vision",
		fn 	  = function(inst, data, taskID) checkenabledfn(inst, data, taskID) end,
		event = "nutrientsvision",
	},
	-- GOINSANE 1
	{
		name  = "Start Going Insane",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "goinsane",
	},
	-- GOENLIGHTENED 1
	{
		name  = "Start Becoming Enlightened",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "goenlightened",
	},
	-- SANITYMODECHANGED 1
	{
		name  = "Enter Lunar Territory",
		fn 	  = function(inst, data, taskID) sanitychangedfn(inst, data, taskID, SANITY_MODE_LUNACY) end,
		event = "sanitymodechanged",
	},
	-- ON_WASHED_ASHORE 1
	{
		name  = "Drown",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "on_washed_ashore",
	},
	-- HEALTHDELTA 2
	{
		name  = "Heal Using a Mosquito Sack",
		fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "mosquitosack") end,
		event = "healthdelta",
	},
	{
		name  = "Heal Using a Spider Gland",
		fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "spidergland") end,
		event = "healthdelta",
	},
	-- LIGHTNINGDAMAGEAVOIDED 1
	{
		name  = "Avoid Lightning Damage Using Insulation",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "lightningdamageavoided",
	},
}
local chasni_seasonaltasks_winter = { --70
	-- ONEAT 13
	{
		name  = "Eat an Asparagus Soup",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "asparagussoup") end,
		event = "oneat",
	},
	{
		name  = "Eat a Creamy Potato Purée",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mashedpotatoes") end,
		event = "oneat",
	},
	{
		name  = "Eat Fancy Spiralled Tubers",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "potatotornado") end,
		event = "oneat",
	},
	{
		name  = "Eat Guacamole",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "guacamole") end,
		event = "oneat",
	},
	{
		name  = "Eat Ratatouille",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "ratatouille") end,
		event = "oneat",
	},
	{
		name  = "Eat Jellybeans",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "jellybean") end,
		event = "oneat",
	},
	{
		name  = "Eat a Monster Lasagna",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "monsterlasagna") end,
		event = "oneat",
	},
	{
		name  = "Eat a Plain Omelette",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "justeggs") end,
		event = "oneat",
	},
	{
		name  = "Eat Pumpkin Cookies",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "pumpkincookie") end,
		event = "oneat",
	},
	{
		name  = "Eat a Stuffed Eggplant",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "stuffedeggplant") end,
		event = "oneat",
	},
	{
		name  = "Eat Spicy Chili",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "hotchili") end,
		event = "oneat",
	},
	{
		name  = "Eat Tall Scotch Eggs",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "talleggs") end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Freezing",
		fn 	  = function(inst, data, taskID) whiletempfn(inst, data, taskID, false) end,
		event = "oneat",
	},
	-- KILLED 14
	{
		name  = "Kill a Batilisk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bat") end,
		event = "killed",
	},
	{
		name  = "Kill a Beefalo",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "beefalo") end,
		event = "killed",
	},
	{
		name  = "Kill a Bunnyman",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bunnyman") end,
		event = "killed",
	},
	{
		name  = "Kill a Depths Worm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "worm") end,
		event = "killed",
	},
	{
		name  = "Kill a Frog",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "frog") end,
		event = "killed",
	},
	{
		name  = "Kill a Blue Hound",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "icehound") end,
		event = "killed",
	},
	{
		name  = "Kill a Winter Koalefant",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "koalefant_winter") end,
		event = "killed",
	},
	{
		name  = "Kill Krampus",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "krampus") end,
		event = "killed",
	},
	{
		name  = "Kill MacTusk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "walrus") end,
		event = "killed",
	},
	{
		name  = "Kill a Wee MacTusk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "little_walrus") end,
		event = "killed",
	},
	{
		name  = "Kill a No-Eyed Deer",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "deer") end,
		event = "killed",
	},
	{
		name  = "Kill a Moon Moth",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "moonbutterfly") end,
		event = "killed",
	},
	{
		name  = "Kill a Naked Mole Bat",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "molebat") end,
		event = "killed",
	},
	{
		name  = "Kill Something While Freezing",
		fn 	  = function(inst, data, taskID) whiletempfn(inst, data, taskID, false) end,
		event = "killed",
	},
	-- BUILDITEM 7
	{
		name  = "Craft a Thermal Stone",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "heatrock") end,
		event = "builditem",
	},
	{
		name  = "Craft a Dapper Vest",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "sweatervest") end,
		event = "builditem",
	},
	{
		name  = "Craft a Puffy Vest",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "trunkvest_winter") end,
		event = "builditem",
	},
	{
		name  = "Craft a Hibearnation Vest",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "beargervest") end,
		event = "builditem",
	},
	{
		name  = "Craft Rabbit Earmuffs",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "earmuffshat") end,
		event = "builditem",
	},
	{
		name  = "Craft a Winter Hat",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "winterhat") end,
		event = "builditem",
	},
	{
		name  = "Craft a Beefalo Hat",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "beefalohat") end,
		event = "builditem",
	},
	-- BUILDSTRUCTURE 2
	{
		name  = "Craft a Campfire",
		fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "campfire") end,
		event = "buildstructure",
	},
	{
		name  = "Craft a Tent",
		fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "tent") end,
		event = "buildstructure",
	},
	-- WORK 7
	{
		name  = "Mine a Tidy Hidey-Hole",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "dustmothden") end,
		event = "finishedwork",
	},
	{
		name  = "Mine a Hot Spring",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "hotspring") end,
		event = "finishedwork",
	},
	{
		name  = "Dig Up a Spiky Bush",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "marsh_bush") end,
		event = "finishedwork",
	},
	{
		name  = "Chop Down a Blue Mushtree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushtree_tall") end,
		event = "working",
	},
	{
		name  = "Catch a Blue Mushroom Spore",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "spore_tall") end,
		event = "finishedwork",
	},
	{
		name  = "Hammer a Pig House",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.HAMMER, "pighouse") end,
		event = "finishedwork",
	},
	{
		name  = "Mine a Meteor Boulder",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "rock_moon") end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 10
	{
		name  = "Pick Bull Kelp",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "bullkelp_plant") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Blue Mushroom",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "blue_mushroom") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Stone Fruit Bush",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "rock_avocado_bush") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Tallbird Nest",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "tallbirdnest") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Tumbleweed",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "tumbleweed") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Potato Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_potato") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Carrot Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_carrot") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Pumpkin Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_pumpkin") end,
		event = "picksomething",
	},
	{
		name  = "Pick an Asparagus Fern",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_asparagus") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Garlic Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_garlic") end,
		event = "picksomething",
	},
	-- CONSUMEHEALTHCOST 1
	{
		name  = "Craft an item that costs health",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "consumehealthcost",
	},
	-- DEPLOYITEM 4
	{
		name  = "Place Down Carpeted Flooring",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "turf_carpetfloor") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Marble Bean",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "marblebean") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Pine Cone",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "pinecone") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Spiky Bush",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_marsh_bush") end,
		event = "deployitem",
	},
	-- FISHCAUGHT 1
	{
		name  = "Catch an Ocean Fish",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "fishcaught",
	},
	-- ATTACKEDBYGRUE 1
	{
		name  = "Attacked By Charlie",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "attackedbygrue",
	},
	-- STOPSTARVING 1
	{
		name  = "Take Damage From Starving",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "stopstarving",
	},
	-- BUCKED 1
	{
		name  = "Bucked by Mount",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "bucked",
	},
	-- REFUSEDMOUNT 1
	{
		name  = "Failed to Mount",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "refusedmount",
	},
	-- MOUNTED 1
	{
		name  = "Ride a Mount",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "mounted",
	},
	-- GOTOSLEEP 1
	{
		name  = "Go To Sleep",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "gotosleep",
	},
	-- FEETSLIPPED 1
	{
		name  = "Slip On Ice",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "feetslipped",
	},
	-- ONIGNITE 1
	{
		name  = "Catch Fire",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "onignite",
	},
	-- FREEZE 1
	{
		name  = "Get Frozen",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "freeze",
	},
}
local chasni_seasonaltasks_summer = { --70
	-- ONEAT 11
	{
		name  = "Eat a Banana Pop",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "bananapop") end,
		event = "oneat",
	},
	{
		name  = "Drink a Banana Shake",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "bananajuice") end,
		event = "oneat",
	},
	{
		name  = "Eat a Dragonpie",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "dragonpie") end,
		event = "oneat",
	},
	{
		name  = "Eat a Jelly Salad",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "leafymeatsouffle") end,
		event = "oneat",
	},
	{
		name  = "Eat Stuffed Pepper Poppers",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "pepperpopper") end,
		event = "oneat",
	},
	{
		name  = "Eat Taffy",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "taffy") end,
		event = "oneat",
	},
	{
		name  = "Eat a Flower Salad",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "flowersalad") end,
		event = "oneat",
	},
	{
		name  = "Eat Ice Cream",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "icecream") end,
		event = "oneat",
	},
	{
		name  = "Eat a Melonsicle",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "watermelonicle") end,
		event = "oneat",
	},
	{
		name  = "Eat a Wobster Bisque",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "lobsterbisque") end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Overheating",
		fn 	  = function(inst, data, taskID) whiletempfn(inst, data, taskID, true) end,
		event = "oneat",
	},
	-- KILLED 15
	{
		name  = "Kill a Batilisk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bat") end,
		event = "killed",
	},
	{
		name  = "Kill a Baby Beefalo",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "babybeefalo") end,
		event = "killed",
	},
	{
		name  = "Kill a Bunnyman",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bunnyman") end,
		event = "killed",
	},
	{
		name  = "Kill a Depths Worm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "worm") end,
		event = "killed",
	},
	{
		name  = "Kill a Frog",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "frog") end,
		event = "killed",
	},
	{
		name  = "Kill a Red Hound",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "firehound") end,
		event = "killed",
	},
	{
		name  = "Kill a Koalefant",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "koalefant_summer") end,
		event = "killed",
	},
	{
		name  = "Kill a Slurper",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "slurper") end,
		event = "killed",
	},
	{
		name  = "Kill a Tallbird",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "tallbird") end,
		event = "killed",
	},
	{
		name  = "Kill a Moleworm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "mole") end,
		event = "killed",
	},
	{
		name  = "Kill a Cookie Cutter",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "cookiecutter") end,
		event = "killed",
	},
	{
		name  = "Kill a Crustashine",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "lightcrab") end,
		event = "killed",
	},
	{
		name  = "Kill a Skittersquid",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "squid") end,
		event = "killed",
	},
	{
		name  = "Kill a Suspicious Peeper",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "eyeofterror_mini") end,
		event = "killed",
	},
	{
		name  = "Kill Something While Overheating",
		fn 	  = function(inst, data, taskID) whiletempfn(inst, data, taskID, true) end,
		event = "killed",
	},
	-- BUILDITEM 9
	{
		name  = "Craft a Thermal Stone",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "heatrock") end,
		event = "builditem",
	},
	{
		name  = "Craft a Chilled Amulet",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "blueamulet") end,
		event = "builditem",
	},
	{
		name  = "Craft a Whirly Fan",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "minifan") end,
		event = "builditem",
	},
	{
		name  = "Craft a Luxury Fan",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "featherfan") end,
		event = "builditem",
	},
	{
		name  = "Craft a Summer Frest",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "reflectivevest") end,
		event = "builditem",
	},
	{
		name  = "Craft a Floral Shirt",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "hawaiianshirt") end,
		event = "builditem",
	},
	{
		name  = "Craft a Fashion Melon",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "watermelonhat") end,
		event = "builditem",
	},
	{
		name  = "Craft Desert Goggles",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "deserthat") end,
		event = "builditem",
	},
	{
		name  = "Craft an Ice Cube",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "icehat") end,
		event = "builditem",
	},
	-- BUILDSTRUCTURE 2
	{
		name  = "Craft an Endothermic Fire",
		fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "coldfire") end,
		event = "buildstructure",
	},
	{
		name  = "Craft a Siesta Lean-to",
		fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "siestahut") end,
		event = "buildstructure",
	},
	-- WORK 5
	{
		name  = "Catch Fireflies",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "fireflies") end,
		event = "finishedwork",
	},
	{
		name  = "Chop Down a Red Mushtree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushtree_medium") end,
		event = "working",
	},
	{
		name  = "Catch a Red Mushroom Spore",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "spore_medium") end,
		event = "finishedwork",
	},
	{
		name  = "Chop Down a Palmcone Tree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "palmconetree") end,
		event = "working",
	},
	{
		name  = "Hammer a Player Skeleton",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.HAMMER, "skeleton_player") end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 11
	{
		name  = "Pick a Cave Banana Tree",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "cave_banana_tree") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Red Mushroom",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "red_mushroom") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Mossy Vine",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "oceanvine") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Succulent",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "succulent_plant") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Toma Root Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_tomato") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Dragon Fruit Vine",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_dragonfruit") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Pepper Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_pepper") end,
		event = "picksomething",
	},
	{
		name  = "Pick an Onion Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_onion") end,
		event = "picksomething",
	},
	{
		name  = "Pick Pomegranate Branch",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_pomegranate") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Corn Stalk",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_corn") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Watermelon Plant",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "farm_plant_watermelon") end,
		event = "picksomething",
	},
	-- HARVESTSOMETHING 1
	{
		name  = "Harvest Sea Weed",
		fn 	  = function(inst, data, taskID) harvestfn(inst, data, taskID, "waterplant") end,
		event = "harvestsomething",
	},
	-- DEPLOYITEM 7
	{
		name  = "Place Down Scaled Flooring",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "turf_dragonfly") end,
		event = "deployitem",
	},
	{
		name  = "Deploy a Dock Kit",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dock_kit") end,
		event = "deployitem",
	},
	{
		name  = "Deploy a Grass Raft Kit",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "boat_grass_item") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Palmcone Sprout",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "palmcone_seed") end,
		event = "deployitem",
	},
	{
		name  = "Plant Monkeytails",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_monkeytail") end,
		event = "deployitem",
	},
	{
		name  = "Deploy an Anenemy Trap",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_trap_starfish") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Bull Kelp Stalk",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "bullkelp_root") end,
		event = "deployitem",
	},
	-- FISHINGCATCH 1
	{
		name  = "Catch a Pond Fish",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "fishingcatch",
	},
	-- STARTFIREDAMAGE 1
	{
		name  = "Take Fire Damage",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "startfiredamage",
	},
	-- DEATH 1
	{
		name  = "Die",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "death",
	},
	-- BURNT 1
	{
		name  = "Burnt From Smolders",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "burnt",
	},
	-- ONIGNITE 1
	{
		name  = "Catch Fire",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "onignite",
	},
	-- FREEZE 1
	{
		name  = "Get Frozen",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "freeze",
	},
	-- ONHOP 1
	{
		name  = "Hopping",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "onhop",
	},
	-- GOGGLEVISION 1
	{
		name  = "Use Goggle",
		fn 	  = function(inst, data, taskID) checkenabledfn(inst, data, taskID) end,
		event = "gogglevision",
	},
	-- ACTING 1
	{
		name  = "Perform On Stage",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "acting",
	},
}
local chasni_seasonaltasks_autumn = { --71
	-- ONEAT 15
	{
		name  = "Eat Bacon and Eggs",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "baconeggs") end,
		event = "oneat",
	},
	{
		name  = "Eat Barnacle Linguine",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "barnaclinguine") end,
		event = "oneat",
	},
	{
		name  = "Eat Barnacle Nigiri",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "barnaclesushi") end,
		event = "oneat",
	},
	{
		name  = "Eat Barnacle Pita",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "barnaclepita") end,
		event = "oneat",
	},
	{
		name  = "Eat a Breakfast Skillet",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "veggieomlet") end,
		event = "oneat",
	},
	{
		name  = "Eat a Bunny Stew",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "bunnystew") end,
		event = "oneat",
	},
	{
		name  = "Eat a Fig-Stuffed Trunk",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "koalefig_trunk") end,
		event = "oneat",
	},
	{
		name  = "Eat a Figatoni",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "figatoni") end,
		event = "oneat",
	},
	{
		name  = "Eat a Figkabab",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "figkabab") end,
		event = "oneat",
	},
	{
		name  = "Eat Stuffed Fish Heads",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "barnaclestuffedfishhead") end,
		event = "oneat",
	},
	{
		name  = "Eat Surf 'n' Turf",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "surfnturf") end,
		event = "oneat",
	},
	{
		name  = "Eat a Turkey Dinner",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "turkeydinner") end,
		event = "oneat",
	},
	{
		name  = "Eat a Veggie Burger",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "leafymeatburger") end,
		event = "oneat",
	},
	{
		name  = "Eat Beefy Greens",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "meatysalad") end,
		event = "oneat",
	},
	{
		name  = "Eat a Salsa Fresca",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "salsa") end,
		event = "oneat",
	},
	{
		name  = "Eat Waffles",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "waffles") end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Enlightened",
		fn 	  = function(inst, data, taskID) whilecrazy(inst, data, taskID, true) end,
		event = "oneat",
	},
	{
		name  = "Eat Something While Insane",
		fn 	  = function(inst, data, taskID) whilecrazy(inst, data, taskID, false) end,
		event = "oneat",
	},
	-- KILLED 17
	{
		name  = "Kill a Batilisk",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bat") end,
		event = "killed",
	},
	{
		name  = "Kill a Beefalo",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "beefalo") end,
		event = "killed",
	},
	{
		name  = "Kill a Bunnyman",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bunnyman") end,
		event = "killed",
	},
	{
		name  = "Kill a Depths Worm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "worm") end,
		event = "killed",
	},
	{
		name  = "Kill a Frog",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "frog") end,
		event = "killed",
	},
	{
		name  = "Kill a Red Hound",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "firehound") end,
		event = "killed",
	},
	{
		name  = "Kill a Merm",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "merm") end,
		event = "killed",
	},
	{
		name  = "Kill a Rock Lobster",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "rocky") end,
		event = "killed",
	},
	{
		name  = "Kill a Splumonkey",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "monkey") end,
		event = "killed",
	},
	{
		name  = "Kill a Spider Warrior",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_warrior") end,
		event = "killed",
	},
	{
		name  = "Kill a Spider Spitter",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_spitter") end,
		event = "killed",
	},
	{
		name  = "Kill a Nurse Spider",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_healer") end,
		event = "killed",
	},
	{
		name  = "Kill a Cave Spider",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_hider") end,
		event = "killed",
	},
	{
		name  = "Kill a Shattered Spider",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider_moon") end,
		event = "killed",
	},
	{
		name  = "Kill a Buzzard",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "buzzard") end,
		event = "killed",
	},
	{
		name  = "Kill a Catcoon",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "catcoon") end,
		event = "killed",
	},
	{
		name  = "Kill a Birchnutter",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "birchnutdrake") end,
		event = "killed",
	},
	-- BUILDITEM 5
	{
		name  = "Craft a Garland",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "flowerhat") end,
		event = "builditem",
	},
	{
		name  = "Craft a Rope",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "rope") end,
		event = "builditem",
	},
	{
		name  = "Craft Boards",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "boards") end,
		event = "builditem",
	},
	{
		name  = "Craft a Cut Stone",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "cutstone") end,
		event = "builditem",
	},
	{
		name  = "Craft a Papyrus",
		fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "papyrus") end,
		event = "builditem",
	},
	-- WORK 10
	{
		name  = "Dig Up a Birchnut Tree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.DIG, "deciduoustree") end,
		event = "working",
	},
	{
		name  = "Chop Down a Twiggy Tree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "twiggytree") end,
		event = "working",
	},
	{
		name  = "Dig Up Grass",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "grass") end,
		event = "finishedwork",
	},
	{
		name  = "Mine a Marble Shrub",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "marbleshrub") end,
		event = "finishedwork",
	},
	{
		name  = "Chop Down a Normal Sporecap",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushroomsprout") end,
		event = "working",
	},
	{
		name  = "Chop Down a Lunar Mushtree",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushtree_moon") end,
		event = "working",
	},
	{
		name  = "Catch a Lunar Spore",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "spore_moon") end,
		event = "finishedwork",
	},
	{
		name  = "Dig Up a Moon Sapling",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "sapling_moon") end,
		event = "finishedwork",
	},
	{
		name  = "Catch a Bulbous Lightbug",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "lightflier") end,
		event = "finishedwork",
	},
	{
		name  = "Catch a Mosquito",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "mosquito") end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 5
	{
		name  = "Pick a Junk Pile",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "junk_pile") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Teetering Junk Pile",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "junk_pile_big") end,
		event = "picksomething",
	},
	{
		name  = "Pick Ocean Debris",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "oceanfishableflotsam") end,
		event = "picksomething",
	},
	{
		name  = "Pick a Moon Sapling",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "sapling_moon") end,
		event = "picksomething",
	},
	{
		name  = "Pick Forget-Me-Lots",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "weed_forgetmelots") end,
		event = "picksomething",
	},
	-- HARVESTSOMETHING 1
	{
		name  = "Harvest a Mushroom Planter",
		fn 	  = function(inst, data, taskID) harvestfn(inst, data, taskID, "mushroom_farm") end,
		event = "harvestsomething",
	},
	-- ARMORBROKE 1
	{
		name  = "Broke Your Armor",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "armorbroke",
	},
	-- DEPLOYITEM 8
	{
		name  = "Place down Cobblestones",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "turf_road") end,
		event = "deployitem",
	},
	{
		name  = "Deploy a Fossil Fragment",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "fossil_piece") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Twiggy Tree Cone",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "twiggy_nut") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Sapling",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_sapling") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Moon Sapling",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_sapling_moon") end,
		event = "deployitem",
	},
	{
		name  = "Plant Grass",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_grass") end,
		event = "deployitem",
	},
	{
		name  = "Deploy a Tooth Trap",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "trap_teeth") end,
		event = "deployitem",
	},
	{
		name  = "Plant a Banana Bush",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_bananabush") end,
		event = "deployitem",
	},
	-- SANITYMODECHANGED 1
	{
		name  = "Exit Lunar Territory",
		fn 	  = function(inst, data, taskID) sanitychangedfn(inst, data, taskID, SANITY_MODE_INSANITY) end,
		event = "sanitymodechanged",
	},
	-- HEALTHDELTA 3
	{
		name  = "Heal Using a Honey Poultice",
		fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "bandage") end,
		event = "healthdelta",
	},
	{
		name  = "Heal Using a Healing Salve",
		fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "healingsalve") end,
		event = "healthdelta",
	},
	{
		name  = "Get Hit by a Spider",
		fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "spider") end,
		event = "healthdelta",
	},
	-- MONKEYCURSEHIT 2
	{
		name  = "Get A Monkey Trinket",
		fn 	  = function(inst, data, taskID) monkeycursefn(inst, data, taskID, false) end,
		event = "monkeycursehit",
	},
	{
		name  = "Lose A Monkey Trinket",
		fn 	  = function(inst, data, taskID) monkeycursefn(inst, data, taskID, true) end,
		event = "monkeycursehit",
	},
}
-- =========================================  COUNTS  =========================================
local chasni_seasonaltaskcounts_spring = { --17
	-- ONEAT 2
	{
		name  = "Eat 10 Wet Goops",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "wetgoop") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Foods While Starving",
		fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, true) end,
		event = "oneat",
	},
	-- KILLED 7
	{
		name  = "Kill 10 Bees",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bee") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Killer Bees",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "killerbee") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Butterflies",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "butterfly") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Frogs",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "frog") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Hounds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "hound") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Crawling Horrors",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "crawlinghorror") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Canaries",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "canary") end,
		event = "killed",
	},
	-- WORK 3
	{
		name  = "Catch 10 Butterflies",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "butterfly") end,
		event = "finishedwork",
	},
	{
		name  = "Catch 10 Things Using a Net",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET) end,
		event = "finishedwork",
	},
	{
		name  = "Shovel 10 Things",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.DIG) end,
		event = "working",
	},
	-- PICKSOMETHING 3
	{
		name  = "Pick 10 Normal Berry Bushes",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "berrybush") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Flowers",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "flower") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Light Flowers",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "flower_cave") end,
		event = "picksomething",
	},
	-- TILLING 1
	{
		name  = "Till Soil 10 Times Using a Hoe",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "tilling",
	},
	-- BUILDITEM 1
	{
		name  = "Craft 10 Items",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "builditem",
	},
}
local chasni_seasonaltaskcounts_winter = { --18
	-- ONEAT 3
	{
		name  = "Eat 10 Kabobs",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "kabobs") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Meatballs",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "meatballs") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Meaty Stews",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "bonestew") end,
		event = "oneat",
	},
	-- KILLED 6
	{
		name  = "Kill 10 Snowbirds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "robin_winter") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Puffins",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "puffin") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Hounds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "hound") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Pengulls",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "penguin") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Pigs",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "pigman") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Spiders",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider") end,
		event = "killed",
	},
	-- WORK 4
	{
		name  = "Chop Down 10 Evergreens",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "evergreen") end,
		event = "working",
	},
	{
		name  = "Chop Down 10 Lumpy Evergreens",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "evergreen_sparse") end,
		event = "working",
	},
	{
		name  = "Mine 10 Mini Glaciers",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "rock_ice") end,
		event = "finishedwork",
	},
	{
		name  = "Mine Things 10 Times",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE) end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 3
	{
		name  = "Pick 10 Ferns",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "cave_fern") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Lichens",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "lichen") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Spiky Bushes",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "marsh_bush") end,
		event = "picksomething",
	},
	-- ONEAT 1
	{
		name  = "Eat Things 10 Times",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "oneat",
	},
	{
		name  = "Get Fed By Another Player 10 Times",
		fn 	  = function(inst, data, taskID) fedfn(inst, data, taskID) end,
		event = "oneat",
	},
}
local chasni_seasonaltaskcounts_summer = { --18
	-- ONEAT 2
	{
		name  = "Eat 10 Fists Full of Jam",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "jammypreserves") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Pierogies",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "perogies") end,
		event = "oneat",
	},
	-- KILLED 5
	{
		name  = "Kill 10 Butterflies",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "butterfly") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Canaries",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "canary") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Hounds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "hound") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Mosquitos",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "mosquito") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Spiders",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider") end,
		event = "killed",
	},
	-- WORK 2
	{
		name  = "Mine 10 Stone Fruits",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.MINE, "rock_avocado_fruit") end,
		event = "finishedwork",
	},
	{
		name  = "Hammer Things 10 Times",
		fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.HAMMER) end,
		event = "finishedwork",
	},
	-- PICKSOMETHING 4
	{
		name  = "Pick 10 Banana Bushes",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "bananabush") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Monkeytails",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "monkeytail") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Cacti",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "cactus") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Oasis Cacti",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "oasis_cactus") end,
		event = "picksomething",
	},
	-- ROWING 1
	{
		name  = "Row 10 Times",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "rowing",
	},
	-- ONTERRAFORM 1
	{
		name  = "Terraform 10 Times Using a Pitchfork",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "onterraform",
	},
	-- ONEAT 2
	{
		name  = "Eat Something 10 Times",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "oneat",
	},
	{
		name  = "Get Fed By Another Player 10 Times",
		fn 	  = function(inst, data, taskID) fedfn(inst, data, taskID) end,
		event = "oneat",
	},
	-- EMOTE 1
	{
		name  = "Do an Emote 10 Times",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "emote",
	},
}
local chasni_seasonaltaskcounts_autumn = { --17
	-- ONEAT 3
	{
		name  = "Eat 10 Honey Hams",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "honeyham") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Honey Nuggets",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "honeynuggets") end,
		event = "oneat",
	},
	{
		name  = "Eat 10 Trail Mixes",
		fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "trailmix") end,
		event = "oneat",
	},
	-- KILLED 7
	{
		name  = "Kill 10 Crows",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "crow") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Red Birds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "robin") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Canaries",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "canary") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Puffins",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "puffin") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Hounds",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "hound") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Pigs",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "pigman") end,
		event = "killed",
	},
	{
		name  = "Kill 10 Spiders",
		fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "spider") end,
		event = "killed",
	},
	-- WORK 2
	{
		name  = "Chop Down 10 Birchnut Trees",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "deciduoustree") end,
		event = "working",
	},
	{
		name  = "Chop Down Something 10 Times",
		fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP) end,
		event = "working",
	},
	-- PICKSOMETHING 3
	{
		name  = "Pick 10 Grass",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "grass") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Saplings",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "sapling") end,
		event = "picksomething",
	},
	{
		name  = "Pick 10 Reeds",
		fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "reeds") end,
		event = "picksomething",
	},
	-- DEPLOYITEM 1
	{
		name  = "Plant 10 Birchnuts",
		fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "acorn") end,
		event = "deployitem",
	},
	-- BUILDITEM 1
	{
		name  = "Craft Item",
		fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
		event = "builditem",
	},
}
-- ========================================= CSPECIFS =========================================
local chasni_seasonaltaskchar = {
	wilson = { --18
		{
			name  = "Eat Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "oneat",
		},
		{
			name  = "Craft an Item",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "builditem",
		},
		{
			name  = "Shave Beard",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "shaved",
		},
		{
			name  = "Shave Beard",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "shaved",
		},
		{
			name  = "Shave Beard",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "shaved",
		},
		{
			name  = "Craft a Torch",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "torch") end,
			event = "builditem",
		},
		{
			name  = "Craft a Log",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "log") end,
			event = "builditem",
		},
		{
			name  = "Craft a Twig",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "twigs") end,
			event = "builditem",
		},
		{
			name  = "Craft a Flint",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "flint") end,
			event = "builditem",
		},
		{
			name  = "Craft a Rock",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "rocks") end,
			event = "builditem",
		},
		{
			name  = "Craft a Blue Gem",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "bluegem") end,
			event = "builditem",
		},
		{
			name  = "Craft a Red Gem",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "redgem") end,
			event = "builditem",
		},
		{
			name  = "Craft a Meat",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "meat") end,
			event = "builditem",
		},
		{
			name  = "Craft a Morsel",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "smallmeat") end,
			event = "builditem",
		},
		{
			name  = "Craft a Campfire",
			fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "campfire") end,
			event = "buildstructure",
		},
		{
			name  = "Craft a Science Machine",
			fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "researchlab") end,
			event = "buildstructure",
		},
		{
			name  = "Craft a Meat Effigy",
			fn 	  = function(inst, data, taskID) buildstructurefn(inst, data, taskID, "resurrectionstatue") end,
			event = "buildstructure",
		},
		{
			name  = "Place down a Beard Hair Rug",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "turf_beard_hair") end,
			event = "deployitem",
		},
	},
	willow = { --13
		{
			name  = "Run Out Of Willow's Lighter Fuel",
			fn 	  = function(inst, data, taskID) itemranoutfn(inst, data, taskID, "lighter") end,
			event = "itemranout",
		},
		{
			name  = "Get Frozen",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "freeze",
		},
		{
			name  = "Attack Using Willow's Lighter",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0, "lighter") end,
			event = "onhitother",
		},
		{
			name  = "Attack Using Willow's Lighter",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0, "lighter") end,
			event = "onhitother",
		},
		{
			name  = "Burn Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onstartedfire",
		},
		{
			name  = "Burn Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onstartedfire",
		},
		{
			name  = "Burn Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onstartedfire",
		},
		{
			name  = "Burn Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onstartedfire",
		},
		{
			name  = "Burn a Cut Grass",
			fn 	  = function(inst, data, taskID) startfirefn(inst, data, taskID, "cutgrass") end,
			event = "onstartedfire",
		},
		{
			name  = "Burn a Twig",
			fn 	  = function(inst, data, taskID) startfirefn(inst, data, taskID, "twigs") end,
			event = "onstartedfire",
		},
		{
			name  = "Burn an Evergreen",
			fn 	  = function(inst, data, taskID) startfirefn(inst, data, taskID, "evergreen") end,
			event = "onstartedfire",
		},
		{
			name  = "Burn a Lumpy Evergreen",
			fn 	  = function(inst, data, taskID) startfirefn(inst, data, taskID, "evergreen_sparse") end,
			event = "onstartedfire",
		},
		{
			name  = "Burn a Birchnut Tree",
			fn 	  = function(inst, data, taskID) startfirefn(inst, data, taskID, "deciduoustree") end,
			event = "onstartedfire",
		},
	},
	wendy = { --13
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
        {
            name  = "Level Up Abigail",
            fn 	  = function(inst, data, taskID) ghostlybondfn(inst, data, taskID) end,
            event = "ghostlybond_level_change",
        },
		{
			name  = "Level Up Abigail",
			fn 	  = function(inst, data, taskID) ghostlybondfn(inst, data, taskID) end,
			event = "ghostlybond_level_change",
		},
		{
			name  = "Craft Revenant Restorative",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_slowregen") end,
			event = "builditem",
		},
		{
			name  = "Craft Spectral Cure-All",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_fastregen") end,
			event = "builditem",
		},
		{
			name  = "Craft Unyielding Draught",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_shield") end,
			event = "builditem",
		},
		{
			name  = "Craft Distilled Vengeance",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_retaliation") end,
			event = "builditem",
		},
		{
			name  = "Craft Nightshade Nostrum",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_attack") end,
			event = "builditem",
		},
		{
			name  = "Craft Vigor Mortis",
			fn 	  = function(inst, data, taskID) builditemfn(inst, data, taskID, "ghostlyelixir_speed") end,
			event = "builditem",
		},
	},
	wolfgang = { --18
		{
			name  = "Coaching",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "coach",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Attack a Level 3 Spider Den",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, "spiderden_3", 0) end,
			event = "onhitother",
		},
		{
			name  = "Become Mighty",
			fn 	  = function(inst, data, taskID) mightychangesfn(inst, data, taskID, "mighty") end,
			event = "mightiness_statechange",
		},
		{
			name  = "Become Wimpy",
			fn 	  = function(inst, data, taskID) mightychangesfn(inst, data, taskID, "wimpy") end,
			event = "mightiness_statechange",
		},
		{
			name  = "Use a Dumbbell",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "stopliftingdumbbell",
		},
		{
			name  = "Fail To Lift at The Gym",
			fn 	  = function(inst, data, taskID) liftgymfn(inst, data, taskID, "fail") end,
			event = "lift_gym",
		},
		{
			name  = "Work While Mighty",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, true) end,
			event = "working",
		},
		{
			name  = "Till Soil Using a Hoe While Mighty",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, true) end,
			event = "tilling",
		},
		{
			name  = "Row While Mighty",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, true) end,
			event = "rowing",
		},
		{
			name  = "Lower a Sail While Mighty",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, true) end,
			event = "on_lower_sail_boost",
		},
		{
			name  = "Terraform Using a Pitchfork While Mighty",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, true) end,
			event = "onterraform",
		},
		{
			name  = "Work While Wimpy",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, false) end,
			event = "working",
		},
		{
			name  = "Till Soil Using a Hoe While Wimpy",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, false) end,
			event = "tilling",
		},
		{
			name  = "Row While Wimpy",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, false) end,
			event = "rowing",
		},
		{
			name  = "Lower a Sail While Wimpy",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, false) end,
			event = "on_lower_sail_boost",
		},
		{
			name  = "Terraform Using a Pitchfork While Wimpy",
			fn 	  = function(inst, data, taskID) whilemightyfn(inst, data, taskID, false) end,
			event = "onterraform",
		},
		{
			name  = "Eat a Roasted Potato",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "potato_cooked") end,
			event = "oneat",
		},
	},
	wx78 = { --21
		{
			name  = "Struck By Lightning",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "lightning") end,
			event = "healthdelta",
		},
		{
			name  = "Short Circuited By Moisture",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "do_robot_spark",
		},
		{
			name  = "Increase Charges",
			fn 	  = function(inst, data, taskID) wxchargefn(inst, data, taskID, true) end,
			event = "energylevelupdate",
		},
		{
			name  = "Decrease Charges",
			fn 	  = function(inst, data, taskID) wxchargefn(inst, data, taskID, false) end,
			event = "energylevelupdate",
		},
		{
			name  = "Harvest The Bio Scanalyzer",
			fn 	  = function(inst, data, taskID) harvestfn(inst, data, taskID, "wx78_scanner_succeeded") end,
			event = "harvestsomething",
		},
		{
			name  = "Eat Gears",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "gears") end,
			event = "oneat",
		},
		{
			name  = "Take Damage or Heal While a Hardy Circuit Is Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxhealth") end,
			event = "healthdelta",
		},
		{
			name  = "Take Damage or Heal While a Super-Hardy Circuit Is Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxhealth2") end,
			event = "healthdelta",
		},
		{
			name  = "Have a Processing Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxsanity1") end,
			event = "newstate",
		},
		{
			name  = "Have a Super-Processing Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxsanity") end,
			event = "newstate",
		},
		{
			name  = "Have a Beanbooster Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "bee") end,
			event = "newstate",
		},
		{
			name  = "Have a Chorusbox Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "music") end,
			event = "newstate",
		},
		{
			name  = "Eat While a Gastrogain Circuit Is Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxhunger1") end,
			event = "oneat",
		},
		{
			name  = "Eat While a Super-Gastrogain Circuit Is Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "maxhunger1") end,
			event = "oneat",
		},
		{
			name  = "Have an Acceleration Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "movespeed") end,
			event = "newstate",
		},
		{
			name  = "Have a Super-Acceleration Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "movespeed2") end,
			event = "newstate",
		},
		{
			name  = "Have a Thermal Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "heat") end,
			event = "newstate",
		},
		{
			name  = "Have a Refrigerant Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "cold") end,
			event = "newstate",
		},
		{
			name  = "Attacked While an Electrification Circuit is Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "taser") end,
			event = "attacked",
		},
		{
			name  = "Have an Optoelectronic Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "nightvision") end,
			event = "newstate",
		},
		{
			name  = "Have an Illumination Circuit Active",
			fn 	  = function(inst, data, taskID) whilemodulefn(inst, data, taskID, "light") end,
			event = "newstate",
		},
	},
	wes = { --18
		{
			name  = "Eat Fresh Fruit Crepes",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "freshfruitcrepes") end,
			event = "oneat",
		},
		{
			name  = "Do Mime (Tryng to talk)",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "ontalk",
		},
		{
			name  = "Do Mime (Tryng to talk)",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "ontalk",
		},
		{
			name  = "Do Mime (Tryng to talk)",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "ontalk",
		},
		{
			name  = "Struck By Lightning",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "lightning") end,
			event = "healthdelta",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Frog",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "frog", 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Mosquito",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "mosquito", 0) end,
			event = "attacked",
		},
		{
			name  = "Kill a Boss/Mini Boss",
			fn 	  = function(inst, data, taskID) killbossfn(inst, data, taskID, nocheckfn) end,
			event = "killed",
		},
		{
			name  = "Kill a Boss/Mini Boss While Having Full Health",
			fn 	  = function(inst, data, taskID) killbossfn(inst, data, taskID, whiledyingfn, false) end,
			event = "killed",
		},
		{
			name  = "Perform Mime On Stage",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "acting",
		},
		{
			name  = "Free Task For Wes",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "newstate",
		},
		{
			name  = "Free Task For Wes",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "newstate",
		},
		{
			name  = "Free Task For Wes",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "newstate",
		},
		{
			name  = "Free Task For Wes",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "newstate",
		},
		{
			name  = "Free Task For Wes",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "newstate",
		},
	},
	warly = { --18
		{
			name  = "Deploy a Portable Crock Pot",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "portablecookpot_item") end,
			event = "deployitem",
		},
		{
			name  = "Deploy a Portable Seasoning Station",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "portablespicer_item") end,
			event = "deployitem",
		},
		{
			name  = "Deploy a Portable Grinding Mill",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "portableblender_item") end,
			event = "deployitem",
		},
		{
			name  = "Eat a Grim Galette",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "nightmarepie") end,
			event = "oneat",
		},
		{
			name  = "Eat a Volt Goat Chaud-Froid",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "voltgoatjelly") end,
			event = "oneat",
		},
		{
			name  = "Eat a Glow Berry Mousse",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "glowberrymousse") end,
			event = "oneat",
		},
		{
			name  = "Eat a Fish Cordon Bleu",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "frogfishbowl") end,
			event = "oneat",
		},
		{
			name  = "Eat a Hot Dragon Chili Salad",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "dragonchilisalad") end,
			event = "oneat",
		},
		{
			name  = "Eat an Asparagazpacho",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "gazpacho") end,
			event = "oneat",
		},
		{
			name  = "Eat a Puffed Potato Soufflé",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "potatosouffle") end,
			event = "oneat",
		},
		{
			name  = "Eat a Monster Tartare",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "monstertartare") end,
			event = "oneat",
		},
		{
			name  = "Eat Fresh Fruit Crepes",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "freshfruitcrepes") end,
			event = "oneat",
		},
		{
			name  = "Eat a Bone Bouillon",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "bonesoup") end,
			event = "oneat",
		},
		{
			name  = "Eat a Moqueca",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "moqueca") end,
			event = "oneat",
		},
		{
			name  = "Refuse To Eat Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "wonteatfood",
		},
		{
			name  = "Eat Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "oneat",
		},
		{
			name  = "Eat Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "oneat",
		},
		{
			name  = "Eat Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "oneat",
		},
	},
	walter = { --18
		{
			name  = "Deploy a Tent Roll",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "portabletent_item") end,
			event = "deployitem",
		},
		{
			name  = "Ride a Mount",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "mounted",
		},
		{
			name  = "Ride Woby",
			fn 	  = function(inst, data, taskID) mountfn(inst, data, taskID) end,
			event = "mounted",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Bee",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "bee", 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Killer Bee",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "killerbee", 0) end,
			event = "attacked",
		},
		{
			name  = "Kill a Bee",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "bee") end,
			event = "killed",
		},
		{
			name  = "Kill a Killer Bee",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "killerbee") end,
			event = "killed",
		},
		{
			name  = "Catch a Bee",
			fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "bee") end,
			event = "finishedwork",
		},
		{
			name  = "Catch a Killer Bee",
			fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.NET, "killerbee") end,
			event = "finishedwork",
		},
		{
			name  = "Harvest a Bee Box",
			fn 	  = function(inst, data, taskID) harvestfn(inst, data, taskID, "beebox") end,
			event = "harvestsomething",
		},
		{
			name  = "Heal Using a Mosquito Sack",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "mosquitosack") end,
			event = "healthdelta",
		},
		{
			name  = "Eat Trail Mix",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "trailmix") end,
			event = "oneat",
		},
		{
			name  = "Tell a Campfire Story",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "singsong",
		},
		{
			name  = "Tell a Campfire Story While Insane",
			fn    = function(inst, data, taskID)
				whilecrazy(inst, data, taskID, false)
			end,
			event = "singsong",
		},
		{
			name  = "Tell a Campfire Story While Almost Dead",
			fn    = function(inst, data, taskID)
				whiledyingfn(inst, data, taskID, true)
			end,
			event = "singsong",
		},
		{
			name  = "Put Ammo Into a Slingshot",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "ammoloaded",
		},
		{
			name  = "Remove Ammo From a Slingshot",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "ammounloaded",
		},
	},
	webber = { --18
		{
			name  = "Deploy Spider Eggs",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "spidereggsack") end,
			event = "deployitem",
		},
		{
			name  = "Walk On Sticky Webbing",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "walkoncreep",
		},
		{
			name  = "Heal Using Healing Glop",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "spider_healer_item") end,
			event = "healthdelta",
		},
		{
			name  = "Shave Beard",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "shaved",
		},
		{
			name  = "Eat a Warrior Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_warrior") end,
			event = "oneat",
		},
		{
			name  = "Eat a Dangler Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_dropper") end,
			event = "oneat",
		},
		{
			name  = "Eat a Cave Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_hider") end,
			event = "oneat",
		},
		{
			name  = "Eat a Spitter Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_spitter") end,
			event = "oneat",
		},
		{
			name  = "Eat a Shatter Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_moon") end,
			event = "oneat",
		},
		{
			name  = "Eat a Nurse Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_healer") end,
			event = "oneat",
		},
		{
			name  = "Eat a Strider Switcherdoodle",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "mutator_water") end,
			event = "oneat",
		},
		{
			name  = "Eat a Monster Lasagna",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "monsterlasagna") end,
			event = "oneat",
		},
		{
			name  = "Eat a Monster Jerky",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "monstermeat_dried") end,
			event = "oneat",
		},
		{
			name  = "Eat a Cooked Monster Meat",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "cookedmonstermeat") end,
			event = "oneat",
		},
		{
			name  = "Eat a Monster Meat",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "monstermeat") end,
			event = "oneat",
		},
		{
			name  = "Attack a Level 3 Spider Den",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, "spiderden_3", 0) end,
			event = "onhitother",
		},
		{
			name  = "Kill a Pig",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "pigman") end,
			event = "killed",
		},
		{
			name  = "Kill a Catcoon",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "catcoon") end,
			event = "killed",
		},
	},
	wormwood = { --25
		{
			name  = "Deploy a Bramble Trap",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "trap_bramble") end,
			event = "deployitem",
		},
		{
			name  = "Heal Using a Manure",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "poop") end,
			event = "healthdelta",
		},
		{
			name  = "Heal Using a Bucket-o-poop",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "fertilizer") end,
			event = "healthdelta",
		},
		{
			name  = "Heal Using a Guano",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "guano") end,
			event = "healthdelta",
		},
		{
			name  = "Enter Lunar Territory",
			fn 	  = function(inst, data, taskID) sanitychangedfn(inst, data, taskID, SANITY_MODE_LUNACY) end,
			event = "sanitymodechanged",
		},
		{
			name  = "Plant a Flower",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "butterfly") end,
			event = "deployitem",
		},
		{
			name  = "Plant a Pine Cone",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "pinecone") end,
			event = "deployitem",
		},
		{
			name  = "Plant a Moon Sapling",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_sapling_moon") end,
			event = "deployitem",
		},
		{
			name  = "Plant a Stone Fruit Bush",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_rock_avocado_bush") end,
			event = "deployitem",
		},
		{
			name  = "Plant a Sprouting Stone Fruit",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "rock_avocado_fruit_sprout") end,
			event = "deployitem",
		},
		{
			name  = "Plant Normal Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Eggplant Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "eggplant_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Durian Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "durian_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Potato Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "potato_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Carrot Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "carrot_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Pumpkin Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "pumpkin_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Asparagus Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "asparagus_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Garlic Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "garlic_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Toma Root Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "tomato_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Dragon Fruit Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dragonfruit_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Pepper Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "pepper_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Onion Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "onion_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Pomegranate Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "pomegranate_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Corn Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "corn_seeds") end,
			event = "deployitem",
		},
		{
			name  = "Plant Watermelon Seeds",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "watermelon_seeds") end,
			event = "deployitem",
		},
	},
	winona = { --13
		{
			name  = "Dodge Charlie's Attack",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "resistedgrue",
		},
		{
			name  = "Dodge Charlie's Attack",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "resistedgrue",
		},
		{
			name  = "Attacked By Charlie",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "attackedbygrue",
		},
		{
			name  = "Craft an Item",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "builditem",
		},
		{
			name  = "Craft an Item",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "builditem",
		},
		{
			name  = "Craft an Item While Starving",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, true) end,
			event = "builditem",
		},
		{
			name  = "Craft an Item While Starving",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, true) end,
			event = "builditem",
		},
		{
			name  = "Craft an Item While Having Full Hunger",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, false) end,
			event = "builditem",
		},
		{
			name  = "Craft an Item While Having Full Hunger",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, false) end,
			event = "builditem",
		},
		{
			name  = "Build an Item",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID, "coldfire") end,
			event = "buildstructure",
		},
		{
			name  = "Build a Structure",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID, "coldfire") end,
			event = "buildstructure",
		},
		{
			name  = "Build a Structure While Starving",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, true) end,
			event = "buildstructure",
		},
		{
			name  = "Build a Structure While Having Full Hunger",
			fn 	  = function(inst, data, taskID) whilestarvingfn(inst, data, taskID, false) end,
			event = "buildstructure",
		},
	},
	wathgrithr = { --23
		{
			name  = "Attempt to Parry an Attack",
			fn    = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "combat_parry",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Attack Something",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0) end,
			event = "onhitother",
		},
		{
			name  = "Attack Something",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0) end,
			event = "onhitother",
		},
		{
			name  = "Attack Something",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0) end,
			event = "onhitother",
		},
		{
			name  = "Broke Your Armor",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "armorbroke",
		},
		{
			name  = "Broke Your Battle Helm",
			fn 	  = function(inst, data, taskID) brokearmorfn(inst, data, taskID, "wathgrithrhat") end,
			event = "armorbroke",
		},
		{
			name  = "Kill Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "killed",
		},
		{
			name  = "Kill Something",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Almost Dead",
			fn 	  = function(inst, data, taskID) whiledyingfn(inst, data, taskID, true) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having Full Health",
			fn 	  = function(inst, data, taskID) whiledyingfn(inst, data, taskID, false) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having Full Inspiration",
			fn 	  = function(inst, data, taskID) whilefullinspirationfn(inst, data, taskID) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having 0 Song Active",
			fn 	  = function(inst, data, taskID) whilesingingfn(inst, data, taskID, 0) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having 1 Song Active",
			fn 	  = function(inst, data, taskID) whilesingingfn(inst, data, taskID, 1) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having 2 Song Active",
			fn 	  = function(inst, data, taskID) whilesingingfn(inst, data, taskID, 2) end,
			event = "killed",
		},
		{
			name  = "Kill Something While Having 3 Song Active",
			fn 	  = function(inst, data, taskID) whilesingingfn(inst, data, taskID, 3) end,
			event = "killed",
		},
		{
			name  = "Kill a Boss/Mini Boss",
			fn 	  = function(inst, data, taskID) killbossfn(inst, data, taskID, nocheckfn) end,
			event = "killed",
		},
		{
			name  = "Have a Weaponized Warble Active",
			fn 	  = function(inst, data, taskID) whilesongactivefn(inst, data, taskID, "battlesong_durability") end,
			event = "newstate",
		},
		{
			name  = "Have a Heartrending Ballad Active",
			fn 	  = function(inst, data, taskID) whilesongactivefn(inst, data, taskID, "battlesong_healthgain") end,
			event = "newstate",
		},
		{
			name  = "Have a Clear Minded Cadenza Active",
			fn 	  = function(inst, data, taskID) whilesongactivefn(inst, data, taskID, "battlesong_sanitygain") end,
			event = "newstate",
		},
		{
			name  = "Have a Bel Canto of Courage Active",
			fn 	  = function(inst, data, taskID) whilesongactivefn(inst, data, taskID, "battlesong_sanityaura") end,
			event = "newstate",
		},
		{
			name  = "Have a Fireproof Falsetto Active",
			fn 	  = function(inst, data, taskID) whilesongactivefn(inst, data, taskID, "battlesong_fireresistance") end,
			event = "newstate",
		},
	},
	woodie = { --18
		{
			name  = "Attemp To Betray Lucy",
			fn    = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "possessedaxe",
		},
		{
			name  = "Chop Down a Palmcone Tree",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "palmconetree") end,
			event = "working",
		},
		{
			name  = "Chop Down a Twiggy Tree",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "twiggytree") end,
			event = "working",
		},
		{
			name  = "Chop Down a Lunar Mushtree",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "mushtree_moon") end,
			event = "working",
		},
		{
			name  = "Chop Down an Evergreen",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "evergreen") end,
			event = "working",
		},
		{
			name  = "Chop Down a Lumpy Evergreen",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "evergreen_sparse") end,
			event = "working",
		},
		{
			name  = "Chop Down a Birchnut Tree",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP, "deciduoustree") end,
			event = "working",
		},
		{
			name  = "Chop Down Something",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP) end,
			event = "working",
		},
		{
			name  = "Chop Down Something",
			fn 	  = function(inst, data, taskID) workingfn(inst, data, taskID, ACTIONS.CHOP) end,
			event = "working",
		},
		{
			name  = "Gnaw Something While in Beaver Form",
			fn 	  = function(inst, data, taskID) whileweremodefn(inst, data, taskID, "beaver") end,
			event = "finishedwork",
		},
		{
			name  = "Kill Something While in Moose Form",
			fn 	  = function(inst, data, taskID) whileweremodefn(inst, data, taskID, "moose") end,
			event = "killed",
		},
		{
			name  = "Kill a Spider While in Moose Form",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "spider", whileweremodefn, "moose") end,
			event = "killed",
		},
		{
			name  = "Transform Into a Were-Moose",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "moose") end,
			event = "transform_wereplayer",
		},
		{
			name  = "Transform Into a Were-Goose",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "goose") end,
			event = "transform_wereplayer",
		},
		{
			name  = "Transform Into a Were-Beaver",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "beaver") end,
			event = "transform_wereplayer",
		},
		{
			name  = "Revert From a Were-Moose",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "moose") end,
			event = "transform_person",
		},
		{
			name  = "Revert From a Were-Goose",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "goose") end,
			event = "transform_person",
		},
		{
			name  = "Revert From a Were-Beaver",
			fn 	  = function(inst, data, taskID) transformwerefn(inst, data, taskID, "beaver") end,
			event = "transform_person",
		},
	},
	wortox = { --18
		{
			name  = "Eat a Soul",
			fn 	  = function(inst, data, taskID)
				nocheckfn(inst, data, taskID)
			end,
			event = "oneatsoul",
		},
		{
			name  = "Heal Using a Soul",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "wortox_soul") end,
			event = "healthdelta",
		},
		{
			name  = "Heal Using a Soul",
			fn 	  = function(inst, data, taskID) healthchangedfn(inst, data, taskID, "wortox_soul") end,
			event = "healthdelta",
		},
		{
			name  = "Eat a Sliced Pomegranate",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "pomegranate_cooked") end,
			event = "oneat",
		},
		{
			name  = "Eat a Pomegranate",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "pomegranate") end,
			event = "oneat",
		},
		{
			name  = "Plant a Flower",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "butterfly") end,
			event = "deployitem",
		},
		{
			name  = "Kill a Butterfly",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "butterfly") end,
			event = "killed",
		},
		{
			name  = "Kill a Butterfly",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "butterfly") end,
			event = "killed",
		},
		{
			name  = "Murder a Butterfly",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "butterfly") end,
			event = "murdered",
		},
		{
			name  = "Get Overloaded By a Soul",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "souloverload",
		},
		{
			name  = "Lose All Souls",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "soulempty",
		},
		{
			name  = "Get a Soul From a Trap",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "harvesttrapsouls",
		},
		{
			name  = "Do a Soul Hop",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "soulhop",
		},
		{
			name  = "Do a Soul Hop",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "soulhop",
		},
		{
			name  = "Do a Soul Hop",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "soulhop",
		},
		{
			name  = "Kill Krampus",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "krampus") end,
			event = "killed",
		},
		{
			name  = "Get Charcoal From Another Player",
			fn 	  = function(inst, data, taskID) tradefn(inst, data, taskID, "charcoal") end,
			event = "trade",
		},
		{
			name  = "Get Pumpkin Cookies From Another Player",
			fn 	  = function(inst, data, taskID) tradefn(inst, data, taskID, "pumpkincookie") end,
			event = "trade",
		},
	},
	wurt = { --18
		{
			name  = "Eat a Raw Durian",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "durian") end,
			event = "oneat",
		},
		{
			name  = "Catch an Ocean Fish",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "fishcaught",
		},
		{
			name  = "Catch a Pond Fish",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "fishingcatch",
		},
		{
			name  = "Catch a Pond Fish",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "fishingcatch",
		},
		{
			name  = "Kill a Tentacle",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "tentacle") end,
			event = "killed",
		},
		{
			name  = "Kill a Tentacle",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "tentacle") end,
			event = "killed",
		},
		{
			name  = "Kill a Pig",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "pigman") end,
			event = "killed",
		},
		{
			name  = "Kill a Pig",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "pigman") end,
			event = "killed",
		},
		{
			name  = "Get Fully Dried",
			fn 	  = function(inst, data, taskID) moisturechangedfn(inst, data, taskID, 0) end,
			event = "moisturedelta",
		},
		{
			name  = "Get Fully Wet",
			fn 	  = function(inst, data, taskID) moisturechangedfn(inst, data, taskID, inst.components.moisture and inst.components.moisture.maxmoisture or 100) end,
			event = "moisturedelta",
		},
		{
			name  = "Get Fully Wet",
			fn 	  = function(inst, data, taskID) moisturechangedfn(inst, data, taskID, inst.components.moisture and inst.components.moisture.maxmoisture or 100) end,
			event = "moisturedelta",
		},
		{
			name  = "Eat Something While Fully Wet",
			fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, true) end,
			event = "oneat",
		},
		{
			name  = "Kill Something While Fully Wet",
			fn 	  = function(inst, data, taskID) whilewetfn(inst, data, taskID, true) end,
			event = "killed",
		},
		{
			name  = "Rowing",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "rowing",
		},
		{
			name  = "Dig a Spiky Bush",
			fn 	  = function(inst, data, taskID) workfn(inst, data, taskID, ACTIONS.DIG, "marsh_bush") end,
			event = "finishedwork",
		},
		{
			name  = "Plant a Spiky Bush",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "dug_marsh_bush") end,
			event = "deployitem",
		},
		{
			name  = "Pick a Spiky Bush",
			fn 	  = function(inst, data, taskID) pickfn(inst, data, taskID, "marsh_bush") end,
			event = "picksomething",
		},
		{
			name  = "Place Down Marsh Turf",
			fn 	  = function(inst, data, taskID) deployfn(inst, data, taskID, "turf_marsh") end,
			event = "deployitem",
		},
	},
	wickerbottom = { --18
		{
			name  = "Fail To Read A Book",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, false) end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Birds of the World",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_birds") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Sleepytime Stories",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_sleep") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read On Tentacles",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_tentacles") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read The End is Nigh!",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_brimstone") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Horticulture, Abridged",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_horticulture") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Horticulture, Expanded",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_horticulture_upgraded") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Applied Silviculture",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_silviculture") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read The Angler's Survival Guide",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_fish") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Pyrokinetics Explained",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_fire") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Overcoming Arachnophobia",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_web") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Tempering Temperatures",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_temperature") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Lux Aeterna",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_light_upgraded") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Lux Aeterna Redux",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_temperature") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Practical Rain Rituals",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_rain") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Lunar Grimoire",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_moon") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read Apicultural Notes",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_bees") end,
			event = "chasni_readbook",
		},
		{
			name  = "Read The Everything Encyclopedia",
			fn 	  = function(inst, data, taskID) readbookfn(inst, data, taskID, true, "book_research_station") end,
			event = "chasni_readbook",
		},
	},
	wanda = { --20
		{
			name  = "Warp Back Using Watch",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onwarpback",
		},
		{
			name  = "Warp Back Using Watch",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "onwarpback",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Die",
			fn 	  = function(inst, data, taskID) nocheckfn(inst, data, taskID) end,
			event = "death",
		},
		{
			name  = "Ressurected using Second Chance Watch",
			fn 	  = function(inst, data, taskID) revivefn(inst, data, taskID, "pocketwatch_revive") end,
			event = "respawnfromghost",
		},
		{
			name  = "Ressurected using Second Chance Watch",
			fn 	  = function(inst, data, taskID) revivefn(inst, data, taskID, "pocketwatch_revive") end,
			event = "respawnfromghost",
		},
		{
			name  = "Attack Using an Alarming Clock",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0, "pocketwatch_weapon") end,
			event = "onhitother",
		},
		{
			name  = "Attack Using an Alarming Clock",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 0, "pocketwatch_weapon") end,
			event = "onhitother",
		},
		{
			name  = "Deal 150+ Damage Using an Alarming Clock",
			fn 	  = function(inst, data, taskID) attackingfn(inst, data, taskID, nil, 150, "pocketwatch_weapon") end,
			event = "onhitother",
		},
		{
			name  = "Get Attacked",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, nil, 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Crawling Horror",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "crawlinghorror", 0) end,
			event = "attacked",
		},
		{
			name  = "Get Attacked By a Terrorbeak",
			fn 	  = function(inst, data, taskID) attackedfn(inst, data, taskID, "terrorbeak", 0) end,
			event = "attacked",
		},
		{
			name  = "Kill Something While Old",
			fn 	  = function(inst, data, taskID) whileagefn(inst, data, taskID, "old") end,
			event = "killed",
		},
		{
			name  = "Kill Something While Young",
			fn 	  = function(inst, data, taskID) whileagefn(inst, data, taskID, "young") end,
			event = "killed",
		},
		{
			name  = "Kill a Terrorbeak",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "terrorbeak") end,
			event = "killed",
		},
		{
			name  = "Kill a Terrorbeak While Old",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "terrorbeak", whileagefn, "old") end,
			event = "killed",
		},
		{
			name  = "Kill a Terrorbeak While Young",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "terrorbeak", whileagefn, "young") end,
			event = "killed",
		},
		{
			name  = "Kill a Crawling Horror",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "crawlinghorror") end,
			event = "killed",
		},
		{
			name  = "Kill a Crawling Horror While Old",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "crawlinghorror", whileagefn, "old") end,
			event = "killed",
		},
		{
			name  = "Kill a Crawling Horror While Young",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "crawlinghorror", whileagefn, "young") end,
			event = "killed",
		},
	},
	waxwell = { --18
		{
			name  = "Eat a Lobster Dinner",
			fn 	  = function(inst, data, taskID) eatfn(inst, data, taskID, "lobsterdinner") end,
			event = "oneat",
		},
		{
			name  = "Kill a Terrorbeak",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "terrorbeak") end,
			event = "killed",
		},
		{
			name  = "Kill a Crawling Horror",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "crawlinghorror") end,
			event = "killed",
		},
		{
			name  = "Kill a Shadow Worker",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "shadowworker") end,
			event = "killed",
		},
		{
			name  = "Kill a Shadow Worker",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "shadowworker") end,
			event = "killed",
		},
		{
			name  = "Kill a Shadow Duelist",
			fn 	  = function(inst, data, taskID) killfn(inst, data, taskID, "shadowprotector") end,
			event = "killed",
		},
		{
			name  = "Eat Something While Insane",
			fn 	  = function(inst, data, taskID) whilecrazy(inst, data, taskID, false) end,
			event = "oneat",
		},
		{
			name  = "Eat Something While Insane",
			fn 	  = function(inst, data, taskID) whilecrazy(inst, data, taskID, false) end,
			event = "oneat",
		},
		{
			name  = "Equip a Level 1 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 0) end,
			event = "equip",
		},
		{
			name  = "Equip a Level 1 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 0) end,
			event = "equip",
		},
		{
			name  = "Equip a Level 2 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 1) end,
			event = "equip",
		},
		{
			name  = "Equip a Level 2 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 1) end,
			event = "equip",
		},
		{
			name  = "Equip a Level 3 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 2) end,
			event = "equip",
		},
		{
			name  = "Equip a Level 4 Or Higher Shadow Equipment",
			fn 	  = function(inst, data, taskID) equipshadowfn(inst, data, taskID, 3) end,
			event = "equip",
		},
		{
			name  = "Kill Something While Insane",
			fn 	  = function(inst, data, taskID) whilecrazy(inst, data, taskID, false) end,
			event = "killed",
		},
		{
			name  = "Kill a Rabbit While Insane",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "rabbit", whilecrazy, false) end,
			event = "killed",
		},
		{
			name  = "Kill a Bunnyman While Insane",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "bunnyman", whilecrazy, false) end,
			event = "killed",
		},
		{
			name  = "Kill a Crawling Horror While Insane",
			fn 	  = function(inst, data, taskID) killwhilefn(inst, data, taskID, "crawlinghorror", whilecrazy, false) end,
			event = "killed",
		},
	},
}

function chasni_getseasonalcharlist(char)
	if chasni_seasonaltaskchar[char] then
		return chasni_seasonaltaskchar[char]
	end
	return chasni_getseasonaltasklist()
end

function chasni_getseasonaltasklist()
	return (TheWorld.state.isspring and chasni_seasonaltasks_spring) or
			(TheWorld.state.iswinter and chasni_seasonaltasks_winter) or
			(TheWorld.state.issummer and chasni_seasonaltasks_summer) or
			(TheWorld.state.isautumn and chasni_seasonaltasks_autumn)
end

function chasni_getseasonaltasklistcount()
	return (TheWorld.state.isspring and chasni_seasonaltaskcounts_spring) or
			(TheWorld.state.iswinter and chasni_seasonaltaskcounts_winter) or
			(TheWorld.state.issummer and chasni_seasonaltaskcounts_summer) or
			(TheWorld.state.isautumn and chasni_seasonaltaskcounts_autumn)
end

function chasni_getseasonaltasklists(id, char)
	if id == 1 then
		return chasni_getseasonalcharlist(char)
	end
	if id < 5 then
		return chasni_getseasonaltasklist()
	end
	return chasni_getseasonaltasklistcount()
end