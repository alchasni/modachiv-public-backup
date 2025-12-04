local function MakeFX(name, bank, build, anim, loop, removeFX, sound, finaloffset)
    local assets =
    {
        Asset("ANIM", "anim/"..bank..".zip"),
    }

    local function fn()
        local inst = CreateEntity()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        inst.entity:AddNetwork()
        inst.entity:AddFollower()

        inst.AnimState:SetBank(bank)
        inst.AnimState:SetBuild(build)
        inst.AnimState:PlayAnimation(anim)
        inst.AnimState:PushAnimation(loop, true)

        inst:AddTag("FX")
        inst:AddTag("NOCLICK")
        inst:AddTag("CLASSIFIED")
        inst.persists = false

        inst.entity:SetPristine()
        if not TheWorld.ismastersim then
            return inst
        end

        if sound then
            inst.SoundEmitter:PlaySound(sound, "sound")
        end
        inst.RemoveFX = removeFX
        if finaloffset then
            inst.AnimState:SetFinalOffset(finaloffset)
        end

        return inst
    end

    return Prefab(name, fn, assets)
end

local function RemovePoisonFX(inst)
    inst:RemoveEventCallback("animqueueover", RemovePoisonFX)
    inst.SoundEmitter:KillSound("sound")
    inst.AnimState:PushAnimation("level1_pst", false)
    inst:ListenForEvent("animover", inst.Remove)
end

local function RemovePaintFX(inst)
    inst:Remove()
end

return
MakeFX("poisonfx", "poison", "poison", "level1_pre", "level1_loop", RemovePoisonFX, "dontstarve_DLC002/common/poisoned", 2),
MakeFX("paintfx", "paintfx", "paintfx", "loop", "loop", RemovePaintFX)