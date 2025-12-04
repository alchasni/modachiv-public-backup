-- CC : add new additional effect for old wx chip >> [Reward] expertwx2
local moduleprefab = {
    "wx78module_movespeed", "wx78module_movespeed2",
    "wx78module_music", -- "wx78module_bee", >>>> defined later
    "wx78module_cold", -- "wx78module_heat", >>>> defined later
    "wx78module_taser", -- "wx78module_light", "wx78module_nightvision", >>>> defined later
}

local function addchipcounterpostinit(inst)
    if TheWorld.ismastersim then
        if inst.components.upgrademodule then
            local old_onactivatedfn = inst.components.upgrademodule.onactivatedfn
            inst.components.upgrademodule.onactivatedfn = function(inst_, wx, ...)
                wx["chasni_module_counter_"..inst_.prefab] = (wx["chasni_module_counter_"..inst_.prefab] or 0) + 1
                if old_onactivatedfn then
                    return old_onactivatedfn(inst_, wx)
                end
            end

            local old_ondeactivatedfn = inst.components.upgrademodule.ondeactivatedfn
            inst.components.upgrademodule.ondeactivatedfn = function(inst_, wx, ...)
                wx["chasni_module_counter_"..inst_.prefab] = math.max(0, wx["chasni_module_counter_"..inst_.prefab] - 1)
                if old_ondeactivatedfn then
                    return old_ondeactivatedfn(inst_, wx)
                end
            end
        end
    end
end

for _, v in ipairs(moduleprefab) do
    AddPrefabPostInit(v, addchipcounterpostinit)
end
-- INDIVIDUAL_CHIP_EFFECT
local WX_ASSIST_RANGE = 10
-- wx78module_bee
local BEE_LEVEL_MULT = 0.01
local function bee_tick(wx)
    if wx.components.allachivcoin and wx.components.allachivcoin.expertwx2 then
        if wx.components.levelsystem and wx.chasni_module_counter_wx78module_bee and wx.chasni_module_counter_wx78module_bee > 0 then
            local x, y, z = wx.Transform:GetWorldPosition()
            local players = FindPlayersInRange(x, y, z, WX_ASSIST_RANGE)
            local delta = wx.components.levelsystem.level * BEE_LEVEL_MULT * wx.chasni_module_counter_wx78module_bee
            for _, player in ipairs(players) do
                if player and player.components.health and not player:HasTag("playerghost") then
                    player.components.health:DoDelta(delta, false, wx, true)
                end
            end
        end
    end
end
AddPrefabPostInit("wx78module_bee", function(inst)
    if TheWorld.ismastersim and inst.components.upgrademodule then
        local old_onactivatedfn = inst.components.upgrademodule.onactivatedfn
        inst.components.upgrademodule.onactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_bee = (wx.chasni_module_counter_wx78module_bee or 0) + 1
            if wx.chasni_module_counter_wx78module_bee == 1 then
                if wx._chasni_bee_regentask then
                    wx._chasni_bee_regentask:Cancel()
                end
                wx._chasni_bee_regentask = wx:DoPeriodicTask(TUNING.WX78_BEE_TICKPERIOD, bee_tick)
            end
            if old_onactivatedfn then
                return old_onactivatedfn(inst_, wx, ...)
            end
        end

        local old_ondeactivatedfn = inst.components.upgrademodule.ondeactivatedfn
        inst.components.upgrademodule.ondeactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_bee = math.max(0, wx.chasni_module_counter_wx78module_bee - 1)
            if wx.chasni_module_counter_wx78module_bee == 0 then
                if wx._chasni_bee_regentask then
                    wx._chasni_bee_regentask:Cancel()
                    wx._chasni_bee_regentask = nil
                end
            end
            if old_ondeactivatedfn then
                return old_ondeactivatedfn(inst_, wx)
            end
        end
    end
end)
-- wx78module_music
local MUSIC_CHANCE = 0.2
local MUSIC_LEVEL_MULT = 0.01
AddPrefabPostInit("wx78", function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("onattackother", function(inst_, data)
            if inst_.components.allachivcoin and inst_.components.allachivcoin.expertwx2 then
                if inst_.chasni_module_counter_wx78module_music and inst_.chasni_module_counter_wx78module_music > 0 then
                    if data.target and math.random() <= MUSIC_CHANCE then
                        inst_.SoundEmitter:PlaySound("hookline_2/common/shells/sea_sound_"..math.random(1, 3).."_LP")
                        inst_.SoundEmitter:PlaySoundWithParams("hookline_2/common/shells/sea_sound_1_LP", {intensity= 1})
                        if data.target.sg then
                            data.target.sg:GoToState("hit")
                            chasni_spawnprefab("chasni_music_fx", 0,0,0,1,1,1, data.target.entity)
                            chasni_spawnprefab("wx78_musicbox_fx", 0,0,0,1,1,1, data.target.entity)
                        end

                        local x, y, z = inst_.Transform:GetWorldPosition()
                        local players = FindPlayersInRange(x, y, z, WX_ASSIST_RANGE)
                        local delta = inst_.components.levelsystem.level * MUSIC_LEVEL_MULT * inst_.chasni_module_counter_wx78module_music
                        for _, player in ipairs(players) do
                            if player and player.components.sanity and not player:HasTag("playerghost") then
                                player.components.sanity:DoDelta(delta)
                                chasni_spawnprefab("chasni_music_fx", 0,0,0,1,1,1, player.entity)
                                chasni_spawnprefab("wx78_musicbox_fx", 0,0,0,1,1,1, player.entity)
                            end
                        end
                    end
                end
            end
        end)
    end
end)
-- wx78module_movespeed wx78module_movespeed2
local MOVESPEED_CHARGE_REDUCTION_MULT = 0.08
local CHARGEREGEN_TIMERNAME = "chargeregenupdate"
AddComponentPostInit("timer", function(self)
    local _StartTimer = self.StartTimer
    self.StartTimer = function(_self, name, time, ...)
        local inst = _self.inst
        if inst and inst.prefab == "wx78" and name == CHARGEREGEN_TIMERNAME and inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 then
            local speedmodulecount = (inst.chasni_module_counter_wx78module_movespeed or 0) + (inst.chasni_module_counter_wx78module_movespeed2 or 0)
            if speedmodulecount > 0 then
                local timereduction = math.min(1, speedmodulecount * MOVESPEED_CHARGE_REDUCTION_MULT)
                time = time - (timereduction * time)
            end
        end
        return _StartTimer(_self, name, time, ...)
    end
end)
-- wx78module_heat wx78module_cold
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("freeze", function(inst_)
            if inst_.components.freezable then
                local x, y, z = inst_.Transform:GetWorldPosition()
                local players = FindPlayersInRange(x, y, z, WX_ASSIST_RANGE)
                for _, player in ipairs(players) do
                    if player and player.components.allachivcoin and player.components.allachivcoin.expertwx2 then
                        if player.chasni_module_counter_wx78module_heat and player.chasni_module_counter_wx78module_heat > 0 then
                            if inst_.components.freezable:IsFrozen() then
                                inst_:DoTaskInTime(0.5, function(inst__)
                                    inst__.components.freezable:Unfreeze()
                                end)
                            end
                            break
                        end
                    end
                end
            end
        end)

        inst:ListenForEvent("onignite", function(inst_)
            if inst_.components.burnable then
                local x, y, z = inst_.Transform:GetWorldPosition()
                local players = FindPlayersInRange(x, y, z, WX_ASSIST_RANGE)
                for _, player in ipairs(players) do
                    if player and player.components.allachivcoin and player.components.allachivcoin.expertwx2 then
                        if player.chasni_module_counter_wx78module_cold and player.chasni_module_counter_wx78module_cold > 0 then
                            if inst_.components.burnable:IsBurning() then
                                inst_:DoTaskInTime(0.5, function(inst__)
                                    inst__.components.burnable:Extinguish()
                                end)
                            end
                            break
                        end
                    end
                end
            end
        end)
    end
end)
-- wx78module_cold
local COLD_LEVEL_MULT = 0.001
AddPrefabPostInit("wx78", function(inst)
    if TheWorld.ismastersim then
        if inst.components.preserver then
            local old_perish_rate_multiplier = inst.components.preserver.perish_rate_multiplier
            inst.components.preserver:SetPerishRateMultiplier(function(inst_, ...)
                if inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 then
                    if inst.chasni_module_counter_wx78module_cold and inst.chasni_module_counter_wx78module_cold > 0 and inst._temperature_modulelean < 0 then
                        return TUNING.WX78_PERISH_COLDRATE - (inst_.components.levelsystem.level * COLD_LEVEL_MULT * inst_.chasni_module_counter_wx78module_cold)
                    end
                end
                if old_perish_rate_multiplier then
                    return old_perish_rate_multiplier(inst_, ...)
                end
            end)
        end
    end
end)
-- wx78module_heat
local HEAT_LEVEL_MULT = 0.001
local function applyheatmodule(inst)
    if inst.components.combat then
        inst.components.combat.externaldamagemultipliers:RemoveModifier("chasni_wx78module_heat_expertwx2")
        if inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 then
            if inst.chasni_module_counter_wx78module_heat > 0 then
                local dmg = inst.components.levelsystem.level * HEAT_LEVEL_MULT * inst.chasni_module_counter_wx78module_heat
                inst.components.combat.externaldamagemultipliers:SetModifier("chasni_wx78module_heat_expertwx2", 1 + dmg)
            end
        end
    end
end
AddPrefabPostInit("wx78module_heat", function(inst)
    if TheWorld.ismastersim and inst.components.upgrademodule then
        local old_onactivatedfn = inst.components.upgrademodule.onactivatedfn
        inst.components.upgrademodule.onactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_heat = (wx.chasni_module_counter_wx78module_heat or 0) + 1
            applyheatmodule(wx)
            if wx.chasni_module_counter_wx78module_heat == 1 then
                wx:ListenForEvent("chasni_levelup", applyheatmodule)
            end

            if old_onactivatedfn then
                return old_onactivatedfn(inst_, wx, ...)
            end
        end

        local old_ondeactivatedfn = inst.components.upgrademodule.ondeactivatedfn
        inst.components.upgrademodule.ondeactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_heat = math.max(0, wx.chasni_module_counter_wx78module_heat - 1)
            applyheatmodule(wx)
            if wx.chasni_module_counter_wx78module_heat == 0 then
                wx:RemoveEventCallback("chasni_levelup", applyheatmodule)
            end

            if old_ondeactivatedfn then
                return old_ondeactivatedfn(inst_, wx)
            end
        end
    end
end)
-- wx78module_taser
local TASER_CHANCE = 0.2
local function chargeonattacked(inst)
    if inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 then
        if inst.chasni_module_counter_wx78module_taser and inst.chasni_module_counter_wx78module_taser > 0 then
            if math.random() <= (TASER_CHANCE * inst.chasni_module_counter_wx78module_taser) and inst.components.upgrademoduleowner then
                inst.components.upgrademoduleowner:AddCharge(1)
            end
        end
    end
end
AddPrefabPostInit("wx78", function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("attacked", chargeonattacked)
        inst:ListenForEvent("blocked", chargeonattacked)
    end
end)
-- wx78module_nightvision
local NIGHTVISION_DAMAGE_ABSORB = 0.6
local function OnPhaseChanged(inst)
    if inst.components.combat then
        if TheWorld.state.isnight and inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 and inst.chasni_module_counter_wx78module_nightvision and inst.chasni_module_counter_wx78module_nightvision > 0 then
            inst.components.combat.externaldamagetakenmultipliers:SetModifier("chasni_wx78module_nightvision_expertwx2", NIGHTVISION_DAMAGE_ABSORB)
        else
            inst.components.combat.externaldamagetakenmultipliers:RemoveModifier("chasni_wx78module_nightvision_expertwx2")
        end
    end
end
AddPrefabPostInit("wx78module_nightvision", function(inst)
    if TheWorld.ismastersim and inst.components.upgrademodule then
        local old_onactivatedfn = inst.components.upgrademodule.onactivatedfn
        inst.components.upgrademodule.onactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_nightvision = (wx.chasni_module_counter_wx78module_nightvision or 0) + 1
            OnPhaseChanged(wx)
            if wx.chasni_module_counter_wx78module_nightvision == 1 and not wx._chasni_wx78module_nightvision_evenlistener then
                wx._chasni_wx78module_nightvision_evenlistener = function(source, data)
                    OnPhaseChanged(wx)
                end
                wx:ListenForEvent("phasechanged", wx._chasni_wx78module_nightvision_evenlistener, TheWorld)
            end

            if old_onactivatedfn then
                return old_onactivatedfn(inst_, wx, ...)
            end
        end

        local old_ondeactivatedfn = inst.components.upgrademodule.ondeactivatedfn
        inst.components.upgrademodule.ondeactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_nightvision = math.max(0, wx.chasni_module_counter_wx78module_nightvision - 1)
            OnPhaseChanged(wx)
            if wx.chasni_module_counter_wx78module_nightvision == 0 and wx._chasni_wx78module_nightvision_evenlistener then
                wx:RemoveEventCallback("phasechanged", wx._chasni_wx78module_nightvision_evenlistener, TheWorld)
                wx._chasni_wx78module_nightvision_evenlistener = nil
            end

            if old_ondeactivatedfn then
                return old_ondeactivatedfn(inst_, wx, ...)
            end
        end
    end
end)
-- wx78module_light
local function DoBlind(inst)
    if inst.components.allachivcoin and inst.components.allachivcoin.expertwx2 then
        local x, y, z = inst.Transform:GetWorldPosition()
        local radius = TUNING.WX78_LIGHT_BASERADIUS + (inst.chasni_module_counter_wx78module_light - 1) * TUNING.WX78_LIGHT_EXTRARADIUS
        local ents = TheSim:FindEntities(x, y, z, radius, {"_combat"}, {"player", "INLIMBO"})
        for _, mob in ipairs(ents) do
            if not chasni_friendpet(mob) then
                mob._chasni_wx78module_light_blind = true
                mob:DoTaskInTime(0.499, function()
                    mob._chasni_wx78module_light_blind = false
                end)
            end
        end
    end
end
AddPrefabPostInit("wx78module_light", function(inst)
    if TheWorld.ismastersim and inst.components.upgrademodule then
        local old_onactivatedfn = inst.components.upgrademodule.onactivatedfn
        inst.components.upgrademodule.onactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_light = (wx.chasni_module_counter_wx78module_light or 0) + 1
            if wx._chasni_wx78module_light_expertwx2_task == nil then
                wx._chasni_wx78module_light_expertwx2_task = wx:DoPeriodicTask(0.5, DoBlind)
            end

            if old_onactivatedfn then
                return old_onactivatedfn(inst_, wx, ...)
            end
        end

        local old_ondeactivatedfn = inst.components.upgrademodule.ondeactivatedfn
        inst.components.upgrademodule.ondeactivatedfn = function(inst_, wx, ...)
            wx.chasni_module_counter_wx78module_light = math.max(0, wx.chasni_module_counter_wx78module_light - 1)
            if wx.chasni_module_counter_wx78module_light == 0 then
                if wx._chasni_wx78module_light_expertwx2_task then
                    wx._chasni_wx78module_light_expertwx2_task:Cancel()
                    wx._chasni_wx78module_light_expertwx2_task = nil
                end
            end

            if old_ondeactivatedfn then
                return old_ondeactivatedfn(inst_, wx, ...)
            end
        end
    end
end)

-- CC : add new wx chip >> [Reward] expertwx4

local wx78_moduledefs = require("wx78_moduledefs")
local module_definitions = wx78_moduledefs.module_definitions
local GetModuleDefinitionFromNetID = wx78_moduledefs.GetModuleDefinitionFromNetID
local AddNewModuleDefinition = wx78_moduledefs.AddNewModuleDefinition

local MOON_SPEAR_BASE_DAMAGE = chasni_getitemconfig("chip", "BDMG") or 17
local MOON_SPEAR_DAMAGE = chasni_getitemconfig("chip", "DMG") or 5
local MOON_SPEAR_DAMAGE_INCREMENT = chasni_getitemconfig("chip", "DMGI") or 3
local MOON_SPEAR_SANITY = chasni_getitemconfig("chip", "SPSAN") or -0.1
SHADOW_SHIELD_BASE_DAMAGE_BLOCK = chasni_getitemconfig("chip", "BBLK") or -2
SHADOW_SHIELD_DAMAGE_BLOCK = chasni_getitemconfig("chip", "BLK") or 3
SHADOW_SHIELD_DAMAGE_BLOCK_INCREMENT = chasni_getitemconfig("chip", "BLKI") or 1
SHADOW_SHIELD_SANITY = chasni_getitemconfig("chip", "SHSAN") or 5

------------------------------- ADD MODULE DEFS ------------------------------
local function AddWXChipRecipe(name, ingredient, qty1, qty2)
    AddRecipe2("wx78module_"..name, {Ingredient("scandata", qty1), Ingredient(ingredient, qty2)}, TECH.ROBOTMODULECRAFT_ONE, {builder_tag="expertwx4"}, {"CHARACTER", "REWARD"})
end
local function AddWXChipDef(name, ingredient, qty1, qty2, slot, fn_active, fn_deactive)
    local DATA =
    {
        name = name,
        slots = slot,
        activatefn = fn_active,
        deactivatefn = fn_deactive,
    }
    table.insert(module_definitions, DATA)
    AddNewModuleDefinition(DATA)
    AddWXChipRecipe(name, ingredient, qty1, qty2)
end

-- SAVE
local function save_activate(inst, wx)
    wx._save_chips = (wx._save_chips or 0) + 1
end
local function save_deactivate(inst, wx)
    wx._save_chips = math.max(0, wx._save_chips - 1)
end
AddWXChipDef("chasni_save", "abigail_flower", 5, 1, 3, save_activate, save_deactivate)

-- EXP
local function exp_activate(inst, wx)
    wx._exp_chips = (wx._exp_chips or 0) + 1
end
local function exp_deactivate(inst, wx)
    wx._exp_chips = math.max(0, wx._exp_chips - 1)
end
AddWXChipDef("chasni_exp", "green_cap_cooked", 100, 2, 4, exp_activate, exp_deactivate)

-- ACHIEV
local function achiev_activate(inst, wx)
    wx._achiev_chips = (wx._achiev_chips or 0) + 1
end
local function achiev_deactivate(inst, wx)
    wx._achiev_chips = math.max(0, wx._achiev_chips - 1)
end
AddWXChipDef("chasni_achiev", "opalpreciousgem", 20, 3, 6, achiev_activate, achiev_deactivate)

-- MOON_SOUL
local function moon_soul_activate(inst, wx)
    wx._moon_soul_chips = (wx._moon_soul_chips or 0) + 1
    if wx._moon_soul_chips > 0 then
        wx:AddTag("chasni_wagstaff_detector")
        wx:AddTag("chasni_gestaltprotection")
    end
end
local function moon_soul_deactivate(inst, wx)
    wx._moon_soul_chips = math.max(0, wx._moon_soul_chips - 1)
    if wx._moon_soul_chips <= 0 then
        wx:RemoveTag("chasni_wagstaff_detector")
        wx:RemoveTag("chasni_gestaltprotection")
    end
end
AddWXChipDef("chasni_moon_soul", "moonbutterfly", 4, 1, 2, moon_soul_activate, moon_soul_deactivate)

-- MOON_SPEAR
local function moon_spear_activate(inst, wx)
    wx._moon_spear_chips = (wx._moon_spear_chips or 0) + 1
    if wx.components.planardamage then
        local damage = wx._moon_spear_chips > 0 and MOON_SPEAR_BASE_DAMAGE - (MOON_SPEAR_DAMAGE * wx._moon_spear_chips) + (MOON_SPEAR_DAMAGE_INCREMENT * wx._moon_spear_chips * wx._moon_spear_chips) or 0
        wx.components.planardamage:AddBonus(wx, damage, "moon_spear_chip")
    end
end
local function moon_spear_deactivate(inst, wx)
    wx._moon_spear_chips = math.max(0, wx._moon_spear_chips - 1)
    if wx.components.planardamage then
        local damage = wx._moon_spear_chips > 0 and MOON_SPEAR_BASE_DAMAGE - (MOON_SPEAR_DAMAGE * wx._moon_spear_chips) + (MOON_SPEAR_DAMAGE_INCREMENT * wx._moon_spear_chips * wx._moon_spear_chips) or 0
        wx.components.planardamage:AddBonus(wx, damage, "moon_spear_chip")
    end
end
AddWXChipDef("chasni_moon_spear", "lunarplant_husk", 7, 3, 4, moon_spear_activate, moon_spear_deactivate)

-- SHADOW_MONSTER
local function shadow_monster_activate(inst, wx)
    wx._shadow_monster_chips = (wx._shadow_monster_chips or 0) + 1
    if wx._shadow_monster_chips > 0 then
        wx:AddTag("chasni_inherentshadowdominance")
        wx:AddTag("chasni_shadowdominance")
    end
end
local function shadow_monster_deactivate(inst, wx)
    wx._shadow_monster_chips = math.max(0, wx._shadow_monster_chips - 1)
    if wx._shadow_monster_chips <= 0 then
        wx:RemoveTag("chasni_inherentshadowdominance")
        wx:RemoveTag("chasni_shadowdominance")
    end
end
AddWXChipDef("chasni_shadow_monster", "horrorfuel", 4, 1, 2, shadow_monster_activate, shadow_monster_deactivate)

-- SHADOW_SHIELD
local function shadow_shield_activate(inst, wx)
    wx._shadow_shield_chips = (wx._shadow_shield_chips or 0) + 1
end
local function shadow_shield_deactivate(inst, wx)
    wx._shadow_shield_chips = math.max(0, wx._shadow_shield_chips - 1)
end
AddWXChipDef("chasni_shadow_shield", "voidcloth", 7, 5, 4, shadow_shield_activate, shadow_shield_deactivate)

------------------------------- ADD CHIP CONSTRUCT ANIM ------------------------------
local modmodule={"chasni_save","chasni_exp", "chasni_achiev", "chasni_shadow_shield", "chasni_shadow_monster", "chasni_moon_soul", "chasni_moon_spear",}

AddClassPostConstruct("widgets/upgrademodulesdisplay", function(self)
    local oldOnModuleAdded =self.OnModuleAdded
    function self:OnModuleAdded(moduledefinition_index,...)

        oldOnModuleAdded(self,moduledefinition_index,...)
        local module_def = GetModuleDefinitionFromNetID(moduledefinition_index)
        if module_def == nil then
            return
        end
        local modname = module_def.name
        for k, v in pairs(modmodule) do
            if modname == v then
                local new_chip = self.chip_objectpool[self.chip_poolindex-1]
                new_chip:GetAnimState():OverrideSymbol("movespeed2_chip", "wx_perk_chip_ui", modname.."_chip")
            end
        end

    end
end)

for k, v in pairs(modmodule) do
    AddPrefabPostInit("wx78module_"..v, function(inst)
        inst:DoTaskInTime(.1,function()
            inst.AnimState:SetBank("wx_perk_chip")
            inst.AnimState:SetBuild("wx_perk_chip")
            inst.AnimState:PlayAnimation(v)
        end)

        if TheWorld.ismastersim then
            inst.components.inventoryitem.imagename = "wx78module_"..v
            inst.components.inventoryitem.atlasname = "images/inventoryimages/wx78module_"..v..".xml"
        end
    end)
end

for k,v in pairs (modmodule) do
    table.insert(Assets, Asset("IMAGE", "images/inventoryimages/wx78module_"..v..".tex" ))
    table.insert(Assets, Asset("ATLAS", "images/inventoryimages/wx78module_"..v..".xml" ))
    RegisterInventoryItemAtlas("images/inventoryimages/wx78module_"..v..".xml", "wx78module_"..v..".tex")
end

-- CC : get scan data for new jimmy | [RoG] dataanalyzer components new_wx78_scanner
local scandata_definitions = {}
scandata_definitions["abigail"] = {
    maxdata = 1,
    module = "chasni_save"
}
scandata_definitions["shark"] = {
    maxdata = 3,
    module = "chasni_exp"
}
scandata_definitions["archive_centipede"] = {
    maxdata = 3,
    module = "chasni_achiev"
}
scandata_definitions["moonbutterfly"] = {
    maxdata = 2,
    module = "chasni_moon_soul"
}
scandata_definitions["lunarthrall_plant"] = {
    maxdata = 4,
    module = "chasni_moon_spear"
}
scandata_definitions["stalker_forest"] = {
    maxdata = 5,
    module = "chasni_shadow_monster"
}
scandata_definitions["shadowthrall_horns"] = {
    maxdata = 4,
    module = "chasni_shadow_shield"
}

local function Chasni_GetCreatureScanData(prefab_name)
    return scandata_definitions[prefab_name]
end

AddComponentPostInit("dataanalyzer", function(self)
    local oldGetData = self.GetData
    function self:GetData(prefab, ...)
        local returnval = oldGetData(self, prefab, ...)
        if returnval == 0 then
            local creature_data = Chasni_GetCreatureScanData(prefab)
            if creature_data then
                self.datahistory[prefab] = creature_data.maxdata
                returnval = creature_data.maxdata
            end
        end
        return returnval
    end

    local oldSpendData = self.SpendData
    function self:SpendData(prefab, ...)
        local returnval = oldSpendData(self, prefab, ...)
        if returnval == 0 then
            local creature_data = Chasni_GetCreatureScanData(prefab)
            if creature_data then
                self.datahistory[prefab] = creature_data.maxdata
            end

            if self.datahistory[prefab] then
                local data = math.floor(self.datahistory[prefab])
                self.datahistory[prefab] = self.datahistory[prefab] - data
                returnval = data
            end
        end
        return returnval
    end

    local function chasni_process_data_increase(inst, s)
        for prefab, num in pairs(s.datahistory) do
            local creature_data = Chasni_GetCreatureScanData(prefab)
            if creature_data and num < creature_data.maxdata then
                s.datahistory[prefab] = math.min(num + (creature_data.maxdata/16), creature_data.maxdata)
            end
        end
    end

    local oldStartDataRegen = self.StartDataRegen
    function self:StartDataRegen(dt, ...)
        oldStartDataRegen(self, dt, ...)
        if self._chasni_process_data_task then
            self._chasni_process_data_task:Cancel()
        end
        self._chasni_process_data_task = self.inst:DoPeriodicTask(dt, chasni_process_data_increase, nil, self)
    end
end)

-- CC : wx78 invincibility and sanity-lifesteal || chasni_save_chip & chasni_moon_spear >> [Reward] expertwx4
AddPrefabPostInit("wx78", function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("minhealth", function(player, data)
            if player._save_chips and player._save_chips > 0 and player.components.health.currenthealth <= 0 and player.components.upgrademoduleowner then
                player.components.health:SetPercent(0.5)
                player.components.upgrademoduleowner:PopUntil("wx78module_chasni_save")
                local b1 = SpawnPrefab("superjump_fx")
                b1.entity:SetParent(player.entity)
                b1.Transform:SetPosition(0, 0, 0)
            end
        end)
        inst:ListenForEvent("onattackother", function(player, data)
            if player._moon_spear_chips and player._moon_spear_chips > 0 and player.components.sanity and data.target then
                player.components.sanity:DoDelta(player._moon_spear_chips * player._moon_spear_chips * MOON_SPEAR_SANITY)
            end
        end)
    end
end)

-- CC : add pop all until || upgrademoduleowner components chasni_save_chip >> [Reward] expertwx4
AddComponentPostInit("upgrademoduleowner", function(self)
    function self:PopUntil(modulename)
        if #self.modules > 0 then
            self.inst:StartThread(function()
                local energy_cost = 0
                while #self.modules > 0 do
                    local pre_remove_slotcount = self:UsedSlotCount()
                    local popped_module = self:PopModule()
                    local isactive = false
                    if pre_remove_slotcount <= self.charge_level then
                        energy_cost = energy_cost + popped_module.components.upgrademodule.slots
                        isactive = true
                    end
                    if self.ononemodulepopped then
                        self.ononemodulepopped(self.inst, popped_module)
                    end
                    if isactive and popped_module.prefab == modulename and popped_module.components.finiteuses then
                        popped_module.components.finiteuses:SetPercent(0)
                        break
                    end
                    Sleep(0.05)
                end

                if energy_cost ~= 0 then
                    self:AddCharge(-energy_cost)
                end
            end)
        end
    end
end)

-- CC : set chasni_moon_soul_chip can see in storm || playervision HasGoggleVision chasni_moon_soul_chip >> [Reward] expertwx4
AddComponentPostInit("playervision", function(self)
    local oldHasGoggleVision = self.HasGoggleVision
    function self:HasGoggleVision(...)
        if self.inst:HasTag("chasni_wagstaff_detector") then
            return true
        end
        return oldHasGoggleVision(self, ...)
    end
end)
-- CC : remove sandover and moonstormover overlay || chasni_moon_soul_chip >> [Reward] expertwx4
local SandOver = require("widgets/sandover")
local _BlindTo = SandOver.BlindTo
function SandOver:BlindTo(blindto, instant, ...)
    if self.owner and self.owner:HasTag("chasni_wagstaff_detector") then
        return _BlindTo(self, 0, true, ...)
    end

    return _BlindTo(self, blindto, instant, ...)
end
local MoonstormOver = require("widgets/moonstormover")
local _MBlindTo = MoonstormOver.BlindTo
function MoonstormOver:BlindTo(blindto, instant, ...)
    if self.owner and self.owner:HasTag("chasni_wagstaff_detector") then
        return _MBlindTo(self, 0, true, ...)
    end

    return _MBlindTo(self, blindto, instant, ...)
end
