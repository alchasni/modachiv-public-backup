-- CC : add new prefabs basefan >> [Reward] expertwinona1
RemapSoundEvent("dontstarve/characters/wagstaff/thumper/hit", "hamletcharactersound/characters/wagstaff/thumper/hit")
RemapSoundEvent("dontstarve/characters/wagstaff/thumper/place", "hamletcharactersound/characters/wagstaff/thumper/place")
RemapSoundEvent("dontstarve/characters/wagstaff/thumper/reset", "hamletcharactersound/characters/wagstaff/thumper/reset")
RemapSoundEvent("dontstarve/characters/wagstaff/thumper/steam", "hamletcharactersound/characters/wagstaff/thumper/steam")
RemapSoundEvent("dontstarve/characters/wagstaff/thumper/thump", "hamletcharactersound/characters/wagstaff/thumper/thump")
RemapSoundEvent("dontstarve/characters/wagstaff/telebrella/beep", "hamletcharactersound/characters/wagstaff/telebrella/teleumbrella_beep")

local function WinonaExpertAddRecipe(name, ingredient, config, ingredient_count, newingredient)
    local ingredient1 = Ingredient(ingredient, ingredient_count or 1)
    if newingredient then
        ingredient1 = Ingredient(ingredient, ingredient_count or 1, "images/inventoryimages/"..newingredient..".xml", nil, newingredient..".tex")
    end
    local ingredients = {ingredient1, Ingredient("sewing_tape", 2), Ingredient("transistor", 2),Ingredient("gears", 2)}
    config["builder_tag"] = "expertwinona1"
    AddRecipe2(name, ingredients, TECH.NONE, config, { "REWARD" })
end

-- BASEFAN
AddMinimapAtlas("images/minimap/basefan.xml")
WinonaExpertAddRecipe("chasni_basefan", "minifan", { placer = "chasni_basefan_placer", atlas = "images/prefabs/basefan.xml", image = "basefan.tex" })
if _G.TheNet:GetIsMasterSimulation() then
    local easing = _G.require("easing")

    TUNING.HYDRO_BONUS_COOL_RATE = 1

    AddComponentPostInit("moisture", function(Moisture, inst)
        function Moisture:GetDryingRate(moisturerate)
            local rate

            if (moisturerate or self:GetMoistureRate()) > 0 then
                rate = 0
            else
                local heaterPower = self.inst.components.temperature and math.clamp(self.inst.components.temperature.externalheaterpower, 0, 1) or 0

                rate = self.baseDryingRate
                        + easing.linear(heaterPower, self.minPlayerTempDrying, self:GetSegs() < 3 and 2 or 5, 1)
                        + easing.linear(TheWorld.state.temperature, self.minDryingRate, self.maxDryingRate, self.optimalDryingTemp)
                        + easing.inExpo(self:GetMoisture(), 0, 1, self.maxmoisture)
            end

            local x, y, z = self.inst.Transform:GetWorldPosition()

            local ents = TheSim:FindEntities(x, y, z, 15, {"blows_air"})
            local fanNearby = (#ents > 0)

            if fanNearby then
                rate = rate + TUNING.HYDRO_BONUS_COOL_RATE
            end

            return math.clamp(rate, 0, self.maxDryingRate + self.maxPlayerTempDrying)
        end
    end)
end

-- SPRINKLER
TUNING.SPRINKLER_EXTINGUISH_HEAT_PERCENT = -1
TUNING.SPRINKLER_TEMP_REDUCTION = 1
TUNING.SPRINKLER_PROTECTION_TIME = 120
TUNING.SPRINKLER_PROTECTION_DIST = 2.25
TUNING.SPRINKLER_RANGE = 10
TUNING.SPRINKLER_MAX_FUEL_TIME = 10
TUNING.SPRINKLER_FUEL_BONUS_MULTIPLIER = 10
AddMinimapAtlas("images/inventoryimages/sprinkler.xml")
WinonaExpertAddRecipe("chasni_sprinkler", "wateringcan",   {placer = "chasni_sprinkler_placer", min_spacing =1, atlas = "images/inventoryimages/sprinkler.xml", image = "sprinkler.tex"})

-- CITY_LAMP
WinonaExpertAddRecipe("chasni_city_lamp", "lantern",   {placer = "chasni_city_lamp_placer", min_spacing =1, atlas = "images/prefabs/city_lamp.xml", image = "city_lamp.tex"})

-- PUGALISK_TRAPDOOR
WinonaExpertAddRecipe("chasni_pugalisk_trapdoor", "shovel",   {placer = "chasni_pugalisk_trapdoor_placer", atlas = "images/inventoryimages/pugalisk_trapdoor.xml", image = "pugalisk_trapdoor.tex"})

-- MATERIALMAKER
WinonaExpertAddRecipe("ropemaker", "rope",   {placer = "materialmaker_placer", atlas = "images/inventoryimages/icemaker.xml", image = "icemaker.tex"})
WinonaExpertAddRecipe("boardsmaker", "boards",   {placer = "materialmaker_placer", atlas = "images/inventoryimages/icemaker.xml", image = "icemaker.tex"})
WinonaExpertAddRecipe("cutstonemaker", "cutstone",   {placer = "materialmaker_placer", atlas = "images/inventoryimages/icemaker.xml", image = "icemaker.tex"})
WinonaExpertAddRecipe("gemmaker", "opalpreciousgem",   {placer = "materialmaker_placer", atlas = "images/inventoryimages/icemaker.xml", image = "icemaker.tex"})

-- TELEBRELLA
WinonaExpertAddRecipe("chasni_telipad", "telestaff",   {placer = "chasni_telipad_placer", atlas = "images/inventoryimages/telipad.xml", image = "telipad.tex"})
WinonaExpertAddRecipe("chasni_telebrella", "grass_umbrella",   {atlas = "images/inventoryimages/telebrella.xml", image = "telebrella.tex"})
AddMinimapAtlas("images/inventoryimages/telipad.xml")
AddStategraphState("wilson", State {
    name = "telebrella",
    tags = { "busy", "pausepredict", "transform", "nomorph" },
    onenter = function(inst)
        inst.telbrellalight = GLOBAL.SpawnPrefab("telebrella_glow")
        if inst.telbrellalight then
            local x,y,z = inst.Transform:GetWorldPosition()
            inst.telbrellalight.Transform:SetPosition(x,y,z)
        end
        inst.components.playercontroller:Enable(false)
        inst.AnimState:PlayAnimation("teleport_out")
    end,
    onexit = function(inst)
        inst.components.playercontroller:Enable(true)
    end,
    timeline =
    {
        TimeEvent(13 * FRAMES, function(inst)
            inst.SoundEmitter:PlaySound("dontstarve/rain/thunder_close")
        end),
    },
    events = {
        EventHandler("animover", function(inst)
            if inst.AnimState:AnimDone() then
                inst.sg:GoToState("telebrella_finish")
            end
        end),
    },
})
AddStategraphState("wilson", State {
    name = "telebrella_finish",
    tags = { "busy", "pausepredict", "transform", "nomorph" },
    onenter = function(inst)
        if not inst.telbrellalight then
            inst.telbrellalight = SpawnPrefab("telebrella_glow")
            if inst.telbrellalight then
                local x,y,z = inst.Transform:GetWorldPosition()
                inst.telbrellalight.Transform:SetPosition(x,y,z)
            end
        end
        inst.components.playercontroller:Enable(false)
        inst.AnimState:PlayAnimation("teleport_finish")
    end,
    onexit = function(inst)
        inst.components.playercontroller:Enable(true)
    end,
    timeline = {},
    events = {
        EventHandler("animover", function(inst)
            inst:SnapCamera()
            inst:PerformBufferedAction()
            inst.sg:GoToState("telebrella_pst")
        end),
    },
})
AddStategraphState("wilson", State {
    name = "telebrella_pst",
    tags = { "busy", "pausepredict", "transform", "nomorph" },
    onenter = function(inst)
        inst:SnapCamera()
        inst:PerformBufferedAction()
        inst.AnimState:PlayAnimation("teleport_in")
    end,
    timeline = { TimeEvent(10 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("hamletcharactersound/characters/wagstaff/telebrella/telebrella_end") end), },
    events =
    {
        EventHandler("animover", function(inst)
            if inst.AnimState:AnimDone() then
                inst.sg:GoToState("idle")
            end
        end),
    },
    onexit = function(inst) inst.components.playercontroller:Enable(true) end,
})
AddStategraphPostInit("wilson", function(inst)
    local _castspell_actionhandler = inst.actionhandlers[ACTIONS.CASTSPELL].deststate
    inst.actionhandlers[ACTIONS.CASTSPELL].deststate = function(inst, action, ...)
        return action.invobject
                and ((action.invobject:HasTag("telebrella") and "telebrella")
                or _castspell_actionhandler(inst, action, ...)
        )
    end
end)
AddPlayerPostInit(function(inst)
    inst.AnimState:AddOverrideBuild("player_wagstaff")
end)

-- THUMPER
AddMinimapAtlas("images/inventoryimages/thumper.xml")
WinonaExpertAddRecipe("chasni_thumper", "hammer",   {placer = "chasni_thumper_placer", atlas = "images/inventoryimages/thumper.xml", image = "thumper.tex"})

-- SMELTER
AddMinimapAtlas("images/inventoryimages/smelter.xml")
--WinonaExpertAddRecipe("chasni_smelter", "portablecookpot_item",   {placer = "chasni_smelter_placer", atlas = "images/inventoryimages/smelter.xml", image = "smelter.tex"})
local old_cook_fn = ACTIONS.COOK.fn
ACTIONS.COOK.fn = function(act)
    if act.target.components.melter then
        if act.target.components.melter:IsCooking() then
            return true
        end
        local container = act.target.components.container
        if not container:IsOpenedBy(act.doer) and not container:CanOpen() then
            return false, "INUSE"
        elseif not act.target.components.melter:CanCook() then
            return false
        end
        act.target.components.melter:StartCooking()
        return true
    end
    return old_cook_fn(act)
end

local function OnUpdateFade(inst)
    if inst:HasTag("winona_blessed") then
        chasni_spawnprefab("cane_victorian_fx", 0, 0, 0, 0.5, 0.5, 0.5, inst.entity, 0.5)
    end    
end
local function smelterable_postinit(inst)
    inst:AddTag("chasni_smelterable")
    if TheWorld.ismastersim then
        if inst.components.equippable then
            local old_onequip = inst.components.equippable.onequipfn
            inst.components.equippable:SetOnEquip(function(inst, owner, from_ground)
                old_onequip(inst, owner, from_ground)

                if inst._blessedtrailtask == nil then
                    inst._blessedtrailtask = inst:DoPeriodicTask(1, OnUpdateFade)
                end
            end)

            local old_onunequip = inst.components.equippable.onunequipfn
            inst.components.equippable:SetOnUnequip(function(inst, owner)
                old_onunequip(inst, owner)

                if inst._blessedtrailtask then
                    inst._blessedtrailtask:Cancel()
                    inst._blessedtrailtask = nil
                end
            end)
        end
    end
end
local smelterable_item = {
    "nightsword", "pocketwatch_weapon", "glasscutter", "ruins_bat",
    "hambat", "tentaclespike", "shieldofterror", "whip", "trident", 
    "fence_rotator", "spear_wathgrithr", "spear", "batbat",

    "armorwood", "armorgrass", "armor_sanity", "armormarble", 
    "armorruins", "armordragonfly", "hivehat",

    "skeletonhat", "footballhat", "wathgrithrhat",
}

for _, v in ipairs(smelterable_item) do
    AddPrefabPostInit(v, smelterable_postinit)
end

-- PROPELOMATIC
AddMinimapAtlas("images/inventoryimages/propelomatic.xml")
WinonaExpertAddRecipe("propelomatic", "horn",   {placer = "propelomatic_placer", atlas = "images/inventoryimages/propelomatic.xml", image = "propelomatic.tex"})

-- CHRONOFLUX
WinonaExpertAddRecipe("chronoflux", "thulecite",   {placer = "chronoflux_placer", atlas = "images/inventoryimages/chronoflux.xml", image = "chronoflux.tex"}, 99)

-- ACCOMPLISHRINE
WinonaExpertAddRecipe("accomplishrine", "goldnugget",   {placer = "accomplishrine_placer", atlas = "images/inventoryimages/accomplishrine.xml", image = "accomplishrine.tex"}, 50)

-- CRAFTERCHEST
AddMinimapAtlas("images/inventoryimages/corkchest.xml")
local function CanBuild()
    if TheWorld and TheWorld.components.crafterchestregistry and TheWorld.components.crafterchestregistry:Exist() then
        return false
    end
    return true
end
WinonaExpertAddRecipe("crafterchest", "boards",   {placer = "crafterchest_placer", min_spacing =1, atlas = "images/inventoryimages/corkchest.xml", image = "corkchest.tex", testfn = CanBuild}, 1)
AddComponentPostInit("inventory", function(self)
    function self:RegisterCrafterChest(chest)
        if chest:IsValid() then
            if self.crafterchest == nil then
                self.crafterchest = {}
            end
            self.crafterchest[chest] = true
        end
    end
    function self:UnregisterCrafterChest(chest)
        if self.crafterchest and chest then
            self.crafterchest[chest] = nil
        end
    end
end)
AddClassPostConstruct("components/inventory_replica", function(inst)
    function inst:RegisterCrafterChest(chest)
        if chest:IsValid() then
            if self.crafterchest == nil then
                self.crafterchest = {}
            end
            self.crafterchest[chest] = true
        end
    end
    function inst:UnregisterCrafterChest(chest)
        if self.crafterchest and chest then
            self.crafterchest[chest] = nil
        end
    end
end)

-- CHASNI_WINONA_BATTERY
AddRecipe2("chasni_winona_battery", {Ingredient("sewing_tape", 1), Ingredient("transistor", 1),Ingredient("gears", 1)}, TECH.NONE, {builder_tag = "expertwinona1", atlas = "images/inventoryimages/chasni_winona_battery_full.xml", image = "chasni_winona_battery_full.tex"}, { "REWARD" })

--------------------------------------------------------------------------
--[[ EXPERTWINONA2 ]]
--------------------------------------------------------------------------

-- CC : double stats restoration >> expertwinona2 || chasni_banner_xp
AddComponentPostInit("health", function(Health)
    local OldDoDelta = Health.DoDelta
    Health.DoDelta = function(self, amount, ...)
        if self.inst:HasDebuff("chasni_banner_moon_buff") and amount > 0 then
            local mult = self.inst.components.allachivcoin and self.inst.components.allachivcoin.expertwinona2 and 1 or 0.2
            amount = amount + (amount * mult)
        end
        return OldDoDelta(self, amount, ...)
    end
end)
AddComponentPostInit("sanity", function(Sanity)
    local OldDoDelta = Sanity.DoDelta
    Sanity.DoDelta = function(self, delta, ...)
        if self.inst:HasDebuff("chasni_banner_moon_buff") and delta > 0 then
            local mult = self.inst.components.allachivcoin and self.inst.components.allachivcoin.expertwinona2 and 1 or 0.2
            delta = delta + (delta * mult)
        end
        return OldDoDelta(self, delta, ...)
    end
end)
AddComponentPostInit("hunger", function(Hunger)
    local OldDoDelta = Hunger.DoDelta
    Hunger.DoDelta = function(self, delta, ...)
        if self.inst:HasDebuff("chasni_banner_moon_buff") and delta > 0 then
            local mult = self.inst.components.allachivcoin and self.inst.components.allachivcoin.expertwinona2 and 1 or 0.2
            delta = delta + (delta * mult)
        end
        return OldDoDelta(self, delta, ...)
    end
end)
