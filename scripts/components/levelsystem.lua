require "functions/helperfunctions"
local levelfuncs = require "functions/levelfunctions"

local levelsystem = Class(function(self, inst)
	self.inst = inst
	self.savefilename = "unknown"
	self.level = 1
	self.levelxp = 0
	self.overallxp = 0

	self.attributepoints = 0
	self.attributepointsspent = 0

	self.zoomlevel = 1.5
	self.mainhudtype = false -- True = small / minimalist
	self.widgetXpos = -1

	for _, lvl in pairs(level_lists) do
		self[lvl.name.."amount"] = 0
		self[lvl.name.."cost"] = 1
		self[lvl.name.."max"] = -1
	end

	self.achievementhungerup = 0
	self.achievementsanityup = 0
	self.achievementhealthup = 0
	self.achievementspeedup = 0
	self.achievementabsorbup = 0
	self.achievementdamageup = 0

	self.levelhungerup = 0
	self.levelsanityup = 0
	self.levelhealthup = 0
	self.levelspeedup = 0
	self.levelabsorbup = 0
	self.leveldamageup = 0
end, nil, levelfuncs.getlevelfunction())

function levelsystem:OnSave()
	local maxreturn = (self.level-1)*attributepointsOnLevel - self.attributepoints
	local returnattributepoints = math.min(self.attributepointsspent, maxreturn)
	local data = {
		level = self.level,
		levelxp = self.levelxp,
		overallxp = self.overallxp,

		attributepoints = self.attributepoints,
		attributepointsspent = returnattributepoints,

		widgetXpos = self.widgetXpos,
		zoomlevel = self.zoomlevel,
		mainhudtype = self.mainhudtype,
	}
	for _, lvl in pairs(level_lists) do
		data[lvl.name.."amount"] = self[lvl.name.."amount"]
		data[lvl.name.."cost"] = self[lvl.name.."cost"]
	end
	return data
end

function levelsystem:OnLoad(data)
	self.level = data.level or 1
	self.levelxp = data.levelxp or 0
	self.overallxp = data.overallxp or 0

	self.attributepoints = data.attributepoints or 0
	self.attributepointsspent = data.attributepointsspent

	self.widgetXpos = data.widgetXpos or -1
	self.zoomlevel = data.zoomlevel or 1
	self.mainhudtype = data.mainhudtype or false

	for _, lvl in pairs(level_lists) do
		self[lvl.name.."amount"] = data[lvl.name.."amount"] or 0
		self[lvl.name.."cost"] = data[lvl.name.."cost"] or 1
	end
end

function levelsystem:savewidgetXPos(inst, xpos)
	self.widgetXpos = xpos
end

function levelsystem:saveZoomLevel(inst, zoomlevel)
	self.zoomlevel = zoomlevel
end

function levelsystem:saveMainHudType(inst)
	self.mainhudtype = not self.mainhudtype
end

function levelsystem:onlevelup(inst)
	inst.SoundEmitter:PlaySound("dontstarve/HUD/get_gold")
	inst:PushEvent("chasni_levelup")
end

function levelsystem:attributepointDoDelta(value)
	if _G.NOAWARDS ~= true then
		self.attributepoints = self.attributepoints + value
	end
end

function levelsystem:levelDoDelta()
	self.level = self.level + 1
	self:attributepointDoDelta(attributepointsOnLevel)

	if stars_level ~= 0 and self.level % stars_level == 0 then
		inst.components.allachivcoin:coinDoDelta(1)
		if _G.NOTIFICATION then
			TheNet:Announce(inst:GetDisplayName().." got 1 Achievement point from Level Up")
		end
	end
end

function levelsystem:xpDoLevelUp(inst)
	local currentXPGoal = chasni_getxpgoals(self.level)
	self:xpDoDelta(currentXPGoal - self.levelxp + 1, inst, true)
end

local EXPCHIPXP = {1.1, 1.25, 1.75, 2.5, 2.5, 2.5, 2.5}
function levelsystem:xpDoDelta(value, inst, fixed, sharable)
	local goal = chasni_getxpgoals(self.level)
	if _G.LEVEL_LIMIT > 0 and _G.LEVEL_LIMIT <= self.level then
		self.levelxp = goal - 1
		return
	end
	if not fixed then
		-- [ XP Constant BONUS ]
		local trinket = chasni_getequippedtrinket(inst)
		-- Trinket bonus [Odd Radio] (1 - 40)
		if trinket and trinket.prefab == "trinket_45" and AllPlayers ~= nil and #AllPlayers == 1 then
			local stacksize = chasni_gettrinketpoint(trinket, 1, 40)
			value = value + stacksize
		end

		-- [ XP MULTIPLIER ]
		-- Setting multiplier
		if _G.EXP_MULT > 0 then
			value = value * _G.EXP_MULT
		end
		-- Wes multiplier (1.25 or 2)
		if inst.prefab == "wes" then
			local wesmult = 1.25
			if inst.components.allachivcoin and inst.components.allachivcoin.expertwes1 then
				wesmult = 2
			end
			value = value * wesmult
		end
		-- Wanda multiplier (-50 or 1.25)
		if inst.prefab == "wanda" then
			local wandamult = inst.age_state == "young" and 1.25 or inst.age_state == "young" and 0.5 or 1
			value = math.floor(value * wandamult)
		end
		-- WX chip multiplier ({1.25, 1.5, 2, 3})
		if inst._exp_chips and inst._exp_chips > 0 then
			value = math.floor(value * EXPCHIPXP[math.min(3, inst._exp_chips)])
		end
		-- book multiplier multiplier (110%)
		if inst._bookxpmultiplier then
			value = value * 1.1
		end
		-- shadowtottem multiplier multiplier (125%)
		if inst:HasDebuff("shadowtottem_buff") and inst.components.sanity and inst.components.sanity:IsInsane() then
			value = value * 2
		end
		-- Trinket multiplier [Mini Arcade] (125% - 500%)
		if trinket and trinket.prefab == "trinket_chasni_1" then
			local stacksize = chasni_gettrinketpoint(trinket, 0.25, 4)
			value = value * (1 + stacksize)
		end
		-- Perk Multiplier [xpmultup] (5% * xpmultupamount)
		local xpmultperk = inst.components.allachivcoin and inst.components.allachivcoin.xpmultupamount
		if xpmultperk > 0 then
			value = value * 1 + (allachiv_coindata["xpmultup"] * xpmultperk)
		end

		-- xp capping
		if value > goal * 25 then
			value = goal * 25
		end
	end

	value = math.floor(value)
	if sharable and inst:HasDebuff("chasni_banner_xp_buff") then
		for i, v in ipairs(AllPlayers) do
			if v and v:HasDebuff("chasni_banner_xp_buff") then
				local mult = v.components.allachivcoin and v.components.allachivcoin.expertwinona2 and 1 or 0.2
				v.components.levelsystem:xpDoDelta(value * mult, v, true)
			end
		end
	end

	self.overallxp = self.overallxp + value
	self.levelxp = self.levelxp + value
	while(self.levelxp > goal) do
		self.levelxp = self.levelxp - goal
		self:levelDoDelta()
		self:onlevelup(inst)
		goal = chasni_getxpgoals(self.level)
	end
end

function levelsystem:freepickattribute(inst, attr)
	self[attr.."amount"] = self[attr.."amount"] + 1
	if self[attr.."fn"] then
		self[attr.."fn"](self, inst)
	end
end

function levelsystem:pickattribute(inst, attr)
	if self.attributepoints >= self[attr.."cost"] then
		self[attr.."amount"] = self[attr.."amount"] + 1
		self.attributepointsspent = self.attributepointsspent + self[attr.."cost"]
		self:attributepointDoDelta(-self[attr.."cost"])
		self[attr.."cost"] = math.min(3,1 + math.floor(self[attr.."amount"]/level_lists[attr].multi))
		if self[attr.."fn"] then
			self[attr.."fn"](self, inst)
		end
		return true
	end
	return false
end

function levelsystem:speedlevelfn(inst)
	if self.speedlevelamount > 0 then
		local spd = 1 + self.speedlevelamount * speedGain
		inst.components.locomotor:SetExternalSpeedMultiplier(inst,"speedUpgrade", spd)
	end
end

function levelsystem:damagelevelfn(inst)
	if self.damagelevelamount > 0 then
		local dmg = 1 + self.damagelevelamount * damageGain
		inst.components.combat.externaldamagemultipliers:SetModifier("damageUpgrade", dmg)
	end
end

function levelsystem:absorblevelpick(inst, free)
	local abs = inst.components.combat.externaldamagetakenmultipliers:CalculateModifierFromSource("absorbUpgrade")
	if abs > 1 - max_absorbGain then
		local picked = free and self:freepickattribute(inst, "absorblevel") or self:pickattribute(inst, "absorblevel")
		if picked then
			self:absorblevelfn(inst)
		end
		return picked
	end
end

function levelsystem:absorblevelfn(inst)
	if self.absorblevelamount > 0 then
		local abs = self.absorblevelamount * absorbGain
		inst.components.combat.externaldamagetakenmultipliers:SetModifier("absorbUpgrade", 1 - abs)
	end
end

function levelsystem:removeattributepoints(inst, free)
	local maxreturn = (self.level-1)*attributepointsOnLevel - self.attributepoints
	local returnattributepoints = math.min(self.attributepointsspent, maxreturn)
	local resetpercentage = free and 1 or reset_refund_percentage
	returnattributepoints = math.ceil(returnattributepoints * resetpercentage)
	self.attributepoints = self.attributepoints + returnattributepoints
	self.attributepointsspent = 0
	if reset_health_penalty and not free then
		inst.components.health:DeltaPenalty(TUNING.REVIVE_HEALTH_PENALTY)
	end
	self:resetbuff(inst)

	for _, lvl in pairs(level_lists) do
		self[lvl.name.."amount"] = 0
		self[lvl.name.."cost"] = 1
	end

	if inst.components.health.currenthealth > 0 and not inst.components.rider:IsRiding() and inst.sg:HasState("changeoutsidewardrobe") and (inst.components.wereness == nil or inst.components.wereness:GetPercent() == 0) then
		inst.components.locomotor:Stop()
		inst.sg:GoToState("changeoutsidewardrobe")
	end
	SpawnPrefab("shadow_despawn").Transform:SetPosition(inst.Transform:GetWorldPosition())
	SpawnPrefab("statue_transition_2").Transform:SetPosition(inst.Transform:GetWorldPosition())
end

function levelsystem:resetbuff(inst)
	inst.components.combat.externaldamagemultipliers:SetModifier("damageUpgrade", 1)
	inst.components.combat.externaldamagetakenmultipliers:SetModifier("absorbUpgrade", 1)
	inst.components.locomotor:SetExternalSpeedMultiplier(inst,"speedUpgrade", 1)
end

function levelsystem:onreroll(inst)
	inst:ListenForEvent("ms_playerreroll", function(rolled_inst)
		local _name = self.savefilename
		if _name == nil then
			_name = "unknown"
		end
		local maxreturn = (self.level-1)*attributepointsOnLevel - self.attributepoints
		local returnattributepoints = math.min(self.attributepointsspent, maxreturn)
		local SaveLevel = {}
		SaveLevel["level"] = self.level or 1
		SaveLevel["levelxp"] = self.levelxp or 0
		SaveLevel["overallxp"] = self.overallxp or 0
		SaveLevel["attributepoints"] = self.attributepoints + returnattributepoints or 0
		SaveLevel["widgetXpos"] = self.widgetXpos or -1
		SaveLevel["zoomlevel"] = self.zoomlevel or 1
		SaveLevel["mainhudtype"] = self.mainhudtype or false
		self.attributepointsspent = 0
		LevelData[self.savefilename] = SaveLevel
	end)
end
--
function levelsystem:intogamefn(inst)
	self.savefilename = inst.userid or inst:GetDisplayName()
	inst:DoTaskInTime(2.5, function()
		local _name = self.savefilename
		if _name == nil or LevelData[_name] == nil then
			_name = "unknown"
		end
		if self.overallxp == 0 and _name and LevelData[_name] then
			local leveldata = LevelData[_name]
			self.level = leveldata["level"]
			self.levelxp = leveldata["levelxp"]
			self.overallxp = leveldata["overallxp"]
			self.attributepoints = leveldata["attributepoints"]
			self.widgetXpos = leveldata["widgetXpos"]
			self.zoomlevel = leveldata["zoomlevel"]
			self.mainhudtype = leveldata["mainhudtype"]
			LevelData[_name] = nil
		end
	end)
end

function levelsystem:Init(inst)
	inst:DoTaskInTime(.1, function()
		self:onkilledother(inst)
		self:workinglistener(inst)
		self:intogamefn(inst)
		self:onreroll(inst)
		self:oneatfn(inst)
	end)

	inst:DoTaskInTime(1, function()
		self:speedlevelfn(inst)
		self:damagelevelfn(inst)
		self:absorblevelfn(inst)
	end)
	inst.components.combat.damagemultiplier = inst.components.combat.damagemultiplier or 1
	inst:DoPeriodicTask(.5, function() self:onupdate(inst) end)
end

function levelsystem:resetbasestat()
	self.achievementhungerup = 0
	self.levelhungerup = 0
	self.achievementsanityup = 0
	self.levelsanityup = 0
	self.achievementhealthup = 0
	self.levelhealthup = 0
end

function levelsystem:loadHunger(inst, percentage)
	local achievement_hunger = allachiv_coindata["hungerup"] * inst.currenthungerup:value()
	if achievement_hunger ~= self.achievementhungerup then
		local amount = inst.components.hunger.max + (achievement_hunger - self.achievementhungerup)
		chasni_setMaxHunger(inst.components.hunger, amount)
		self.achievementhungerup = achievement_hunger
	end
	if self.hungerlevelamount ~= self.levelhungerup then
		local amount = inst.components.hunger.max + (self.hungerlevelamount - self.levelhungerup) * hungerGain
		chasni_setMaxHunger(inst.components.hunger, amount)
		self.levelhungerup = self.hungerlevelamount
	end
	self.hungerlevelmax = inst.components.hunger.max

	if percentage then
		inst:DoTaskInTime(0, function()
			inst.components.hunger:SetPercent(percentage)
		end)
	end
end

function levelsystem:loadSanity(inst, percentage)
	local achievement_sanity = allachiv_coindata["sanityup"] * inst.currentsanityup:value()
	if achievement_sanity ~= self.achievementsanityup then
		local amount = inst.components.sanity.max + (achievement_sanity - self.achievementsanityup)
		chasni_setMaxSanity(inst.components.sanity, amount)
		self.achievementsanityup = achievement_sanity
	end
	if self.sanitylevelamount ~= self.levelsanityup then
		local amount = inst.components.sanity.max + (self.sanitylevelamount - self.levelsanityup) * sanityGain
		chasni_setMaxSanity(inst.components.sanity, amount)
		self.levelsanityup = self.sanitylevelamount
	end
	self.sanitylevelmax = inst.components.sanity.max

	if percentage then
		inst:DoTaskInTime(0, function()
			inst.components.sanity:SetPercent(percentage)
		end)
	end
end

function levelsystem:loadHealth(inst, percentage)
	local achievement_health = allachiv_coindata["healthup"] * inst.currenthealthup:value()
	if achievement_health ~= self.achievementhealthup then
		local amount = inst.components.health.maxhealth + (achievement_health - self.achievementhealthup)
		chasni_setMaxHealth(inst.components.health, amount)
		self.achievementhealthup = achievement_health
	end
	if self.healthlevelamount ~= self.levelhealthup then
		local amount = inst.components.health.maxhealth + (self.healthlevelamount - self.levelhealthup) * healthGain
		chasni_setMaxHealth(inst.components.health, amount)
		self.levelhealthup = self.healthlevelamount
	end
	self.healthlevelmax = inst.components.health.maxhealth

	if percentage then
		inst:DoTaskInTime(0, function()
			inst.components.health:SetPercent(percentage, false, "file_load")
			inst.components.health:ForceUpdateHUD(true)
		end)
	end
end

function levelsystem:onupdate(inst)
	--hunger
	self:loadHunger(inst)

	--sanity
	self:loadSanity(inst)

	--health
	self:loadHealth(inst)

	--Speed
	self.speedlevelmax = 100*inst.components.locomotor:GetSpeedMultiplier()

	--Defense
	local itemabsorb = 0
	local inventory = inst.components.inventory
	if inventory then
		for _, v in pairs(inventory.equipslots) do
			if v.components.armor then
				itemabsorb = math.max(itemabsorb, v.components.armor.absorb_percent)
			end
		end
	end

	local damage_taken_multiplier = inst.components.combat.externaldamagetakenmultipliers:Get()
	local absorb = inst.components.health.externalabsorbmodifiers:Get()
	itemabsorb = math.max(0, math.min(1, itemabsorb))
	absorb = math.max(0, math.min(1, absorb))
	damage_taken_multiplier = math.max(0, damage_taken_multiplier)
	local effectiveDamage = (1 - itemabsorb) * (1 - absorb) * damage_taken_multiplier
	local damageReduction = 1 - effectiveDamage

	self.absorblevelmax = math.max(0, damageReduction * 100)

	--Damage
	self.damagelevelmax = 100*inst.components.combat.damagemultiplier*inst.components.combat.externaldamagemultipliers:Get()
end

function levelsystem:onkilledother(inst)
	if _G.KILLXP == true then
		inst:ListenForEvent("killed", function(killer, data)
			if _G.KILLXP ~= true then return end
			local victim = data.victim
			if victim and victim.components.health and killer:HasTag("player") then
				chasni_checkkilllevel(victim)
			end
		end)
	end
end

function levelsystem:oneatfn(inst)
	if _G.FOODXP == true then
		inst:DoTaskInTime(1, function()
			if inst.components.eater == nil then return end
			local oldeatfn = inst.components.eater.oneatfn
			inst.components.eater:SetOnEatFn(function (inst, food, ...)
				local hunger = food.components.edible.hungervalue
				if hunger > 0 then
					local xpmult = 1
					if inst.prefab == "warly" then
						xpmult = 5
					end
					self:xpDoDelta(xpmult*math.floor((hunger/5)+0.5), inst)
				end
				if oldeatfn then
					oldeatfn(inst, food, ...)
				end
			end)
		end)
	end
end

function levelsystem:workinglistener(inst)
	if _G.WORKXP == true then
		inst:ListenForEvent("finishedwork",	function()
			if _G.WORKXP ~= true then return end
			local xpmult = 8
			if inst.prefab == "woodie" or inst.prefab == "waxwell" then
				xpmult = 16
			end
			self:xpDoDelta(xpmult, inst)
		end)
	end
	if _G.FISHXP == true then
		inst:ListenForEvent("fishingcatch", function()
			if _G.FISHXP ~= true then return end
			local xpmult = 12
			if inst.prefab == "wurt" then
				xpmult = 24
			end
			self:xpDoDelta(xpmult, inst)
		end)
	end
	if _G.FISHXP == true then
		inst:ListenForEvent("fishcaught",	function()
			if _G.FISHXP ~= true then return end
			local xpmult = 50
			if inst.prefab == "wurt" then
				xpmult = 100
			end
			self:xpDoDelta(xpmult, inst)
		end)
	end
	if _G.BUILDXP == true then
		inst:ListenForEvent("builditem", function()
			if _G.BUILDXP ~= true then return end
			local xpmult = 4
			if inst.prefab == "winona" then
				xpmult = 10
			end
			self:xpDoDelta(xpmult, inst)
		end)
	end
	if _G.BUILDXP == true then
		inst:ListenForEvent("buildstructure", function()
			if _G.BUILDXP ~= true then return end
			local xpmult = 14
			if inst.prefab == "winona" then
				xpmult = 21
			end
			self:xpDoDelta(xpmult, inst)
		end)
	end
end

return levelsystem