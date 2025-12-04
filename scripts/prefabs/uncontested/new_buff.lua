local function OnAttachedShadow(inst, target)
    if not target.components.health:IsDead() and not target:HasTag("playerghost") then
        inst.entity:SetParent(target.entity)
        inst.Transform:SetPosition(0, 0, 0)

        inst:ListenForEvent("death", function() inst.components.debuff:Stop() end, target)
    else
        inst.components.debuff:Stop()
    end
end

local function OnDetachedShadow(inst, target)
    local waitanim = false
    if inst._frontfx and inst._frontfx._fx and inst._frontfx._fx.animpst then
        inst._frontfx.AnimState:PlayAnimation(inst._frontfx._fx.animpst)
        inst._backfx:ListenForEvent("animover", inst.Remove)
        waitanim = true
    end
    if inst._backfx and inst._backfx._fx and inst._backfx._fx.animpst then
        inst._backfx.AnimState:PlayAnimation(inst._backfx._fx.animpst)
        inst._backfx:ListenForEvent("animover", inst.Remove)
        waitanim = true
    end
    if not waitanim then
        inst:Remove()
    end
end

local function CreateFX(fx)
    local inst = CreateEntity()
    inst:AddTag("FX")
    inst:AddTag("NOCLICK")
    inst:AddTag("CLASSIFIED")

    inst.persists = false
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.AnimState:SetBank(fx.bank)
    inst.AnimState:SetBuild(fx.build)
    if fx.anim then
        inst.AnimState:PlayAnimation(fx.anim, true)
    elseif fx.animpre then
        inst.AnimState:PlayAnimation(fx.animpre)
        inst.AnimState:PushAnimation(fx.anim, true)
    end

    inst._fx = fx
    inst.Transform:SetPosition(0,fx.y,0)
    inst.Transform:SetScale(fx.scale, fx.scale, fx.scale)

    if fx.tick then
        inst:DoPeriodicTask(fx.tick, function()
            inst.AnimState:PlayAnimation(fx.animtick)
            inst.AnimState:PushAnimation(fx.anim)
        end)
    end

    return inst
end

local function InitFX(inst, frontfx, backfx)
    inst._inittask = nil

    if not TheNet:IsDedicated() then
        if frontfx then
            inst._frontfx = CreateFX(frontfx)
            inst._frontfx.entity:SetParent(inst.entity)
        end
        if backfx then
            inst._backfx = CreateFX(backfx)
            inst._backfx.entity:SetParent(inst.entity)
        end
    end
end

local function makeBuff(name, attachfn, detachfn, frontfx, backfx)
    local assets = {}
    if frontfx then
        table.insert(assets, Asset("ANIM", "anim/".. frontfx.build ..".zip"))
    end
    if backfx then
        table.insert(assets, Asset("ANIM", "anim/".. backfx.build ..".zip"))
    end
    local function fn()
        local inst = CreateEntity()
        inst.entity:AddTransform()
        inst.entity:AddNetwork()

        inst:AddTag("FX")
        inst:AddTag("NOCLICK")
        inst:AddTag("CLASSIFIED")

        inst._inittask = inst:DoTaskInTime(0, function(_inst)
            InitFX(_inst, frontfx, backfx)
        end)

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("debuff")
        inst.components.debuff:SetAttachedFn(attachfn)
        inst.components.debuff:SetDetachedFn(detachfn)
        inst.components.debuff.keepondespawn = true

        --inst._frontfx.AnimState:PlayAnimation(inst._frontfx._fx.animpst)
        --inst._backfx.AnimState:PlayAnimation(inst._backfx._fx.animpst)

        inst.persists = true
        return inst
    end

    return Prefab(name, fn, assets)
end

local gearfrontfx = {
    bank = "productive_fx", build = "productive_fx", animpre = "productive_pre", anim = "productive_loop", animpst = "productive_pst", scale = 2, y = 0.01,
    tick = 30, animtick = "productive_achievement"
}
local incapacitatedfrontfx = {
    bank = "anim_incapacitated", build = "anim_incapacitated", anim = "incapacitate_loop", scale = 1.5, y = 2
}
local sporefrontfx = {
    bank = "spore_fx", build = "spore_fx", anim = "working_loop", scale = 2.5, y = 0.7
}
local healedfrontfx = {
    bank = "recently_healed_fx", build = "recently_healed_fx", anim = "upgrade", scale = 2, y = 0.01
}
local mistfrontfx = {
    bank = "water_mist", build = "water_mist", anim = "loop", animpst = "end", scale = 1.5, y = 1.5
}
local hologramfrontfx = {
    bank = "hologram", build = "hologram", anim = "hologram_group_bloom", scale = 1.5, y = 1.2
}
local greengasfrontfx = {
    bank = "plant_spray_impact_fx", build = "plant_spray_impact_fx", anim = "loop", scale = 1.5, y = 1.5
}

return
-- banner_repair
makeBuff("gear_buff", OnAttachedShadow, OnDetachedShadow, gearfrontfx), 
makeBuff("incapacitated_buff", OnAttachedShadow, OnDetachedShadow, incapacitatedfrontfx),
makeBuff("spore_buff", OnAttachedShadow, OnDetachedShadow, sporefrontfx),
    makeBuff("healed_buff", OnAttachedShadow, OnDetachedShadow, healedfrontfx), -->>>> need animover detach
makeBuff("mist_buff", OnAttachedShadow, OnDetachedShadow, mistfrontfx),
makeBuff("hologram_buff", OnAttachedShadow, OnDetachedShadow, hologramfrontfx),
makeBuff("greengas_buff", OnAttachedShadow, OnDetachedShadow, greengasfrontfx)
