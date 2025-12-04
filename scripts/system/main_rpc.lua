require "constants/perkdata"
require "constants/leveldata"

-- CC : force refresh crafting when closing crafterchest  >> [Reward] expertwinona1 | crafterchest
AddClientModRPCHandler("CrafterChest", "RefreshCrafting", function(player)
	player = player or ThePlayer
	if player then
		ThePlayer:PushEvent("refreshcrafting")
	end
end)
