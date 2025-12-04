GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

-- CC : give attack buff each cast spell | taskskillwillow
local TASK_WILLOW_ATTACK_MULT = 1.25
local TASK_WILLOW_DURATION = 4
AddComponentPostInit("aoespell", function(self)
    local oldCastSpell = self.CastSpell
    function self:CastSpell(doer, pos, ...)
        local returnval = oldCastSpell(self, doer, pos, ...)
        if returnval and self.inst.prefab == "willow_ember" and doer and doer.prefab == "willow" and doer.components.allachivevent and doer.components.allachivevent.taskprize4 then
            if doer.components.combat then
                doer.components.combat.externaldamagemultipliers:SetModifier("taskskillwillow", TASK_WILLOW_ATTACK_MULT)

                if doer._taskskillwillow_task then
                    doer._taskskillwillow_task:Cancel()
                    doer._taskskillwillow_task = nil
                end
                doer._taskskillwillow_task = doer:DoTaskInTime(TASK_WILLOW_DURATION, function()
                    if doer.components.combat then
                        doer.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwillow")
                    end
                end)
            end
        end
        return returnval
    end
end)

-- CC : abigail die will buff wendy | taskskillwendy
local TASK_WENDY_ATTACK_MULT = 2
local TASK_WENDY_DURATION = TUNING.TOTAL_DAY_TIME
AddComponentPostInit("ghostlybond", function(self)
    local oldRecall = self.Recall
    function self:Recall(was_killed, ...)
        local returnval = oldRecall(self, was_killed, ...)
        local inst = self.inst
        if was_killed and inst.prefab == "wendy" and inst.components.allachivevent and inst.components.allachivevent.taskprize4 and inst.components.combat then
            inst.components.combat.externaldamagemultipliers:SetModifier("taskskillwendy", TASK_WENDY_ATTACK_MULT)
            inst:DoTaskInTime(TASK_WENDY_DURATION, function()
                if inst.components.combat then
                    inst.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwendy")
                end
            end)
        end
        return returnval
    end

    local oldSummonComplete = self.SummonComplete
    function self:SummonComplete(...)
        if self.inst.components.combat then
            self.inst.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwendy")
        end
        return oldSummonComplete(self, ...)
    end
end)

-- CC : gain xp on taking damage | taskskillwolf
AddPrefabPostInit("wolfgang", function(inst)
    inst:ListenForEvent("attacked", function(wolfgang, data)
        if wolfgang.components.allachivevent and wolfgang.components.allachivevent.taskprize4 and data.damageresolved and data.damageresolved >= 0 and wolfgang.components.levelsystem then
            wolfgang.components.levelsystem:xpDoDelta(math.floor(data.damageresolved / 2), wolfgang, false, true)
        end
    end)
end)

-- CC : give attack buff after finished work | taskskillwoodie
local TASK_WOODIE_ATTACK_MULT = 1.5
local TASK_WOODIE_DURATION = 45
AddPrefabPostInit("woodie", function(inst)
    inst:ListenForEvent("finishedwork", function(woodie, data)
        if woodie.components.allachivevent and woodie.components.allachivevent.taskprize4 and data.target and woodie.components.combat then
            woodie.components.combat.externaldamagemultipliers:SetModifier("taskskillwoodie", TASK_WOODIE_ATTACK_MULT)

            if woodie._taskskillwoodie_task then
                woodie._taskskillwoodie_task:Cancel()
                woodie._taskskillwoodie_task = nil
            end
            woodie._taskskillwoodie_task = woodie:DoTaskInTime(TASK_WOODIE_DURATION, function()
                if woodie.components.combat then
                    woodie.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwoodie")
                end
            end)
        end
    end)
end)

-- CC : give attack buff after killing | taskskillwathg
local TASK_WIGFRID_ATTACK_MULT = 0.005
local TASK_WIGFRID_ATTACK_MULT_BOSS = 0.05
local TASK_WIGFRID_DURATION = 15
local TASK_WIGFRID_DURATION_BOSS = 5 * 60
AddPrefabPostInit("wathgrithr", function(inst)
    inst:ListenForEvent("killed", function(wigfrid, data)
        if wigfrid.components.allachivevent and wigfrid.components.allachivevent.taskprize4 and data.victim and chasni_isValidVictim(data.victim) and wigfrid.components.combat then
            local mult = data.victim:HasTag("epic") and TASK_WIGFRID_ATTACK_MULT_BOSS or TASK_WIGFRID_ATTACK_MULT
            local dmg = wigfrid.components.combat.externaldamagemultipliers:CalculateModifierFromSource("taskskillwathg") + mult
            wigfrid.components.combat.externaldamagemultipliers:SetModifier("taskskillwathg", dmg)

            if data.victim:HasTag("epic") then
                if wigfrid._taskskillwathg_bosstask then
                    wigfrid._taskskillwathg_bosstask:Cancel()
                    wigfrid._taskskillwathg_bosstask = nil
                end
                wigfrid._taskskillwathg_bosstask = wigfrid:DoTaskInTime(TASK_WIGFRID_DURATION_BOSS, function()
                    if wigfrid._taskskillwathg_task == nil then
                        wigfrid.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwathg")
                    end
                    wigfrid._taskskillwathg_bosstask = nil
                end)
            else
                if wigfrid._taskskillwathg_task then
                    wigfrid._taskskillwathg_task:Cancel()
                    wigfrid._taskskillwathg_task = nil
                end
                wigfrid._taskskillwathg_task = wigfrid:DoTaskInTime(TASK_WIGFRID_DURATION, function()
                    if wigfrid._taskskillwathg_bosstask == nil then
                        wigfrid.components.combat.externaldamagemultipliers:RemoveModifier("taskskillwathg")
                    end
                    wigfrid._taskskillwathg_task = nil
                end)
            end
        end
    end)
end)

-- CC : gain xp on read book, chance to not consume book | taskskillwicker
local TASK_WICKER_REPAIR_CHANCE = .5
local TASK_WICKER_BONUS_XP = 5
AddComponentPostInit("book", function(self)
    local _Interact = self.Interact
    function self:Interact(fn, reader, ...)
        local returnval1, returnval2 = _Interact(self, fn, reader, ...)
        if returnval1 and reader and reader.components.allachivevent and reader.components.allachivevent.taskprize4 and self.inst.components.finiteuses and reader.components.levelsystem then
            if math.random() > TASK_WICKER_REPAIR_CHANCE then
                self.inst.components.finiteuses:Repair(1)
            end
            reader.components.levelsystem:xpDoDelta(TASK_WICKER_BONUS_XP, reader, false, true)
        end
        return returnval1, returnval2
    end
end)

-- CC : get gears on kill boss | taskskillwx
AddPrefabPostInit("wx78", function(inst)
    inst:ListenForEvent("killed", function(killer, data)
        if killer.components.allachivevent and killer.components.allachivevent.taskprize4 then
            local victim = data.victim
            if victim:HasTag("epic") and victim.components.health then
                local x, y, z = victim.Transform:GetWorldPosition()
                chasni_spawnprefab("gears", x, y, z)
            end
        end
    end)
end)

-- CC : invincible nearby structure | taskskillwinona
local TASK_WINONA_RANGE = 12
local function isWinonaNearby(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local players = FindPlayersInRange(x, y, z, TASK_WINONA_RANGE)
    local winonataskkill = false
    for _, player in ipairs(players) do
        if player.prefab == "winona" and player.components.allachivevent and player.components.allachivevent.taskprize4 then
            winonataskkill = true
            break
        end
    end
    return winonataskkill
end
AddPrefabPostInitAny(function(inst)
    if TheWorld.ismastersim then
        if inst:HasTag("structure") then
            if inst.components.workable then
                local _WorkedBy = inst.components.workable.WorkedBy
                inst.components.workable.WorkedBy = function(self, worker, ...)
                    if isWinonaNearby(self.inst) and not worker:HasTag("player") then
                        return
                    end
                    return _WorkedBy(self, worker, ...)
                end
            end
            if inst.components.burnable then
                local _Ignite = inst.components.burnable.Ignite
                inst.components.burnable.Ignite = function(self, immediate, source, doer, ...)
                    local isaplayer =  source and source:HasTag("player") or doer and doer:HasTag("player")
                    if isWinonaNearby(self.inst) and not isaplayer then
                        return
                    end
                    return _Ignite(self, immediate, source, doer, ...)
                end
            end
        end
    end
end)

-- CC : share food to effect other | taskskillwarly
local TASK_WARLY_RANGE = 12
AddPrefabPostInit("warly", function(inst)
    inst:ListenForEvent("oneat", function(eater, data)
        if data.feeder == eater and eater.components.eater and eater.components.allachivevent and eater.components.allachivevent.taskprize4 then
            local food = data.food
            local base_mult = eater.components.foodmemory and eater.components.foodmemory:GetFoodMultiplier(food.prefab) or 1
            local health_delta = 0
            local hunger_delta = 0
            local sanity_delta = 0

            if eater.components.health then
                health_delta = food.components.edible:GetHealth(eater) * base_mult * eater.components.eater.healthabsorption
            end
            if eater.components.hunger then
                hunger_delta = food.components.edible:GetHunger(eater) * base_mult * eater.components.eater.hungerabsorption
            end
            if eater.components.sanity then
                sanity_delta = food.components.edible:GetSanity(eater) * base_mult * eater.components.eater.sanityabsorption
            end

            local x, y, z = eater.Transform:GetWorldPosition()
            local players = FindPlayersInRange(x, y, z, TASK_WARLY_RANGE)
            for _, player in ipairs(players) do
                if health_delta > 0 and player and player.components.health then
                    player.components.health:DoDelta(health_delta)
                end
                if hunger_delta > 0 and player and player.components.hunger then
                    player.components.hunger:DoDelta(hunger_delta)
                end
                if sanity_delta > 0 and player and player.components.sanity then
                    player.components.sanity:DoDelta(sanity_delta)
                end
                if food.components.edible then
                    food.components.edible:OnEaten(player)
                end
            end
        end
    end)
end)

-- CC : slingshot not consume stack | taskskillwalter
local TASK_WALTER_CONSUME_CHANCE = .8
AddPrefabPostInitAny(function(inst)
    if TheWorld.ismastersim then
        if inst:HasTag("slingshot") then
            if inst.components.weapon then
                if inst.components.weapon.onprojectilelaunched then
                    local _onprojectilelaunched = inst.components.weapon.onprojectilelaunched
                    inst.components.weapon.onprojectilelaunched = function(self, attacker, ...)
                        if math.random() > TASK_WALTER_CONSUME_CHANCE then
                            if attacker and attacker.prefab == "walter" and attacker.components.allachivevent and attacker.components.allachivevent.taskprize4 then
                                if inst.components.container ~= nil then
                                    local ammo_stack = inst.components.container:GetItemInSlot(1)
                                    if ammo_stack and ammo_stack.components.stackable then
                                        local stackable = ammo_stack.components.stackable
                                        stackable:SetStackSize(stackable.stacksize + 1)
                                    end
                                end
                            end
                        end
                        return _onprojectilelaunched(self, attacker, ...)
                    end
                end
            end
        end
    end
end)