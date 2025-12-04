-- CC : add new prepared foods >> [Reward] expertwx4
local new_foods = require("prefabs/warly/warly_fooddef")
local spiced_new_foods = require("prefabs/warly/warly_spicedfooddef")

for k, v in pairs(new_foods) do
    v.name = k
    v.weight = v.weight or 1
    v.priority = v.priority or 0

    v.cookbook_category = "mod"
end

--- ADD COOKER RECIPES FOR NEW COOKPOT
local foods = require("preparedfoods")
for k,recipe in pairs (foods) do
    AddCookerRecipe("chasni_portablegriller", recipe)
end
local portable_foods = require("preparedfoods_warly")
for k,recipe in pairs (portable_foods) do
    AddCookerRecipe("chasni_portablegriller", recipe)
end
local nonfoods = require("preparednonfoods")
for k, recipe in pairs(nonfoods) do
    AddCookerRecipe("chasni_portablegriller", recipe)
end

for k,recipe in pairs (new_foods) do
    AddCookerRecipe("chasni_portablegriller", recipe, true)
end

--- ADD NEW SPICER TYPES FOR NEW FOOD
for k,recipe in pairs (spiced_new_foods) do
    AddCookerRecipe("portablespicer", recipe, true)
end

--- POST INITS!
