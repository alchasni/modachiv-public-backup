require "functions/helperfunctions"
require "functions/deconstructionhelperfunctions"
require "constants/achievementdata"
require "constants/achievementlistdata"
require "constants/seasonaltaskdata"
local achievfuncs = require "functions/achievfunctions"

local allachivevent = Class(
		function(self, inst)
			self.inst = inst
			self.gotinitial = false
			self.savefilename = "unknown"
			self.task1code = 0
			self.task2code = 0
			self.task3code = 0
			self.task4code = 0
			self.task5code = 0
			self.task6code = 0
			self.taskprize1 = false
			self.taskprize2 = false
			self.taskprize3 = false
			self.taskprize4 = false
			for achname, ach in pairs(ach_lists) do
				self[achname] = false
				if ach.current then
					self[achname.."amount"] = 0
				end
				if ach.list then
					self[achname.."list"] = chasni_copylist(ach_list_lists[achname])
				end
			end

			self.oldageamount = 1

			self.agereset = 0
			self.starreset = 0
		end,
		nil,
		achievfuncs.getachievfunction()
)

--Save
function allachivevent:OnSave()
	local data = {
		agereset = self.agereset,
		starreset = self.starreset,
		gotinitial = self.gotinitial,

		task1code = self.task1code,
		task2code = self.task2code,
		task3code = self.task3code,
		task4code = self.task4code,
		task5code = self.task5code,
		task6code = self.task6code,
		taskprize1 = self.taskprize1,
		taskprize2 = self.taskprize2,
		taskprize3 = self.taskprize3,
		taskprize4 = self.taskprize4,
	}
	for achname, ach in pairs(ach_lists) do
		data[achname] = self[achname]
		if ach.current then
			data[achname.."amount"] = self[achname.."amount"]
		end
		if ach.list then
			data[achname.."list"] = self[achname.."list"]
		end
	end
	return data
end

--Load
function allachivevent:OnLoad(data)
	for achname, ach in pairs(ach_lists) do
		self[achname] = data[achname] or false
		if ach.current then
			self[achname.."amount"] = data[achname] and ach_lists[achname].current or data[achname.."amount"] or 0
		end
		if ach.list then
			self[achname.."list"] = data[achname.."list"] or chasni_copylist(ach_list_lists[achname])
		end
	end

	self.gotinitial = data.gotinitial or false
	self.agereset = data.agereset or 0
	self.starreset = data.starreset or 0
	self.task1code = data.task1code or 0
	self.task2code = data.task2code or 0
	self.task3code = data.task3code or 0
	self.task4code = data.task4code or 0
	self.task5code = data.task5code or 0
	self.task6code = data.task6code or 0
	self.taskprize1 = data.taskprize1 or false
	self.taskprize2 = data.taskprize2 or false
	self.taskprize3 = data.taskprize3 or false
	self.taskprize4 = data.taskprize4 or false
end

--Counter Reward
function allachivevent:CountAchievement(inst, tag, isseasonaltask)
	if self[tag] ~= true then
		local increment = inst.components.timer and inst.components.timer:TimerExists("accomplishrinebuff") and 2 or 1
		-- achievementchip multiplier (2x)
		if inst._achiev_chips and inst._achiev_chips > 1 then
			increment = increment * inst._achiev_chips
		end
		-- shadowtottem multiplier multiplier (2x)
		if inst:HasDebuff("shadowtottem_buff") and inst.components.sanity and inst.components.sanity:IsInsane() then
			increment = increment * 3
		end
		self[tag.."amount"] = self[tag.."amount"] + increment
		if self[tag.."amount"] >= ach_lists[tag].current then
			self[tag] = true
			if isseasonaltask then
				self:CountAchievement(inst, "didtask")
			else
				self:seffc(inst, tag)
			end
		end
	end
end

--Check Reward
function allachivevent:CheckAchievement(inst, tag, isseasonaltask)
	if self[tag] ~= true then
		self[tag] = true
		if isseasonaltask then
			self:CountAchievement(inst, "didtask")
		else
			self:seffc(inst, tag)
		end
	end
end

-- Slay
function allachivevent:SlayAchievement(inst, tag, victim, isCheck)
	local players = chasni_getassistplayers(victim)
	for k,v in pairs(players) do
		if isCheck then
			v.components.allachivevent:CheckAchievement(v, tag)
		else
			v.components.allachivevent:CountAchievement(v, tag)
		end
	end
end

-- Solo Kill
function allachivevent:SoloKillAchievement(inst, tag, victim, isCheck)
	local pos = Vector3(victim.Transform:GetWorldPosition())
	local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 30, {"player"})
	if #ents <= 1 then
		if isCheck then
			self:CheckAchievement(inst, tag)
		else
			self:CountAchievement(inst, tag)
		end
	end
end

--Remove List Reward
function allachivevent:RemoveListAchievement(inst, tag, item)
	if self[tag] ~= true and chasni_findprefab(self[tag.."list"], item) then
		self[tag.."amount"] = self[tag.."amount"] + 1
		table.remove(self[tag.."list"], chasni_findindex(self[tag.."list"], item))
		achievfuncs["current"..tag.."list"](self,self[tag.."list"])
		if next(self[tag.."list"]) == nil then
			self[tag.."amount"] = ach_lists[tag].current
			self[tag] = true
			self:seffc(inst, tag)
		end
	end
end
--Add List Reward
function allachivevent:AddListAchievement(inst, tag, item)
	if self[tag] ~= true and not chasni_findprefab(self[tag.."list"], item) then
		self[tag.."amount"] = self[tag.."amount"] + 1
		table.insert(self[tag.."list"], item)
		achievfuncs["current"..tag.."list"](self,self[tag.."list"])
		if #self[tag.."list"] >= ach_lists[tag].current then
			self[tag.."amount"] = ach_lists[tag].current
			self[tag] = true
			self:seffc(inst, tag)
		end
	end
end

--Grant Reward
function allachivevent:seffc(inst, tag)
	SpawnPrefab("seffc").entity:SetParent(inst.entity)
	local strname = STRINGS.ACHIEVEMENTS[tag].name
	local strinfo = STRINGS.ACHIEVEMENTS[tag].info
	if _G.NOTIFICATION then
		TheNet:Announce(inst:GetDisplayName().."   "..strinfo..STRINGS.GUI["space"]..STRINGS.GUI["complA"]..strname..STRINGS.GUI["br2"])
	end

	if _G.NOAWARDS ~= true then
		inst.components.allachivcoin:coinDoDelta(ach_lists[tag].coinget)
		if ach_lists[tag].coinget >= 10 then
			inst._feelaccomplished = true
			if inst._feelaccomplishedtask then
				inst._feelaccomplishedtask:Cancel()
				inst._feelaccomplishedtask = nil
			end
			inst._feelaccomplishedtask = inst:DoTaskInTime(60, function()
				inst._feelaccomplished = nil
			end)
		end
		inst.components.talker:Say(STRINGS.GUI["br1"]..strname..STRINGS.GUI["br2"].."\n"..STRINGS.GUI["obt"]..ach_lists[tag].coinget..STRINGS.GUI["points"])
	else
		inst.components.talker:Say(STRINGS.GUI["br1"]..strname..STRINGS.GUI["br2"])
	end
end

--Enter Game
function allachivevent:intogamefn(inst)
	local _name = TheNet and TheNet:GetUserID() or inst:GetDisplayName()
	self.savefilename = _name
	inst:DoTaskInTime(3, function()
		if self.intogame ~= true then
			if self.savefilename == nil or AchievementData[self.savefilename] == nil then
				self.savefilename = "unknown"
			end
			if self.savefilename and AchievementData[self.savefilename] then
				local achievements = AchievementData[self.savefilename]
				for achname, ach in pairs(ach_lists) do
					self[achname] = achievements[achname]
					if ach.current then
						self[achname.."amount"] = achievements[achname.."amount"]
					end
					if ach.list then
						self[achname.."list"] = achievements[achname.."list"]
					end
				end

				self.intogame = true
				self.agereset = achievements["agereset"]
				self.starreset = achievements["starreset"]
				self.gotinitial = achievements["gotinitial"]
				inst.components.allachivcoin.coinamount  = achievements["totalstar"]

				AchievementData[self.savefilename] = nil
			else
				self:CheckAchievement(inst, "intogame")
			end
		end

		if TUNING.CHASNI_CONFIG and TUNING.CHASNI_CONFIG.AUTOACHIEVE then
			for achname, ach in pairs(ach_lists) do
				if TUNING.CHASNI_CONFIG.AUTOACHIEVE[string.upper(achname)] then
					self[achname] = true
					if ach.current then
						self[achname.."amount"] = ach_lists[achname].current
					end
					if ach.list then
						self[achname.."list"] = {}
					end
				end
			end
		end

		if not self.gotinitial then
			inst.components.allachivcoin:coinDoDelta(initial_stars)
			if _G.NOTIFICATION then
				TheNet:Announce(inst:GetDisplayName().." got "..initial_stars.." Achievement point from Initial Stars Configuration")
			end
			self.gotinitial = true
		end
	end)

	inst:DoTaskInTime(5, function()
		-- VILE : PlayWes
		if inst.prefab == "wes" then
			self:CheckAchievement(inst, "playwes")
		end
	end)

	if _G.TESTING_CONFIG then
		inst:DoTaskInTime(7, function()
			SpawnPrefab("seffc").entity:SetParent(inst.entity)
			TheNet:Announce(STRINGS.CHEAT_ACTIVATED)
			inst.components.allachivcoin:coinDoDelta(9999)
			inst.components.levelsystem.attributepoints = inst.components.levelsystem.attributepoints + 9999
		end)
	end
end

--Eat Achievement
function allachivevent:oneatlistener(inst)
	inst:ListenForEvent("oneat", function(inst, data)
		local food = data.food
		local feederach = data.feeder.components.allachivevent
		-- feedplayer
		if feederach.feedplayer ~= true and inst:GetDisplayName() ~= data.feeder:GetDisplayName() then
			feederach:CountAchievement(data.feeder, "feedplayer")
		end
		--Eat 100
		self:CountAchievement(inst, "supereat")
		--Warm Up
		if  self.eathot ~= true and inst.components.temperature.current <= 0 and chasni_findprefab(heatfood, food.prefab) then
			self:CheckAchievement(inst,"eathot")
		end
		--Cool Down
		if self.eatcold ~= true and inst.components.temperature.current >= 70 and chasni_findprefab(coldfood, food.prefab) then
			self:CheckAchievement(inst,"eatcold")
		end
		--Eat Mandrake
		if self.eatmandrake ~= true and food.prefab == "cookedmandrake" then
			self:CheckAchievement(inst, "eatmandrake")
		end
		--Eat Guardian's Horn
		if self.eatguardianhorn ~= true and food.prefab == "minotaurhorn" then
			self:CheckAchievement(inst, "eatguardianhorn")
		end
		--Eat Cooked Nightberry
		if self.eatnightberry ~= true and food.prefab == "ancientfruit_nightvision_cooked" then
			self:CheckAchievement(inst, "eatnightberry")
		end
		--Eat Lasagna
		if self.eatmonsterlasagna ~= true and food.prefab == "monsterlasagna" then
			self.eatmonsterlasagnaamount = self.eatmonsterlasagnaamount + 1
			inst:DoTaskInTime(60, function()
				if self.eatmonsterlasagnaamount < ach_lists.eatmonsterlasagna.current then
					self.eatmonsterlasagnaamount = self.eatmonsterlasagnaamount - 1
				end
			end)
			if self.eatmonsterlasagnaamount >= ach_lists.eatmonsterlasagna.current then
				self:CheckAchievement(inst, "eatmonsterlasagna")
			end
		end
		--Eat Fav
		if self.eatfavourite ~= true and inst.components.foodaffinity and inst.components.foodaffinity:HasAffinity(food) and inst.components.foodaffinity:GetAffinity(food) then
			self:CountAchievement(inst, "eatfavourite")
		end
		--Eat Gear
		if self.eatgear ~= true and food.prefab == "gears" then
			self:CountAchievement(inst, "eatgear")
		end
		--All Woody Idol
		self:RemoveListAchievement(inst, "eatkitschyidol", food.prefab)
	end)
end

--Death
function allachivevent:onkilled(inst)
	inst:ListenForEvent("death", function(inst, data)
		local attacker = inst.components.combat.lastattacker
		--Die 10 times
		self:CountAchievement(inst, "death")
		if data and data.cause then
			--Charlie
			if self.diecharlie ~= true and data.cause == "NIL" then
				inst:DoTaskInTime(2, function()
					self:CheckAchievement(inst, "diecharlie")
				end)
			end
			--Meteor
			if self.diemeteor ~= true and data.cause == "shadowmeteor" then
				inst:DoTaskInTime(2, function()
					self:CheckAchievement(inst, "diemeteor")
				end)
			end
			--Rose
			if self.dierose ~= true and data.cause == "flower" then
				inst:DoTaskInTime(2, function()
					self:CheckAchievement(inst, "dierose")
				end)
			end
			--Spore Cloud
			if self.diepoison ~= true and data.cause == "sporecloud" then
				inst:DoTaskInTime(2, function()
					self:CheckAchievement(inst, "diepoison")
				end)
			end
		end

		--VILE : Die with trinket
		if self.passtrinket ~= true and inst.components.inventory then
			local item = inst.components.inventory:FindItem(function(item) return item.prefab == "cursed_monkey_token" end)
			if item then
				local pos = Vector3(inst.Transform:GetWorldPosition())
				local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 3, {"player"})
				if #ents > 1 then
					self:CheckAchievement(inst, "passtrinket")
				end
			end
		end
	end)
end

--Revive
function allachivevent:respawn(inst)
	inst:ListenForEvent("respawnfromghost", function(inst, data)
		if data and data.user and data.user.components.allachivevent then
			data.user.components.allachivevent:CountAchievement(data.user, "revive")
		end
		if self.reviveeffigy ~= true and data and data.source and data.source.prefab == "resurrectionstatue" then
			inst:DoTaskInTime(2, function()
				self:CheckAchievement(inst, "reviveeffigy")
			end)
		end
		if self.revivewanda ~= true and data and data.source and data.source.prefab == "pocketwatch_revive" then
			inst:DoTaskInTime(2.5, function()
				self:CheckAchievement(inst, "revivewanda")
			end)
		end
		if self.reviveamulet ~= true and data and data.source and data.source.prefab == "amulet" then
			inst:DoTaskInTime(2, function()
				self:CountAchievement(inst, "reviveamulet")
			end)
		end
	end)
end

--Health Change
function allachivevent:healthchange(inst)
	inst:ListenForEvent("healthdelta", function(inst, data)
		if self.healtillweed ~= true and data and data.cause and data.cause == "tillweedsalve" and data.amount and data.amount > 0 then
			self:CheckAchievement(inst,"healtillweed")
		end
		if self.healwortox ~= true and data and data.cause and data.cause == "wortox_soul" and data.amount and data.amount > 0 then
			self:CountAchievement(inst,"healwortox")
		end
	end)
end

-- Fish Pick Chop Mine
function allachivevent:onworklistener(inst)
	inst:ListenForEvent("fishingcatch", function()
		self:CountAchievement(inst, "fishmaster")
	end)
	inst:ListenForEvent("fishcaught", function()
		self:CountAchievement(inst, "fishmaster")
	end)
	inst:ListenForEvent("picksomething", function(inst, data)
		if data.object and data.object.components.pickable and not data.object.components.trader then
			if data.object.prefab == "flower_withered" and self.wither ~= true then
				self:CountAchievement(inst, "wither")
			end
			self:CountAchievement(inst, "pickmaster")
		end
	end)
	inst:ListenForEvent("finishedwork", function(inst, data)
		if self.birchnut ~= true and data.target and data.target.prefab == "deciduoustree" and data.target.monster then
			self:CountAchievement(inst, "birchnut")
		end
		if self.chopmaster ~= true and (data.action == ACTIONS.CHOP or (data.action == ACTIONS.DIG and data.target:HasTag("stump"))) then
			self:CountAchievement(inst, "chopmaster")
		end
		if self.minemaster ~= true and data.action == ACTIONS.MINE then
			self:CountAchievement(inst, "minemaster")
		end
		-- MISC : opentreasure and piratechest
		if self.opentreasure ~= true and data.action == ACTIONS.HAMMER and data.target.prefab == "sunkenchest" then
			self:CheckAchievement(inst, "opentreasure")
		end
		if self.piratechest ~= true and data.action == ACTIONS.DIG and data.target.prefab == "pirate_stash" then
			self:CheckAchievement(inst, "piratechest")
		end
	end)
	inst:ListenForEvent("haunt", function(inst, data)
		-- VILE : hauntpig
		if self.hauntpig ~= true and data.target.prefab == "pigman" then
			self:CountAchievement(inst, "hauntpig")
		end
	end)
	inst:ListenForEvent("deployitem", function(inst,data)
		if self.plantmaster ~= true and chasni_findprefab(plantables, data.prefab) then
			self:CountAchievement(inst, "plantmaster")
		end
	end)
end

--Movement
function allachivevent:onmovetask(inst)
	inst:DoPeriodicTask(1, function()
		if inst:HasTag("playerghost") then return end
		if inst.components.locomotor.wantstomoveforward then
			--Ride
			if inst.components.rider and inst.components.rider:IsRiding() and inst.components.rider.mount then
				if self.rider ~= true and inst.components.rider.mount.prefab == "beefalo" then
					self:CountAchievement(inst, "rider")
				elseif self.riderwoby ~= true and inst.components.rider.mount.prefab == "wobybig" then
					self:CountAchievement(inst, "riderwoby")
				end
			else
				--Walk
				self:CountAchievement(inst, "walkalot")
			end
		else
			--Stop
			self:CountAchievement(inst, "stopalot")
		end
	end)
end

--Check Fullness
function allachivevent:fullstatcheck(inst)
	inst:DoPeriodicTask(1, function()
		--Sanity
		if self.fullsanity ~= true and inst.components.sanity.current >= inst.components.sanity.max*0.95 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "fullsanity")
		end
		--Hunger
		if self.fullhunger ~= true and inst.components.hunger.current >= inst.components.hunger.max*0.95 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "fullhunger")
		end
		--Mighty
		if self.fullmighty ~= true and inst.GetMightiness and inst:GetMightiness() >= 0.95 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "fullmighty")
		end
		--Inspiration
		if self.fullsinginsp ~= true and inst.GetInspiration and inst:GetInspiration() >= 0.95 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "fullsinginsp")
		end
	end)
end

--BeFriend
function allachivevent:onmakefriend(inst)
	local oldAddFollower = inst.components.leader.AddFollower
	function inst.components.leader:AddFollower(follower)
		if self.followers[follower] == nil and follower.components.follower then
			local achiv = inst.components.allachivevent
			--Bunnyman
			if achiv.friendbunny ~= true and follower.prefab == "bunnyman" then
				achiv:CountAchievement(inst, "friendbunny")
			end
			--Merm
			if achiv.friendmerm ~= true and follower.prefab == "merm" then
				achiv:CountAchievement(inst, "friendmerm")
			end
			--Catcoon
			if achiv.friendcat ~= true and follower.prefab == "catcoon" then
				achiv:CountAchievement(inst, "friendcat")
			end
			--RockLobster
			if achiv.friendrocky ~= true and follower.prefab == "rocky" then
				achiv:CountAchievement(inst, "friendrocky")
			end
			--ClockWork
			if achiv.friendclockwork ~= true and follower.prefab == "rook_nightmare" then
				achiv:CountAchievement(inst, "friendclockwork")
			end
			--Mandrake
			if achiv.mandrake ~= true and follower.prefab == "mandrake_active" and not TheWorld.components.worldstate.data.isday then
				achiv:CountAchievement(inst, "mandrake")
			end
			--TallBirb
			if achiv.smallbird ~= true and follower.prefab == "smallbird" then
				achiv:CheckAchievement(inst, "smallbird")
			end
		end
		oldAddFollower(inst.components.leader, follower)
	end
end

--Starving Insane Wet Freeze Overheat
function allachivevent:onpaintask(inst)
	inst:DoPeriodicTask(1, function()
		if self.sanitymaxwell ~= true and inst.components.sanity:GetPenaltyPercent() >= 0.5 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "sanitymaxwell")
		end
		if self.nosanity ~= true and inst.components.sanity:IsInsanityMode() and inst.components.sanity.current < 1 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "nosanity")
		end
		if self.lunacy ~= true and inst.components.sanity:IsLunacyMode() and inst.components.sanity.current >= inst.components.sanity.max and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "lunacy")
		end
		if self.starve ~= true and inst.components.hunger.current <= 0 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "starve")
		end
		if self.icebody ~= true and inst.components.temperature.current <= 0 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "icebody")
		end
		if self.firebody ~= true and inst.components.temperature.current >= 70 and inst.components.health.currenthealth > 0 then
			self:CountAchievement(inst, "firebody")
		end
		if self.moistbody ~= true and inst.components.moisture.moisture == 100 then
			self:CountAchievement(inst, "moistbody")
		end
	end)
end

--Burn Freeze Drown Lightning
function allachivevent:onpainlistener(inst)
	inst:ListenForEvent("onignite", function(inst)
		self:CheckAchievement(inst, "burn")
	end)
	inst:ListenForEvent("freeze", function(inst)
		self:CheckAchievement(inst, "freeze")
	end)
	inst:ListenForEvent("on_washed_ashore", function(inst, data)
		self:CheckAchievement(inst, "drown")
	end)
end

--Killing
function allachivevent:onkilledother(inst)
	inst:ListenForEvent("killed", function(inst, data)
		local victim = data.victim
		if victim then
			-- VILE
			--Butterfly
			if self.killbutterfly ~= true and victim.prefab == "butterfly" then
				self:CountAchievement(inst, "killbutterfly")
			end
			--Bird
			if self.killbird ~= true and (victim.prefab == "crow" or victim.prefab == "robin" or victim.prefab == "robin_winter" or victim.prefab == "canary" or victim.prefab == "puffin") then
				self:CountAchievement(inst, "killbird")
			end
			--Glommer
			if self.killgloomer ~= true and victim.prefab == "glommer" then
				self:CheckAchievement(inst, "killgloomer")
			end
			--Chester
			if self.killchester ~= true and victim.prefab == "chester" then
				self:CheckAchievement(inst, "killchester")
			end
			--Fugu Hutch
			if self.killhutch ~= true and victim.prefab == "hutch" and victim.components.amorphous:GetCurrentForm() == "FUGU" and inst.components.health.currenthealth <= 10  then
				self:CheckAchievement(inst, "killhutch")
			end
			--Chester
			if self.killfriendlyfruitfly ~= true and victim.prefab == "friendlyfruitfly" then
				self:CheckAchievement(inst, "killfriendlyfruitfly")
			end
			--Marotter Den
			if self.killotterhouse ~= true and victim.prefab == "otterden" then
				self:CheckAchievement(inst, "killotterhouse")
			end

			chasni_checkslayachievement(inst, victim)

			-- SOLO
			--Lavae
			if victim.prefab == "lavae" and self.lavae ~= true then
				self:SoloKillAchievement(inst, "lavae", victim)
			end
			--spiderqueen
			if victim.prefab == "spiderqueen" and self.spiderqueen ~= true then
				self:SoloKillAchievement(inst, "spiderqueen", victim)
			end
			--Pengul
			if victim.prefab == "mutated_penguin" and self.pengul ~= true then
				self:SoloKillAchievement(inst, "pengul", victim)
			end
			--Tentapillar
			if victim.prefab == "tentacle_pillar" and self.tentapillar ~= true then
				self:SoloKillAchievement(inst, "tentapillar", victim)
			end
			--Sea Weed
			if victim.prefab == "waterplant" and self.seaweed ~= true then
				self:SoloKillAchievement(inst, "seaweed", victim)
			end
			--Grass Gator
			if victim.prefab == "grassgator" and self.grassgator ~= true then
				self:SoloKillAchievement(inst, "grassgator", victim)
			end
			--Ewecus
			if victim.prefab == "spat" and self.ewecus ~= true then
				self:SoloKillAchievement(inst, "ewecus", victim, true)
			end
			--Ghost
			if victim.prefab == "ghost" and self.ghost ~= true then
				self:SoloKillAchievement(inst, "ghost", victim, true)
			end
			--Gnarwail
			if victim.prefab == "gnarwail" and self.gnarwail ~= true then
				self:SoloKillAchievement(inst, "gnarwail", victim, true)
			end
			--Rockjaw
			if victim.prefab == "shark" and self.rockjaw ~= true then
				self:SoloKillAchievement(inst, "rockjaw", victim, true)
			end
			--Great Depths Worm
			if victim.prefab == "worm_boss" and self.bigworm ~= true then
				self:SoloKillAchievement(inst, "bigworm", victim, true)
			end
			--Deadelgänger
			if victim.prefab == "player_hosted" and self.soloyourself ~= true and victim.hosted_userid and victim.hosted_userid:value() == self.inst.userid then
				self:SoloKillAchievement(inst, "soloyourself", victim, true)
			end
		end
	end)
end

-- On tick
function allachivevent:ontimepass(inst)
	inst:DoPeriodicTask(5, function(inst)
		--Age
		if self.oldage ~= true then
			self.oldageamount = math.ceil(inst.components.age:GetAge() / TUNING.TOTAL_DAY_TIME) - self.agereset + 1
			if self.oldageamount >= ach_lists.oldage.current and self.oldage ~= true then
				self:CheckAchievement(inst,"oldage")
			end
		end
		--LavaeFriend
		if self.friendlylavae ~= true then
			local tooth = inst.components.inventory:FindItem(function(item) return item.prefab == "lavae_tooth" end)
			if tooth and tooth.components.leader:IsBeingFollowedBy("lavae_pet") then
				self:CheckAchievement(inst, "friendlylavae")
			end
		end
		--Music Hutch
		if self.musichutch ~= true then
			local bowl = inst.components.inventory:FindItem(function(item) return item.prefab == "hutch_fishbowl" end)
			local hutch = bowl and TheSim:FindFirstEntityWithTag("hutch") or nil
			if bowl and hutch and hutch.components.amorphous:GetCurrentForm() == "MUSIC" then
				self:CheckAchievement(inst, "musichutch")
			end
		end
		--Snow Chester
		if self.snowchester ~= true then
			local eyebone = inst.components.inventory:FindItem(function(item) return item.prefab == "chester_eyebone" end)
			if eyebone and eyebone.EyeboneState == "SNOW" then
				self:CheckAchievement(inst, "snowchester")
			end
		end
		--Super Star
		if self.starspent ~= true then
			self.starspentamount = inst.components.allachivcoin.starsspent - self.starreset
			if self.starspentamount >= ach_lists.starspent.current then
				self.starspentamount = ach_lists.starspent.current
				self:CheckAchievement(inst,"starspent")
			end
		end
	end)
end

--Craft
function allachivevent:onbuild(inst)
	inst:ListenForEvent("consumeingredients", function(inst)
		self:CountAchievement(inst, "buildmaster")
	end)
	inst:ListenForEvent("builditem", function(inst, data)
		if self.craftnet ~= true and data and ((data.recipe and data.recipe.product == "thulecitebugnet") or (data.item and data.item.prefab == "thulecitebugnet")) then
			self:CheckAchievement(inst, "craftnet")
		end
		if self.iridescentgems ~= true and data and data.recipe and data.recipe.name == "transmute_opalpreciousgem" then
			self:CheckAchievement(inst, "iridescentgems")
		end
		if self.wickerbook ~= true and data and data.recipe then
			self:RemoveListAchievement(inst, "wickerbook", data.recipe.name)
		end
	end)
end

--Tick
function allachivevent:ontick(inst)
	inst:DoPeriodicTask(1, function()
		if not inst:HasTag("playerghost") then
			self:CountAchievement(inst, "pacifist")
		end
	end)
end

--Tank
function allachivevent:onattacked(inst)
	inst:ListenForEvent("attacked", function(inst, data)
		if self.dmgnodmg ~= true then
			self.dmgnodmgamount = 0
		end
		local damage = data and data.damageresolved or 0
		if self.tank ~= true and damage > 0 then
			self.tankamount = math.ceil(self.tankamount + damage)
			if self.tankamount >= ach_lists.tank.current then
				self.tankamount = ach_lists.tank.current
				self:CheckAchievement(inst, "tank")
			end
		end
	end)
end

--Damage
function allachivevent:hitother(inst)
	inst:ListenForEvent("onhitother", function(inst, data)
		-- >>>> use damage instead damageresolved to makesure player did not even try to deal damage
		if self.pacifist ~= true and data.damage and data.damage >= 0 then
			self.pacifistamount = 0
		end

		if chasni_isValidVictim(data.target) then
			local damage = data.damageresolved or 0
			if self.dmgnodmg ~= true and damage >= 0 then
				self.dmgnodmgamount = math.ceil(self.dmgnodmgamount + damage)
				if self.dmgnodmgamount >= ach_lists.dmgnodmg.current then
					self.dmgnodmgamount = ach_lists.dmgnodmg.current
					self:CheckAchievement(inst, "dmgnodmg")
				end
			end
			if self.damagedeal ~= true then
				if damage >= 0 then
					self.damagedealamount = math.ceil(self.damagedealamount + damage)
					if self.damagedealamount >= ach_lists.damagedeal.current then
						self.damagedealamount = ach_lists.damagedeal.current
						self:CheckAchievement(inst, "damagedeal")
					end
				end
			end
		end
	end)
end

function allachivevent:alive(inst)
	inst:DoPeriodicTask(1, function()
		--Live in Cave
		if TheWorld:HasTag("cave") and inst:HasTag("playerghost") ~= true and self.caveage ~= true then
			self:CountAchievement(inst, "caveage")
		end
		--Live in Boat
		if not TheWorld:HasTag("cave") and not inst:HasTag("playerghost") and not inst:IsOnValidGround() and self.waterage ~= true then
			self:CountAchievement(inst, "waterage")
		end
		--Mile Walk in turf
		if inst:HasTag("playerghost") ~= true and self.walkturf ~= true then
			local turf = tostring(TheWorld.Map:GetTileAtPoint(inst.Transform:GetWorldPosition()))
			self:AddListAchievement(inst, "walkturf", turf)
		end
	end)
end

--Do Emotes
function allachivevent:doemote(inst)
	inst:ListenForEvent("emote", function()
		if self.dance ~= true then
			local single = true
			local pos = Vector3(inst.Transform:GetWorldPosition())
			local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 15, {"player"})
			for k,v in pairs(ents) do
				if v ~= inst then
					single = false
				end
			end
			if single == false then
				self:CountAchievement(inst, "dance")
			end
		end
	end)
end

function allachivevent:onequip(inst)
	inst:ListenForEvent("equip", function(inst, data)
		local itemprefab = data.item.prefab
		local giantplantitemprefab = string.sub(itemprefab, -6) == "_waxed" and string.sub(itemprefab, 1, -7) or itemprefab
		self:RemoveListAchievement(inst, "giantplant", giantplantitemprefab)
		self:RemoveListAchievement(inst, "glassmaker", itemprefab)
	end)
	inst:ListenForEvent("equipskinneditem", function(inst, data)
		self:CheckAchievement(inst, "equipingskin")
	end)
end

function allachivevent:onreroll(inst)
	inst:ListenForEvent("ms_playerreroll", function(rolled_inst)
		local _name = self.savefilename
		if _name == nil then
			_name = "unknown"
		end

		local SaveAchieve = {}
		for achname, ach in pairs(ach_lists) do
			SaveAchieve[achname] = self[achname] or false
			if ach.current then
				SaveAchieve[achname.."amount"] = self[achname.."amount"] or 0
			end
			if ach.list then
				SaveAchieve[achname.."list"] = self[achname.."list"] or chasni_copylist(ach_list_lists[achname])
			end
		end

		SaveAchieve["starreset"] = self.starreset or 0
		SaveAchieve["gotinitial"] = self.gotinitial or true
		SaveAchieve["agereset"] = self.agereset or 0
		SaveAchieve["totalstar"] = inst.components.allachivcoin.coinamount + math.ceil(inst.components.allachivcoin.starsspent)
		AchievementData[_name] = SaveAchieve
	end)
end

function allachivevent:populateseasonaltask(inst, force, id)
	local tasklist = chasni_getseasonaltasklists(id, inst.prefab)
	local prevcode = self["task"..id.."code"]
	local prevevent = self["task"..id.."event"]
	local prevfn = self["task"..id.."fn"]
	if force or self["task"..id.."code"] == 0 or self["task"..id.."code"] == nil or tasklist[self["task"..id.."code"]] == nil then
		local newcode = math.random(1,#tasklist)
		self["task"..id.."code"] = newcode
		self["task"..id] = false
		if not (id < 5) then
			self["task"..id.."amount"] = 0
		end
		if prevcode ~= 0 and prevfn and prevevent then
			inst:RemoveEventCallback(prevevent, prevfn)
		end
	end
	self["task"..id.."fn"] = function(inst, data) tasklist[self["task"..id.."code"]].fn(inst, data, id) end
	self["task"..id.."event"] = tasklist[self["task"..id.."code"]].event
	inst:ListenForEvent(self["task"..id.."event"], self["task"..id.."fn"])
end

function allachivevent:populateseasonaltasks(inst, force)
	for i=1, 6 do self:populateseasonaltask(inst, force, i) end
	if force then
		for i=1, 4 do self["taskprize"..i] = false end
	end
end

--Check Reward
function allachivevent:checkseasonaltask()
	local achieved = 0
	for i=1, 6 do
		if self["task"..i] == true then
			achieved = achieved + 1
		end
	end
	return achieved
end

function allachivevent:claimtaskprizes(inst)
	local achieved = self:checkseasonaltask()
	for i=1,4 do
		if achieved < i then
			break
		end
		self:claimtaskprize(inst, i, achieved)
	end
end

function allachivevent:claimtaskprize(inst, id, achieved)
	if not achieved then
		achieved = self:checkseasonaltask()
	end
	if self["taskprize"..id] or achieved < id then
		return false
	end

	self["claimtaskprize"..id](self)
	self["taskprize"..id] = true
	return true
end

function allachivevent:claimtaskprize1()
	local inst = self.inst
	if inst.components.health then
		inst.components.health:DoDelta(50)
	end
	if inst.components.sanity then
		inst.components.sanity:DoDelta(50)
	end
	if inst.components.hunger then
		inst.components.hunger:DoDelta(50)
	end
end

function allachivevent:claimtaskprize3()
	local inst = self.inst
	if _G.NOAWARDS ~= true then
		SpawnPrefab("seffc").entity:SetParent(inst.entity)
		local strinfo = "Claimed Seasonal task prize"
		if _G.NOTIFICATION then
			TheNet:Announce(inst:GetDisplayName().."   "..strinfo)
		end
		inst.components.allachivcoin:coinDoDelta(1)
		inst.components.talker:Say(STRINGS.GUI["br1"]..strinfo..STRINGS.GUI["br2"].."\n"..STRINGS.GUI["obt"].."1"..STRINGS.GUI["points"])
	end
end

function allachivevent:claimtaskprize2()
	local inst = self.inst
	local char = inst.prefab
	if char == "wilson" then
		local gem = weighted_random_choice({ purplegem = 0.2, bluegem = 0.25, redgem = 0.25, greengem = 0.1, yellowgem = 0.1, orangegem = 0.1 })
		chasni_giveItem(inst, gem, 1)
	elseif char == "willow" then
		chasni_giveItem(inst, "willow_ember", 5)
	elseif char == "wendy" then
		if inst.components.ghostlybond then
			local ghostlybond = inst.components.ghostlybond
			ghostlybond:SetBondLevel(ghostlybond.maxbondlevel)
		end
	elseif char == "wolfgang" then
		if inst.components.health then
			inst.components.health:SetPercent(1)
		end
	elseif char == "woodie" then
		local idol = weighted_random_choice({ wereitem_goose = 0.33, wereitem_beaver = 0.33, wereitem_moose = 0.33, leif_idol = 0.01 })
		chasni_giveItem(inst, idol, 1)
	elseif char == "wickerbottom" then
		if inst.components.sanity then
			inst.components.sanity:SetPercent(1)
		end
	elseif char == "wx78" then
		if inst.components.upgrademoduleowner then
			inst.components.upgrademoduleowner:AddCharge(6)
		end
	--elseif char == "wes" then
	--elseif char == "waxwell" then
	elseif char == "wathgrithr" then
		if inst.components.inventory then
			inst.components.inventory:ForEachEquipment(function(item)
				if item.components.armor and item.components.armor:IsDamaged() then
					item.components.armor:SetPercent(1)
				end
			end)
		end
	--elseif char == "webber" then
	elseif char == "winona" then
		if inst.components.inventory then
			local item = inst.components.inventory:FindItem(function(item)
				local recipe = AllRecipes[item.prefab]
				return recipe and not FunctionOrValue(recipe.no_deconstruction, item)
			end)
			if item then
				chasni_DoDisasemble(item, inst)
			end
		end
	elseif char == "wortox" then
		local pt = inst:GetPosition()
		if not TheWorld.Map:IsAboveGroundAtPoint(pt:Get()) then
			pt = FindNearbyLand(pt, 1) or pt
		end
		local offset = FindWalkableOffset(pt, math.random() * TWOPI, 30, 12, true, true, function() return not TheWorld.Map:IsPointNearHole(pt) end)
		if offset ~= nil then
			offset.x = offset.x + pt.x
			offset.z = offset.z + pt.z
			local krampus = SpawnPrefab("krampus")
			if krampus ~= nil then
				krampus.Physics:Teleport(offset:Get())
				krampus:FacePoint(pt)
				krampus.spawnedforplayer = inst
				krampus:ListenForEvent("onremove", function() krampus.spawnedforplayer = nil end, inst)
				if krampus.components.combat then
					krampus.components.combat:SetTarget(inst)
				end
				krampus.bonusxp = 6.66
			end
		end
	elseif char == "wormwood" then
		local pt = inst:GetPosition()
		local cropcount = math.random(1, 5)
		local num_fails = 0
		local positions = {}
		for k = 1, cropcount do
			local theta = math.random() * 2 * PI
			local radius = 5
			local result_offset = FindValidPositionByFan(theta, radius, 8, function(offset)
				local pos = pt + offset
				return #TheSim:FindEntities(pos.x, 0, pos.z, 1, nil, { "INLIMBO", "FX" }) <= 0 and TheWorld.Map:IsPassableAtPoint(pos:Get()) and TheWorld.Map:IsDeployPointClear(pos, nil, 1)
			end)
			if result_offset then table.insert(positions, {x = pt.x + result_offset.x, z = pt.z + result_offset.z}) else num_fails = num_fails + 1 end
		end

		if num_fails >= cropcount then return end

		inst:StartThread(function()
			for i, pos in ipairs(positions) do
				local crop = chasni_spawnprefab("farm_plant_randomseed", pos.x, 0, pos.z)
				if crop.components.growable then
					crop.magic_growth_delay = 0.5
					crop.components.growable:DoMagicGrowth()
				end
				Sleep(0.33)
			end
		end)
	elseif char == "warly" then
		if inst.components.hunger then
			inst.components.hunger:SetPercent(1)
		end
	elseif char == "wurt" then
		local resources = fishlist[math.random(#fishlist)]
		chasni_giveItem(inst, resources, 1)
	elseif char == "walter" then
		local resources = weighted_random_choice({ meat_dried = 0.33, smallmeat_dried = 0.33, monstermeat_dried = 0.33, humanmeat_dried = 0.01 })
		chasni_giveItem(inst, resources, 2)
	--elseif char == "wanda" then
	--elseif char == "wonkey" then
	else
		inst.components.levelsystem:xpDoDelta(50, inst, true)
	end
end

function allachivevent:claimtaskprize4()
	local inst = self.inst
	inst.components.levelsystem:xpDoDelta(200, inst, true)
end

--Init
function allachivevent:Init(inst)
	inst:DoTaskInTime(.1, function()
		self:intogamefn(inst)
		self:oneatlistener(inst)
		self:ontick(inst)
		self:onmovetask(inst)
		self:onkilled(inst)
		self:onkilledother(inst)
		self:onpainlistener(inst)
		self:onmakefriend(inst)
		self:onworklistener(inst)
		self:alive(inst)
		self:respawn(inst)
		self:healthchange(inst)
		self:ontimepass(inst)
		self:onbuild(inst)
		self:onattacked(inst)
		self:hitother(inst)
		self:fullstatcheck(inst)
		self:onpaintask(inst)
		self:allget(inst)
		self:doemote(inst)
		self:onreroll(inst)
		self:onequip(inst)
		self:populateseasonaltasks(inst, false)
	end)
end

function allachivevent:checkAll()
	for i, v in ipairs(AllPlayers) do
		czdb("checking", v.prefab)
		for achname, ach in pairs(ach_lists) do
			if v.components.allachivevent[achname] ~= true then
				czdb(v.prefab.." missing achievement", achname)
				break
			end
		end
	end
end

function allachivevent:grantAll()
	for achname, ach in pairs(ach_lists) do
		self[achname] = true
	end
	self.complete = false
end

function allachivevent:iswhatnotcomplete()
	for achname, ach in pairs(ach_lists) do
		if self[achname] ~= true and (achname ~= "complete" or string.sub(achname, 1, 4) == "task") then
			return achname
		end
	end
	return "TADA"
end

function allachivevent:iscomplete()
	for achname, ach in pairs(ach_lists) do
		if self[achname] ~= true and (achname ~= "complete" or string.sub(achname, 1, 4) == "task") then
			return false
		end
	end
	return true
end

--All Star
function allachivevent:allget(inst)
	if self.complete ~= true then
		inst:DoPeriodicTask(1, function()
			if self.complete ~= true and self:iscomplete() then
				self.complete = true
				inst:DoTaskInTime(2.5, function()
					self:seffc(inst, "complete")
					inst:DoTaskInTime(.3, function()
						inst.sg:GoToState("mime")
						if not inst.components.locomotor.wantstomoveforward then inst.sg:AddStateTag("busy") end
						for i=1, 25 do
							inst:DoTaskInTime(i/25*3, function()
								local pos = Vector3(inst.Transform:GetWorldPosition())
								SpawnPrefab("explode_firecrackers").Transform:SetPosition(pos.x+math.random(-3,3), pos.y, pos.z+math.random(-3,3))
							end)
						end
					end)
					if self.completeamount < _G.PLAYS_CONFIG then
						for achname, ach in pairs(ach_lists) do
							self[achname] = false
							if ach.current and (achname ~= "complete" or string.sub(achname, 1, 4) == "task") then
								self[achname.."amount"] = 0
							end
							if ach.list then
								self[achname.."list"] = chasni_copylist(ach_list_lists[achname])
							end
						end

						self.oldageamount = 1
						self.completeamount = self.completeamount + 1

						self.starreset = inst.components.allachivcoin.starsspent
						self.agereset = math.ceil(inst.components.age:GetAge() / TUNING.TOTAL_DAY_TIME)
						self:intogamefn(inst)
					end
				end)
			end
		end)
	end
end

return allachivevent