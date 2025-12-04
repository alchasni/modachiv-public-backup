require "constants/perkdata"
require "constants/leveldata"

-- PERK
for _, perk in pairs(perk_lists) do
	AddModRPCHandler("DSTAchievement", perk.name, function(player)
		local coin = player.components.allachivcoin
		if perk.custom then
			coin[perk.custom](coin, player)
		elseif perk.multi then
			coin:pickperk1(player, perk.name)
		elseif perk.expert then
			coin:pickperk4(player, perk.name, perk.expert)
		elseif perk.global then
			coin:pickperk5(player, perk.name)
		elseif perk.single then
			coin:pickperk2(player, perk.name)
		else
			coin:pickperk3(player, perk.name)
		end
	end)
end

-- Reset perk
AddModRPCHandler("AchievementUI", "removecoin", function(player)
	player.components.allachivcoin:removecoin(player, false)
end)

-- LEVEL
for _, lvl in pairs(level_lists) do
	AddModRPCHandler("ChasniLevelRPC", lvl.name, function(player)
		local level = player.components.levelsystem
		if lvl.custom then
			level[lvl.custom](level, player)
		else
			level:pickattribute(player, lvl.name)
		end
		player:PushEvent("chasni_attributechange")
	end)
	AddModRPCHandler("ChasniLevelRPC", lvl.name.."10", function(player)
		local level = player.components.levelsystem
		for i=1, 10 do
			local picked = false
			if lvl.custom then
				picked = level[lvl.custom](level, player)
			else
				picked = level:pickattribute(player, lvl.name)
			end
			if not picked then break end
		end
		player:PushEvent("chasni_attributechange")
	end)
	AddModRPCHandler("ChasniLevelRPC", lvl.name.."max", function(player)
		local level = player.components.levelsystem
		local picked = true
		while(picked) do
			if lvl.custom then
				picked = level[lvl.custom](level, player)
			else
				picked = level:pickattribute(player, lvl.name)
			end
		end
		player:PushEvent("chasni_attributechange")
	end)
end

-- Reset level
AddModRPCHandler("AchievementUI", "removeattribute", function(player)
	player.components.levelsystem:removeattributepoints(player, false)
	player:PushEvent("chasni_attributechange")
end)

-- Taskclaimtaskprizes
AddModRPCHandler("AchievementUI", "claimtaskprizes", function(player)
	player.components.allachivevent:claimtaskprizes(player)
end)

AddModRPCHandler("AchievementUI", "claimtaskprize", function(player, id)
	player.components.allachivevent:claimtaskprize(player, id)
end)

-- UI ZOOM and Placement
AddModRPCHandler("AchievementUI", "saveZoomlevel", function(player, zoomlevel)
	player.components.levelsystem:saveZoomLevel(player, zoomlevel)
end)
AddModRPCHandler("AchievementUI", "saveMainHudType", function(player)
	player.components.levelsystem:saveMainHudType(player)
end)

AddModRPCHandler("AchievementUI", "refreshSeasonalTask", function(player)
	player.components.allachivevent:populateseasonaltasks(player, true)
end)

AddModRPCHandler("AchievementUI", "saveWidgetXPos", function(player, xpos)
	player.components.levelsystem:savewidgetXPos(player, xpos)
end)

AddModRPCHandler("AchievementUI", "movetrinketslot", function(player)
	local trinketslot = player and player.components.trinketowner and player.components.trinketowner:GetTrinketSlot()
	if trinketslot and trinketslot.components.container then
		trinketslot.components.container:Close(player)
		trinketslot.components.container:Open(player)
	end
end)

-- After Force refresh ui (eating white jellybeans)
AddModRPCHandler("AchievementUI", "donerefreshui", function(player)
	player:RemoveTag("chasni_forcerefreshui")
end)
