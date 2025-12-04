local brain = require "brains/chasni_otterbrain"

local assets =
{
    Asset("ANIM", "anim/otter_basics.zip"),
    Asset("ANIM", "anim/otter_basics_water.zip"),
    Asset("ANIM", "anim/otter_build.zip"),
    Asset("SOUNDPACKAGE", "sound/chasni_otter.fev"),
    Asset("SOUND", "sound/chasni_otter.fsb"),
}

local prefabs =
{
    "meat",
}

SetSharedLootTable("chasni_otter", {
    {"meat",                 0.50},
})

local sounds =
{
    attack = "chasni_otter/otter/attack",
    attack2 = "chasni_otter/otter/attack_water",
    taunt = "chasni_otter/otter/taunt",
    taunt2 = "chasni_otter/otter/taunt_water",
    bite = "chasni_otter/otter/bite",
    sleep_pre = "chasni_otter/otter/sleep_pre",
    sleep_loop1 = "chasni_otter/otter/sleep_loop_in",
    sleep_loop2 = "chasni_otter/otter/sleep_loop_out",
    impact = "chasni_otter/otter/impact",
    whoosh = "chasni_otter/otter/whoosh",
    death = "chasni_otter/otter/death",
    eat_pre = "chasni_otter/otter/eat_pre",
    eat_pst = "chasni_otter/otter/eat_pst",
    step = "chasni_otter/otter/step",
    hit = "chasni_otter/otter/hit",
}

local HEALTH = chasni_getmobconfig("chasni_otter", "HP") or 800
local DAMAGE = chasni_getmobconfig("chasni_otter", "DMG") or 34
local ATTACK_PERIOD = 2
local ATTACK_RANGE = 2.5
local SPEED = 3
local KEEPTARGET_RANGE = 50
local SHARETARGET_RANGE = 20
local SHARETARGET_MAX = 50
local SLEEP_DIST_FROMTHREAT = 25
local function KeepTargetFn(inst, target)
    return chasni_basickeeptarget(inst, target, KEEPTARGET_RANGE)
end

local function OnAttacked(inst, data)
    chasni_basicsharetarget(inst, data, SHARETARGET_RANGE, "otter", SHARETARGET_MAX)
end

local function ShouldSleep(inst)
    if (inst.components.combat and inst.components.combat.target)
            or (inst.components.burnable and inst.components.burnable:IsBurning())
            or (inst.components.freezable and inst.components.freezable:IsFrozen()) then
        return false
    end
    local nearestEnt = GetClosestInstWithTag("character", inst, SLEEP_DIST_FROMTHREAT)
    return nearestEnt == nil
end

local function ShouldWake(inst)
    if (inst.components.combat and inst.components.combat.target)
            or (inst.components.burnable and inst.components.burnable:IsBurning())
            or (inst.components.freezable and inst.components.freezable:IsFrozen()) then
        return true
    end
    local nearestEnt = GetClosestInstWithTag("character", inst, SLEEP_DIST_FROMTHREAT)
    return nearestEnt
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddDynamicShadow()
    inst.entity:AddNetwork()

    inst.DynamicShadow:SetSize(1.5, 0.75)
    inst.Transform:SetSixFaced()
    MakeCharacterPhysics(inst, 1, 0.5)
    inst.Physics:ClearCollidesWith(COLLISION.LIMITS)

    inst:AddTag("animal")
    inst:AddTag("otter")
    inst:AddTag("lightshake")
    inst:AddTag("aquatic")
    inst:AddTag("amphibious")
    inst:AddTag("epic")

    inst.AnimState:SetBank("otter_basics")
    inst.AnimState:SetBuild("otter_build")

    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("combat")
    inst.components.combat:SetDefaultDamage(DAMAGE)
    inst.components.combat:SetRange(ATTACK_RANGE)
    inst.components.combat:SetAttackPeriod(ATTACK_PERIOD)
    inst.components.combat:SetKeepTargetFunction(KeepTargetFn)

    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(HEALTH)

    inst:AddComponent("locomotor")
    inst.components.locomotor.walkspeed = SPEED
    inst.components.locomotor.runspeed =  SPEED + 4
    inst.components.locomotor:CanPathfindOnWater()
    inst.components.locomotor:SetAllowPlatformHopping(true)
    inst.components.locomotor.pathcaps = { allowocean = true }

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetChanceLootTable("chasni_otter")

    inst:AddComponent("sleeper")
    inst.components.sleeper:SetWakeTest(ShouldWake)
    inst.components.sleeper:SetSleepTest(ShouldSleep)
    inst.components.sleeper:SetResistance(3)

    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aura = TUNING.SANITYAURA_TINY

    inst:AddComponent("inspectable")
    inst:AddComponent("embarker")
    inst.components.embarker.embark_speed = inst.components.locomotor.runspeed

    inst:AddComponent("amphibiouscreature")
    inst.components.amphibiouscreature:SetBanks("otter_basics", "otter_basics_water")
    inst.components.amphibiouscreature:SetEnterWaterFn(function(inst)
        chasni_amphibiousEnterWaterfn(inst, nil, "splash_green")
    end)
    inst.components.amphibiouscreature:SetExitWaterFn(function(inst)
        chasni_amphibiousExitWaterfn(inst, nil, "splash_green")
    end)

    inst.sounds = sounds

    MakeSmallBurnableCharacter(inst)
    MakeSmallFreezableCharacter(inst)

    inst:ListenForEvent("attacked", OnAttacked)

    inst:SetStateGraph("SGCZotter")
    inst:SetBrain(brain)

    return inst
end

return Prefab("chasni_otter", fn, assets, prefabs)