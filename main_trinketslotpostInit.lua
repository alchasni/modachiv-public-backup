GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})
require "constants/achievementdata"
require "constants/achievementlistdata"
require "functions/helperfunctions"

-- CC : add double hooking to "fishingrod" Reel >> [Perk] Trinket Slot > Trinket_7 || Ball and Cup
AddComponentPostInit("fishingrod", function(self)
    local oldReel = self.Reel
    function self:Reel(...)
        local trinket = chasni_getequippedtrinket(self.fisherman)
        if trinket and trinket.prefab == "trinket_7" then
            local fishprefab = self.hookedfish and self.hookedfish.prefab
            if fishprefab then
                local dupefish = SpawnPrefab(fishprefab)
                dupefish.entity:Hide()
                local spawnPos = self.fisherman:GetPosition()
                local offset = spawnPos - self.target:GetPosition()
                spawnPos = spawnPos + offset:GetNormalized()
                if dupefish.Physics then
                    dupefish.Physics:SetActive(true)
                    dupefish.Physics:Teleport(spawnPos:Get())
                else
                    dupefish.Transform:SetPosition(spawnPos:Get())
                end
                self.fisherman:ListenForEvent("fishingcollect", function(inst, data)
                    dupefish.entity:Show()
                    if dupefish.DynamicShadow then
                        dupefish.DynamicShadow:Enable(true)
                    end
                end)
            end
        end
        return oldReel(self, ...)
    end
end)

-- CC : add not use finiteuse for instrument to "finiteuses" OnUsedAsItem >> [Perk] Trinket Slot > Trinket_2 || Fake Kazoo
AddComponentPostInit("finiteuses", function(self)
    local oldOnUsedAsItem = self.OnUsedAsItem
    function self:OnUsedAsItem(action, doer, target, ...)
        if self.inst.components.instrument then
            local trinket = chasni_getequippedtrinket(doer)
            if trinket and trinket.prefab == "trinket_2" then
                local stacksize = chasni_gettrinketpoint(trinket, 0.06, 0.66)
                if math.random() <= stacksize then
                    return 0
                end
            end
        end
        return oldOnUsedAsItem(self, action, doer, target, ...)
    end
end)

-- CC : add "hitchance" for playerlightningtarget >> [Perk] Trinket Slot > Trinket_6 || Frazzled Wires
AddComponentPostInit("playerlightningtarget", function(self)
    local _GetHitChance = self.GetHitChance
    function self:GetHitChance(...)
        local normalhitchance = _GetHitChance(self, ...)
        local trinket = chasni_getequippedtrinket(self.inst)
        if trinket and trinket.prefab == "trinket_6" then
            local stacksize = chasni_gettrinketpoint(trinket,  0.1, 1)
            return normalhitchance + stacksize
        end
        return normalhitchance
    end
end)

-- CC : add "teleportedoverride" to target >> [Perk] Trinket Slot > Trinket_4 Trinket_13 || Gnomes
AddPrefabPostInit("telestaff", function(inst)
    if TheWorld.ismastersim then
        inst._chasni_originalspell = inst.components.spellcaster and inst.components.spellcaster.spell
        inst.components.spellcaster:SetSpellFn(function(inst, target, pos, caster, ...)
            local returnval
            local changed = false
            local trinket = chasni_getequippedtrinket(caster)
            if trinket and (trinket.prefab == "trinket_4" or trinket.prefab == "trinket_13") then
                target = target or caster
                if target.components.teleportedoverride == nil then
                    local targettrinket = trinket.prefab == "trinket_4" and "trinket_13" or "trinket_4"
                    local foundothertrinket = false
                    local defaultteletarget = target:GetPosition()
                    for i, v in ipairs(AllPlayers) do
                        local othertrinket = chasni_getequippedtrinket(v)
                        if othertrinket == targettrinket then
                            foundothertrinket = true
                            defaultteletarget = v:GetPosition()
                            break
                        end
                    end
                    if foundothertrinket then
                        target:AddComponent("teleportedoverride")
                        target.components.teleportedoverride:SetDestPositionFn(function(t, ...)
                            local targets = {}
                            for i, v in ipairs(AllPlayers) do
                                local othertrinket = chasni_getequippedtrinket(v)
                                if othertrinket == targettrinket then
                                    local pt = v:GetPosition()
                                    table.insert(targets, pt)
                                end
                            end
                            if #targets > 0 then
                                return targets[math.random(#targets)]
                            end
                            return defaultteletarget
                        end)
                        changed = true
                    end
                end
            end
            if inst._chasni_originalspell then
                returnval = inst._chasni_originalspell(inst, target, pos, caster, ...)
            end

            if changed then
                target:RemoveComponent("teleportedoverride")
            end
            return returnval
        end)
    end
end)

-- CC : add push event on leak to "boatleak" SetState and listener for auto repair to player >> [Perk] Trinket Slot > Trinket_8 || Hardened Rubber Bung
AddComponentPostInit("boatleak", function(self)
    local _SetState = self.SetState
    function self:SetState(state, skip_open, ...)
        if self.boat and state == "small_leak" or state == "med_leak" then
            if self.boat.components.walkableplatform then
                for k in pairs(self.boat.components.walkableplatform:GetPlayersOnPlatform()) do
                    if k:IsValid() then
                        k:PushEvent("chasni_leak_spawned_on_boat", { leak = self.inst })
                    end
                end
            end
        end
        return _SetState(self, state, skip_open, ...)
    end
end)
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("chasni_leak_spawned_on_boat", function(inst, data)
            local trinket = chasni_getequippedtrinket(inst)
            if trinket and trinket.prefab == "trinket_8" then
                local stacksize = chasni_gettrinketpoint(trinket,  0.5, 5)
                local waittime = 5.5 - stacksize
                data.leak:DoTaskInTime(waittime, function(inst)
                    data.leak.AnimState:PlayAnimation("leak_small_pst")
                    data.leak:DoTaskInTime(0.4, function(inst)
                        data.leak.components.boatleak:SetState("repaired")
                    end)
                end)
            end
        end)
    end
end)

-- CC : give xp to "sewing_kit" onsewn >> [Perk] Trinket Slot > Trinket_9 || Mismatched Buttons
AddPrefabPostInit("sewing_kit", function(inst)
    if TheWorld.ismastersim then
        if inst.components.sewing then
            local _onswen = inst.components.sewing.onsewn
            inst.components.sewing.onsewn = function(inst, target, doer, ...)
                local trinket = chasni_getequippedtrinket(doer)
                if trinket and trinket.prefab == "trinket_9" then
                    if doer.components.levelsystem then
                        local stacksize = chasni_gettrinketpoint(trinket,  10, 1000)
                        doer.components.levelsystem:xpDoDelta(math.random(1, stacksize), doer, false, true)
                    end
                end
                return _onswen(inst, target, doer, ...)
            end
        end
    end
end)

-- CC : remove negative aura from "sanityaura" >> [Perk] Trinket Slot > Trinket_25 || Air Unfreshener
AddComponentPostInit("sanityaura", function(self)
    local _GetAura = self.GetAura
    function self:GetAura(observer, ...)
        local defaultaura = _GetAura(self, observer, ...)
        local trinket = chasni_getequippedtrinket(observer)
        if trinket and trinket.prefab == "trinket_25" and defaultaura < 0 then
            defaultaura = 0
        end
        return defaultaura
    end
end)

-- CC : add hunger value on "edible" GetHunger >> [Perk] Trinket Slot > Trinket_17 || Bent Spork
AddComponentPostInit("edible", function(self)
    local _GetHunger = self.GetHunger
    function self:GetHunger(eater, ...)
        local defaulthunger = _GetHunger(self, eater, ...)
        local trinket = chasni_getequippedtrinket(eater)
        if trinket and trinket.prefab == "trinket_17" and defaulthunger > 0 then
            local stacksize = chasni_gettrinketpoint(trinket,  1, 15)
            defaulthunger = stacksize + defaulthunger
        end
        return defaulthunger
    end
end)
-- CC : add "extra_arrive_dist" to PICK PICKUP and COMBINESTACK actions >> [Perk] Trinket Slot > Trinket_20 || Back Scratcher
local function UpdateExtraArriveDist(action, trinketname)
    if not action.extra_arrive_dist then
        action.extra_arrive_dist = function() return 0 end
    end
    local _old_extra_arrive_dist = action.extra_arrive_dist
    local function ExtraArriveDist(doer, dest, ...)
        local defaultdist = _old_extra_arrive_dist(doer, dest, ...)
        local trinket = chasni_getequippedtrinket(doer)
        if trinket and trinket.prefab == trinketname then
            local stacksize = chasni_gettrinketpoint(trinket, 1, 20)
            return defaultdist + stacksize
        end
        return defaultdist
    end
    action.extra_arrive_dist = ExtraArriveDist
end
UpdateExtraArriveDist(GLOBAL.ACTIONS.PICK, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.PICKUP, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.COMBINESTACK, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.GIVE, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.GIVETOPLAYER, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.GIVEALLTOPLAYER, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.FEEDPLAYER, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.COOK, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.ADDFUEL, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.ADDWETFUEL, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.LIGHT, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.EXTINGUISH, "trinket_20")
UpdateExtraArriveDist(GLOBAL.ACTIONS.HARVEST, "trinket_20")

-- CC : add "extra_arrive_dist" to Basic actions >> [Perk] Trinket Slot > trinket_38 || Binoculars
UpdateExtraArriveDist(GLOBAL.ACTIONS.CASTSPELL, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.CAST_POCKETWATCH, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.START_CHANNELCAST, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.CASTSUMMON, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.CASTAOE, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.CAST_SPELLBOOK, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.USESPELLBOOK, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.CHOP, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.MINE, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.DIG, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.NET, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.HAMMER, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.TERRAFORM, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.TILL, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.ROW_FAIL, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.ROW, "trinket_38")
UpdateExtraArriveDist(GLOBAL.ACTIONS.PLAY, "trinket_38")

-- CC : change sanity reduction in "staffsanity" >> [Perk] Trinket Slot > Trinket_15 Trinket_16 || Bishops
AddComponentPostInit("staffsanity", function(self)
    local _DoCastingDelta = self.DoCastingDelta
    self.DoCastingDelta = function(self, amount, ...)
        local trinket = chasni_getequippedtrinket(self.inst)
        if amount < 0 and trinket then
            if trinket.prefab == "trinket_15" then
                amount = amount * -1
            elseif trinket.prefab == "trinket_16" then
                amount = amount * 2
            end
        end
        return _DoCastingDelta(self, amount, ...)
    end
end)
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:DoTaskInTime(.1,function()
            if not inst.components.staffsanity then
                inst:AddComponent("staffsanity")
                inst.components.staffsanity:SetMultiplier(1)
            end
        end)
    end
end)

-- CC : set Use to 0 in "finiteuses" >> [Perk] Trinket Slot > Trinket_16 || Black Bishop
AddComponentPostInit("finiteuses", function(self)
    local _Use = self.Use
    self.Use = function(self, num)
        if chasni_isMagicItem(self.inst.prefab) then
            local owner = self.inst and self.inst.components.inventoryitem and self.inst.components.inventoryitem:GetGrandOwner()
            if owner then
                local trinket = chasni_getequippedtrinket(owner)
                if num > 0 and trinket and trinket.prefab == "trinket_16" then
                    if math.random() <= 0.25 then
                        trinket.components.stackable:Get():Remove()
                    end
                    num = 0
                end
            end
        end
        return _Use(self, num)
    end
end)

-- CC : wall full heal "onrepaired" >> [Perk] Trinket Slot > Trinket_28 || White Rook
AddPrefabPostInitAny(function(inst)
    if TheWorld.ismastersim then
        if inst and inst:HasTag("wall") and string.sub(inst.prefab, 1, 5) == "wall_" then
            if inst.components.repairable then
                local old_onrepaired = inst.components.repairable.onrepaired
                inst.components.repairable.onrepaired = function(inst, doer, repair_item, ...)
                    old_onrepaired(inst, doer, repair_item, ...)
                    local trinket = chasni_getequippedtrinket(doer)
                    if trinket and trinket.prefab == "trinket_28" then
                        inst.components.health:SetPercent(1)
                    end
                end
            end
        end
    end
end)

-- CC : set wall workleft to 0 when worked >> [Perk] Trinket Slot > Trinket_29 || Black Rook
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("working", function(i, data)
            local trinket = chasni_getequippedtrinket(inst)
            if trinket and trinket.prefab == "trinket_29" and data.target and data.target:HasTag("wall") and string.sub(data.target.prefab, 1, 5) == "wall_" then
                local workable = data.target.components.workable
                workable.workleft = 0
                if inst.components.sanity then
                    local stacksize = chasni_gettrinketpoint(trinket,  5, 40)
                    inst.components.sanity:DoDelta(stacksize)
                end
            end
        end)
    end
end)

-- CC : add achievement on eat tea >> [Perk] Trinket Slot > Trinket_14 || Leaky Teacup
AddPrefabPostInit("sweettea", function(inst)
    if TheWorld.ismastersim and inst.components.edible then
        local old_OnEatenFn = inst.components.edible.oneaten
        inst.components.edible:SetOnEatenFn(function(inst, eater, ...)
            if old_OnEatenFn then
                old_OnEatenFn(inst, eater, ...)
            end
            local trinket = chasni_getequippedtrinket(eater)
            if trinket and trinket.prefab == "trinket_14" then
                trinket.components.stackable:Get():Remove()
                local pos = Vector3(eater.Transform:GetWorldPosition())
                local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 15, {"player"})
                for k,v in pairs(ents) do
                    v._teapartyactive = #ents + (v._teapartyactive or 0)
                    if v._teapartytask then
                        v._teapartytask:Cancel()
                        v._teapartytask = nil
                    end
                    v._teapartytask = v:DoTaskInTime(7, function()
                        v._teapartyactive = nil
                    end)
                end
            end

            if eater._teapartyactive then
                if _G.NOAWARDS ~= true and eater.components.allachivcoin then
                    SpawnPrefab("seffc").entity:SetParent(eater.entity)
                    eater.components.allachivcoin:coinDoDelta(eater._teapartyactive)
                    if _G.NOTIFICATION then
                        TheNet:Announce(eater:GetDisplayName().." gain "..eater._teapartyactive.." Achievement stars from attending tea party")
                    end
                end
                eater._teapartyactive = nil
            end
        end)
    end
end)

-- CC : set wall workleft to 0 when worked >> [Perk] Trinket Slot > Trinket_19 || Unbalanced Top
local GEM_CHANCE =
{
    yellowgem = 0.08,
    orangegem = 0.08,
    greengem = 0.08,
    purplegem = 0.15,
    redgem = 0.3,
    bluegem = 0.3,
    opalpreciousgem = 0.01,
}
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("finishedwork", function(i, data)
            local trinket = chasni_getequippedtrinket(inst)
            if trinket and trinket.prefab == "trinket_19" and data.target then
                if data.action == ACTIONS.MINE then
                    local stacksize = chasni_gettrinketpoint(trinket,  0.04, 1)
                    if math.random() <= stacksize then
                        local product = weighted_random_choice(GEM_CHANCE)
                        local prd = SpawnPrefab(product)
                        local pt = Vector3(data.target.Transform:GetWorldPosition()) + Vector3(0,2,0)
                        prd.Transform:SetPosition(pt:Get())
                        local down = TheCamera:GetDownVec()
                        local angle = math.atan2(down.z, down.x) + (math.random()*60)*DEGREES
                        prd.Physics:SetVel(math.cos(angle), math.random(), math.sin(angle))
                    end
                end
            end
        end)
    end
end)

-- CC : Open container while riding >> [Perk] Trinket Slot > Trinket_18 || Toy Trojan Horse
AddComponentAction("SCENE", "container", function(inst, doer, actions, right)
    if not table.contains(actions, ACTIONS.RUMMAGE) then
        local isridingwithtrinket = doer.replica.rider and doer.replica.rider:IsRiding() and doer:HasTag("enchantmemento_trinket_18")
        if not inst:HasTag("burnt")
                and inst.replica.container:CanBeOpened()
                and doer.replica.inventory
                and (not inst:HasTag("oceantrawler") or not inst:HasTag("trawler_lowered"))
                and ((not (doer.replica.rider and doer.replica.rider:IsRiding())) or isridingwithtrinket) then
            table.insert(actions, ACTIONS.RUMMAGE)
        end
    end
end)

-- CC : add honey_trail slow resistant >> [Perk] Trinket Slot > Trinket_23 || Shoehorn
AddComponentPostInit("locomotor", function(locomotor)
    local _PushTempGroundSpeedMultiplier = locomotor.PushTempGroundSpeedMultiplier
    function locomotor:PushTempGroundSpeedMultiplier(...)
        if locomotor.inst:HasTag("enchantmemento_trinket_23") then
            return
        end
        return _PushTempGroundSpeedMultiplier(locomotor, ...)
    end
end)

-- CC : set Cursable IsCursable to false >> [Perk] Trinket Slot > trinket_34 || Monkey Paw
AddComponentPostInit("cursable", function(cursable)
    local _IsCursable = cursable.IsCursable
    function cursable:IsCursable(item, ...)
        if item.prefab == "cursed_monkey_token" then
            local trinket = chasni_getequippedtrinket(cursable.inst)
            if trinket and trinket.prefab == "trinket_34" then
                return false
            end
        end
        return _IsCursable(cursable, item, ...)
    end
end)

-- CC : share healer Heal >> [Perk] Trinket Slot > trinket_35 || Empty Elixir
AddComponentPostInit("healer", function(healer)
    local _Heal = healer.Heal
    function healer:Heal(target, doer, ...)
        local retval = _Heal(healer, target, doer, ...)
        if target == doer then
            local trinket = chasni_getequippedtrinket(target)
            if trinket and trinket.prefab == "trinket_35" then
                local pos = Vector3(target.Transform:GetWorldPosition())
                local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 7, {"player"})
                for _, v in pairs(ents) do
                    if v ~= target and v.components.health then
                        local stacksize = chasni_gettrinketpoint(trinket, 0.05, 0.75)
                        local sharedheal = healer.health * (0.25 + stacksize)
                        v.components.health:DoDelta(sharedheal, false, trinket.prefab)
                    end
                end
            end
        end
        return retval
    end
end)

-- CC : set Cursable IsCursable to false >> [Perk] Trinket Slot > trinket_40 || Snail Scale
AddComponentPostInit("weighable", function(weighable)
    local _SetPlayerAsOwner = weighable.SetPlayerAsOwner
    function weighable:SetPlayerAsOwner(owner, ...)
        local retval = _SetPlayerAsOwner(weighable, owner, ...)
        local trinket = chasni_getequippedtrinket(owner)
        if trinket and trinket.prefab == "trinket_40" then
            local stacksize = chasni_gettrinketpoint(trinket, 0.025, 1)
            weighable:SetWeight(Lerp(weighable.min_weight, weighable.max_weight, stacksize + (1 - stacksize) * math.random()))
        end
        return retval
    end
end)

-- CC : give more multiplier to FuelMaster BonusMult >> [Perk] Trinket Slot > trinket_41 || Goop Canister
AddComponentPostInit("fuelmaster", function(fuelmaster)
    local _GetBonusMult = fuelmaster.GetBonusMult
    function fuelmaster:GetBonusMult(...)
        local retval = _GetBonusMult(fuelmaster, ...)
        local trinket = chasni_getequippedtrinket(fuelmaster.inst)
        if trinket and trinket.prefab == "trinket_41" then
            local stacksize = chasni_gettrinketpoint(trinket, 0.5, 9)
            retval = retval * (1 + stacksize)
        end
        return retval
    end
end)

AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:DoTaskInTime(.1,function()
            if not inst.components.fuelmaster then
                inst:AddComponent("fuelmaster")
            end
        end)
    end
end)

-- CC : trinketslot container HUD placement
local ContainerWidget = require("widgets/containerwidget")
local _Open = ContainerWidget.Open
function ContainerWidget:Open(container, doer, ...)
    local widget = container.replica.container:GetWidget()
    _Open(self, container, doer, ...)
    if doer and widget.animbank == "ui_chasni_trinket_1x1" then
        self:SetHAnchor(ANCHOR_LEFT)
        self:SetVAnchor(ANCHOR_TOP)
        local mainbutton = ThePlayer and ThePlayer.HUD and ThePlayer.HUD.controls
                and ThePlayer.HUD.controls.uiachievement
                and ThePlayer.HUD.controls.uiachievement.mainbutton

        local pos = mainbutton and mainbutton:GetPosition()
        if pos then
            local w, _ = TheSim:GetScreenSize()
            local scale_factor = w / 2560
            local size = (64 * scale_factor) / 2
            self:SetPosition(pos.x - size, pos.y - size, 0)
            self:SetScale(1 * scale_factor,1 * scale_factor)
        end
    end
end

-- CC : instantly unfreeze >> [Perk] Trinket Slot > trinket_46 || Broken Hairdryer
AddPlayerPostInit(function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("freeze", function(inst_)
            if inst_.components.freezable then
                local trinket = chasni_getequippedtrinket(inst_)
                if trinket and trinket.prefab == "trinket_46" and inst_.components.freezable:IsFrozen() then
                    inst_:DoTaskInTime(0.5, function(inst__)
                        inst__.components.freezable:Unfreeze()
                    end)
                end
            end
        end)
    end
end)