-- CC : adjust blink cost >> [Reward] expertwortox1
AddPrefabPostInit("wortox", function(inst)
    local old_TryToPortalHop = inst.TryToPortalHop
    if old_TryToPortalHop then
        inst.TryToPortalHop = function(_inst, souls, consumeall, ...)
            if _inst:HasTag("expertwortox1") then
                souls = math.min(souls or 1, 5)
            end
            return old_TryToPortalHop(_inst, souls, consumeall, ...)
        end
    end
    local old_CanSoulhop = inst.CanSoulhop
    if old_CanSoulhop then
        inst.CanSoulhop = function(_inst, souls, ...)
            if _inst:HasTag("expertwortox1") then
                souls = math.min(souls or 1, 5)
            end
            return old_CanSoulhop(_inst, souls, ...)
        end
    end
end)

-- CC : change wortox wording map hopping >> [Reward] expertwortox1
local blink_stroverridefn = ACTIONS.BLINK_MAP.stroverridefn
ACTIONS.BLINK_MAP.stroverridefn = function(act)
    if act.doer:HasTag("expertwortox1") then
        local newcost = math.min(act.distancecount or 1, 5)
        local cost = act.doer and act.doer:HasTag("expertwortox1") and tostring(newcost) or tostring(act.distancecount)
        return act.invobject == nil and act.doer and act.doer:HasTag("soulstealer") and subfmt(STRINGS.ACTIONS.BLINK_MAP.SOUL, { souls = cost, }) or nil
    end
    if blink_stroverridefn then
        return blink_stroverridefn(act)
    end
    return ACTIONS.BLINK_MAP.STRINGS
end

-- CC : change wortox soulhopcount >> expertwortox3 hell_hat hell_armor
AddPrefabPostInit("wortox", function(inst)
    -->>>> add additional soulecho
    local old_GetHopsPerSoul = inst.GetHopsPerSoul
    if old_GetHopsPerSoul then
        inst.GetHopsPerSoul = function(_inst, ...)
            local retval = old_GetHopsPerSoul(_inst, ...)
            if _inst and _inst.components.inventory and _inst.components.inventory:EquipHasTag("hell_set_bonus") then
                return retval + 1
            end
            return retval
        end
    end

    -->>>> increase soulecho duration
    local old_GetSoulEchoCooldownTime = inst.GetSoulEchoCooldownTime
    if old_GetSoulEchoCooldownTime then
        inst.GetSoulEchoCooldownTime = function(_inst, ...)
            local retval = old_GetSoulEchoCooldownTime(_inst, ...)
            if _inst and _inst.components.inventory and _inst.components.inventory:EquipHasTag("hell_set_bonus") then
                return retval * 2
            end
            return retval
        end
    end

    -->>>> give/remove buff while soulecho active
    local old_FinishPortalHop = inst.FinishPortalHop
    if old_FinishPortalHop then
        inst.FinishPortalHop = function(_inst, ...)
            inst:RemoveDebuff("chasni_hell_armor_buff")
            return old_FinishPortalHop(_inst, ...)
        end
    end
    local old_TryToPortalHop = inst.TryToPortalHop
    if old_TryToPortalHop then
        inst.TryToPortalHop = function(_inst, souls, consumeall, ...)
            local invcmp = _inst.components.inventory
            if invcmp then
                local _souls = souls or 1
                local _, soulscount = _inst:GetSouls()
                if soulscount >= _souls then
                    local _freesoulhop_counter = _inst._freesoulhop_counter + _souls
                    if not consumeall and _freesoulhop_counter < _inst:GetHopsPerSoul() then
                        local cooldowntime = _inst:GetSoulEchoCooldownTime()
                        _inst:AddDebuff("chasni_hell_armor_buff", "chasni_hell_armor_buff", {duration = cooldowntime})
                    end
                end
            end

            return old_TryToPortalHop(_inst, souls, consumeall, ...)
        end
    end

    -->>>> repair equipment on soulhoping
    local function RepairEquipment(item)
        if (item.prefab == "hell_armor" or item.prefab == "hell_hat") and item.components.armor ~= nil and item.components.armor:IsDamaged() then
            item.components.armor:Repair(math.random(5, 25))
        end
    end
    inst:ListenForEvent("soulhop", function(_inst, ...)
        if _inst and _inst.components.inventory and _inst.components.inventory:EquipHasTag("hell_set_bonus") then
            _inst.components.inventory:ForEachEquipment(RepairEquipment)
        end
    end)

end)
