GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

require "constants/achievementdata"
require "constants/achievementlistdata"
require "functions/helperfunctions"

-- CC : add "lightning" achievement counter >> [Achievement] HURT Get hit by lightning
AddComponentPostInit("playerlightningtarget", function(self)
    local _DoStrike = self.DoStrike
    function self:DoStrike(...)
        _DoStrike(self, ...)
        if self.inst and self.inst.components.allachivevent then
            self.inst.components.allachivevent:CheckAchievement(self.inst, "lightning")
        end
        if self.inst.chasni_playerlighningstruck then
            self.inst.chasni_playerlighningstruck()
        end
    end
end)

-- CC : add all work achievement and XP for waxwell shadowworker || book_voker
AddPrefabPostInit("shadowworker", function(inst)
    if TheWorld.ismastersim then
        inst:ListenForEvent("finishedwork", function(i, data)
            if inst.components.follower then
                local leader = inst.components.follower.leader
                if leader and leader.components.allachivevent then
                    if data.action then
                        if data.action == ACTIONS.CHOP then
                            leader.components.allachivevent:CountAchievement(leader, "chopmaster")
                        end
                        if data.action == ACTIONS.DIG and data.target:HasTag("stump") then
                            leader.components.allachivevent:CountAchievement(leader, "chopmaster")
                        end
                        if data.action == ACTIONS.MINE then
                            leader.components.allachivevent:CountAchievement(leader, "minemaster")
                        end
                    end
                end
                if leader and leader.components.levelsystem then
                    if _G.WORKXP ~= true then return end
                    leader.components.levelsystem:xpDoDelta(2, leader)
                end
            end
        end)
        -- book_voker
        inst:ListenForEvent("working", function(i, data)
            if inst.components.follower then
                local leader = inst.components.follower.leader
                if leader and leader.components.inventory and leader.components.inventory:EquipHasTag("book_voker") and leader.components.allachivcoin then
                    local workable = data.target and data.target.components.workable
                    if workable then
                        if leader.components.allachivcoin.minefaster and workable.action == ACTIONS.MINE then
                            workable.workleft = 0
                        end
                        if leader.components.allachivcoin.chopfaster and workable.action == ACTIONS.CHOP then
                            workable.workleft = 0
                        end
                    end
                end
            end
        end)
    end
end)

-- CC : add "plantmaster" achievement counter >> [Achievement] Work Plant in farm
-- CC : add xp to Planting Farm >> [LevelSystem]
local function DoFarmCheck(seed, planter)
    if planter and planter.components.allachivevent then
        planter.components.allachivevent:CountAchievement(planter, "plantmaster")
    end
    if planter and planter.components.levelsystem then
        if _G.PLANTXP == true then
            local xpmult = seed.prefab == "seeds" and 5 or 15
            if planter.prefab == "wormwood" then
                xpmult = xpmult * 5
            end
            planter.components.levelsystem:xpDoDelta(xpmult, planter, false, true)
        end
    end
end
AddComponentPostInit("farmplantable", function(farmplantable)
    local _Plant = farmplantable.Plant
    farmplantable.Plant = function(self, target, planter, ...)
        DoFarmCheck(self.inst, planter)

        return _Plant(self, target, planter, ...)
    end
end)
-- CC : add xp to Planting Farm as deployable >> [LevelSystem]
AddComponentPostInit("deployable", function(deployable)
    local _Deploy = deployable.Deploy
    deployable.Deploy = function(self, pt, deployer, rot, ...)
        if self.inst:HasTag("deployedfarmplant") then
            DoFarmCheck(self.inst, deployer)
        end

        return _Deploy(self, pt, deployer, rot, ...)
    end
end)

-- CC : add "cookmaster" achievement counter to COOK ACTION >> [Achievement] WORK : Cook X times
-- CC : add "foodwarly" achievement list check to COOK ACTION >> [Achievement] FOOD : Cook warly food
-- CC : add "cookfaster" perk to COOK ACTION >> [Perk] Instant Cook
-- CC : add xp to COOK ACTION >> [LevelSystem]
-- CC : add "trinket_21" buff xp on COOK ACTION >> [Perk] Trinket Slot > Trinket_21 || Beaten Beater
local old_cook_fn = ACTIONS.COOK.fn
ACTIONS.COOK.fn = function(act, ...)
    local result = old_cook_fn(act)
    local stewer = act.target.components.stewer
    if result and stewer then
        local allachivevent = act.doer.components.allachivevent
        if allachivevent then
            allachivevent:CountAchievement(act.doer, "cookmaster")

            -- foodwarly
            if allachivevent.foodwarly ~= true and stewer.product then
                allachivevent:RemoveListAchievement(act.doer, "foodwarly", stewer.product)
            end
        end

        if act.doer and act.doer.components.levelsystem then
            if _G.COOKXP == true then
                local xpmult = 6
                if act.doer.components.trinketowner then
                    local trinket = chasni_getequippedtrinket(act.doer)
                    if trinket and trinket.prefab == "trinket_21" then
                        local stacksize = chasni_gettrinketpoint(trinket, 2, 24)
                        xpmult = xpmult + stacksize
                    end
                end
                if act.doer.prefab == "warly" then
                    xpmult = xpmult * 5
                end
                act.doer.components.levelsystem:xpDoDelta(xpmult, act.doer, false, true)
            end
        end

        local allachivcoin = act.doer.components.allachivcoin
        if allachivcoin and allachivcoin.cookfaster and stewer.task then
            local fn = stewer.task.fn
            stewer.task:Cancel()
            fn(act.target, stewer)
        end
    end
    return result
end

-- CC : add "honeymaster" achievement counter >> [Achievement] Work Harvest beebox
AddPrefabPostInit("beebox", function(inst)
    if TheWorld.ismastersim then
        local old_onharvest = inst.components.harvestable.onharvestfn
        inst.components.harvestable:SetOnHarvestFn(function(inst, picker, produce, ...)
            if picker and picker.components.allachivevent and produce >= inst.components.harvestable.maxproduce then
                picker.components.allachivevent:CountAchievement(picker, "honeymaster")
            end
            return old_onharvest(inst, picker, produce, ...)
        end)
    end
end)

-- CC : add "jerkymaster" achievement counter >> [Achievement] Work Harvest drying rack
AddComponentPostInit("dryer", function(self)
    local _Harvest = self.Harvest
    self.Harvest = function(self, harvester, ...)
        local retval = _Harvest(self, harvester, ...)
        if retval and harvester and harvester.components.allachivevent then
            harvester.components.allachivevent:CountAchievement(harvester, "jerkymaster")
        end
        return retval
    end
end)

-- CC : add "flowermaster" achievement counter >> [Achievement] Work Plant butterfly
AddPrefabPostInit("butterfly", function(inst)
    if TheWorld.ismastersim then
        local old_ondeploy = inst.components.deployable.ondeploy
        inst.components.deployable.ondeploy = function(inst, pt, deployer, ...)
            if deployer and deployer.components.allachivevent then
                deployer.components.allachivevent:CountAchievement(deployer, "flowermaster")
            end
            return old_ondeploy(inst, pt, deployer, ...)
        end
    end
end)

-- CC : add "fertilize" achievement counter >> [Achievement] Work Fertilize
AddComponentPostInit("fertilizer", function(self)
    local _OnApplied = self.OnApplied
    self.OnApplied = function(self, doer, target, ...)
        _OnApplied(self, doer, target, ...)
        if doer and doer.components.allachivevent then
            doer.components.allachivevent:CountAchievement(doer, "fertilizemaster")
        end
    end
end)

-- CC : add "fertilize big tree" achievement counter >> [Achievement] Work Fertilize big tree
AddComponentPostInit("treegrowthsolution", function(self)
    local _GrowTarget = self.GrowTarget
    self.GrowTarget = function(self, target, ...)
        local doer = self.inst.components.inventoryitem:GetGrandOwner()
        local returnval = _GrowTarget(self, target, ...)
        if returnval and target and target.prefab == "oceantree" and doer and doer.components.allachivevent then
            doer.components.allachivevent:CountAchievement(doer, "fertilizebigmaster")
        end
        return returnval
    end
end)

-- CC : add "wallmaster" achievement counter >> [Achievement] Work Build and Upgrade Wall
AddPrefabPostInitAny(function(inst)
    if TheWorld.ismastersim then
        if inst and inst:HasTag("wallbuilder") and string.sub(inst.prefab, 1, 5) == "wall_" then
            if inst.components.deployable then
                local old_ondeploy = inst.components.deployable.ondeploy
                inst.components.deployable.ondeploy = function(inst, pt, deployer, ...)
                    if deployer.components.allachivevent then
                        deployer.components.allachivevent:CountAchievement(deployer, "wallmaster")
                    end
                    if old_ondeploy then
                        old_ondeploy(inst, pt, deployer, ...)
                    end
                end
            end
        end
    end
end)
AddPrefabPostInitAny(function(inst)
    if TheWorld.ismastersim then
        if inst and inst:HasTag("wall") and string.sub(inst.prefab, 1, 5) == "wall_" then
            if inst.components.repairable then
                local old_onrepaired = inst.components.repairable.onrepaired
                inst.components.repairable.onrepaired = function(inst, doer, repair_item, ...)
                    if doer.components.allachivevent then
                        doer.components.allachivevent:CountAchievement(doer, "wallmaster")
                    end
                    if old_onrepaired then
                        old_onrepaired(inst, doer, repair_item, ...)
                    end
                end
            end
        end
    end
end)

-- CC : add "tumbleweed" achievement counter >> [Achievement] Work Pick tumbleweed
AddPrefabPostInit("tumbleweed", function(inst)
    if TheWorld.ismastersim then
        local old_onpicked = inst.components.pickable.onpickedfn
        inst.components.pickable.onpickedfn = function(inst, picker, ...)
            if picker and picker.components.allachivevent then
                picker.components.allachivevent:CountAchievement(picker, "picktumbleweed")
            end
            return old_onpicked(inst, picker, ...)
        end
    end
end)

-- CC : add "equipingkrampussack" achievement checker >> [Achievement] Have equipingkrampussack
AddPrefabPostInit("krampus_sack", function(inst)
    if TheWorld.ismastersim then
        local _onequipfn = inst.components.equippable.onequipfn
        inst.components.equippable:SetOnEquip(function(inst, owner, ...)
            _onequipfn(inst, owner, ...)
            if owner.components.allachivevent then
                owner.components.allachivevent:CheckAchievement(owner, "equipingkrampussack")
            end
        end)
    end
end)

-- CC : add "daywalker" and "daywalker2" achievement checker >> [Achievement] Slay Werepigs
local function ModifyDaywalker(prefab, achname)
    AddPrefabPostInit(prefab, function(inst)
        if TheWorld.ismastersim then
            local _MakeDefeated = inst.MakeDefeated
            inst.MakeDefeated = function(inst_, ...)
                local players = chasni_getassistplayers(inst_)
                for _, v in pairs(players) do
                    v.components.allachivevent[achname] = true
                    if v.components.allachivevent.werepigs1 and v.components.allachivevent.werepigs2 and not v.components.allachivevent.werepigs then
                        v.components.allachivevent:CheckAchievement(v, "werepigs")
                    end
                end
                return _MakeDefeated(inst_, ...)
            end
        end
    end)
end

ModifyDaywalker("daywalker", "werepigs1")
ModifyDaywalker("daywalker2", "werepigs2")

-- CC : add "pigkingtrading" achievement counter >> [Achievement] Trader
AddPrefabPostInit("pigking", function(self)
    if TheWorld.ismastersim then
        local _OnGivenItem = self.components.trader.onaccept
        self.components.trader.onaccept = function(inst, giver, item, ...)
            if string.sub(item.prefab, 1, 8) == "trinket_" then
                if giver.components.allachivevent then
                    giver.components.allachivevent:CountAchievement(giver, "pigkingtrading")
                end
            end
            return _OnGivenItem(inst, giver, item, ...)
        end
    end
end)

-- CC : add "icetrading" achievement counter >> [Achievement] Trader but Cold
local function addtradingcounter(inst)
    if inst.components.trader then
        local _onaccept = inst.components.trader.onaccept
        inst.components.trader.onaccept = function(inst, giver, item, ...)
            if item.components.weighable and item.components.weighable:GetWeightPercent() >= TUNING.WEIGHABLE_HEAVY_WEIGHT_PERCENT then
                if giver.components.allachivevent then
                    giver.components.allachivevent:CountAchievement(giver, "icetrading")
                end
            end
            return _onaccept and _onaccept(inst, giver, item, ...) or nil
        end
    end
end
AddPrefabPostInit("sharkboi", function(inst)
    if TheWorld.ismastersim then
        local _MakeTrader = inst.MakeTrader
        inst.MakeTrader = function(inst, ...)
            local returnval = _MakeTrader and _MakeTrader(inst, ...) or nil
            addtradingcounter(inst)
            return returnval
        end
        addtradingcounter(inst)
    end
end)

-- CC : add "pearltrading" achievement counter >> [Achievement] She Sells Seashells
AddPrefabPostInit("hermitcrab", function(self)
    if TheWorld.ismastersim then
        local _onaccept = self.components.trader.onaccept
        self.components.trader.onaccept = function(inst, giver, item, ...)
            if not item:HasTag("oceanfish") then
                if giver.components.allachivevent then
                    giver.components.allachivevent:CountAchievement(giver, "pearltrading")
                end
            end
            return _onaccept and _onaccept(inst, giver, item, ...) or nil
        end
    end
end)

-- CC : add "wagstafftrading" achievement counter >> [Achievement] Reliable Assistant
AddPrefabPostInit("wagstaff_npc", function(self)
    if TheWorld.ismastersim then
        local _onaccept = self.components.trader.onaccept
        self.components.trader.onaccept = function(inst, giver, item, ...)
            if giver.components.allachivevent then
                giver.components.allachivevent:CountAchievement(giver, "wagstafftrading")
            end
            return _onaccept and _onaccept(inst, giver, item, ...) or nil
        end
    end
end)

-- CC : add "feedwebber" achievement counter >> [Achievement] Food Switcherdoodle
local function spiderinit(inst)
    inst:ListenForEvent("mutate", function(inst)
        if inst.mutator_giver then
            local feeder = inst.mutator_giver
            local newspider = inst.mutation_target
            feeder.components.allachivevent:RemoveListAchievement(feeder, "feedwebber", newspider)
        end
    end)
end
AddPrefabPostInit("spider", spiderinit)
AddPrefabPostInit("spider_hider", spiderinit)
AddPrefabPostInit("spider_warrior", spiderinit)
AddPrefabPostInit("spider_spitter", spiderinit)
AddPrefabPostInit("spider_dropper", spiderinit)
AddPrefabPostInit("spider_moon", spiderinit)
AddPrefabPostInit("spider_healer", spiderinit)
AddPrefabPostInit("spider_water", spiderinit)

-- CC : add "bernie" achievement checker >> [Achievement] Transform Bernie
AddPrefabPostInit("bernie_active", function(inst)
    local oldGoBig = inst.GoBig
    inst.GoBig = function(inst, ...)
        if inst._leader == nil then
            local rangesq = 30 * 30
            local x, y, z = inst.Transform:GetWorldPosition()
            local my_platform = inst:GetCurrentPlatform()
            for i, v in ipairs(AllPlayers) do
                if v.components.sanity:IsCrazy() and v.entity:IsVisible() and my_platform == v:GetCurrentPlatform() then
                    local distsq = v:GetDistanceSqToPoint(x, y, z)
                    if distsq < rangesq then
                        rangesq = distsq
                        inst._leader = v
                    end
                end
            end
        end
        if inst._leader and inst._leader:GetDisplayName() then
            if inst._leader.components.allachivevent then
                inst._leader.components.allachivevent:CheckAchievement(inst._leader, "bernie")
            end
        end
        oldGoBig(inst, ...)
    end
end)

-- CC : add "dodgecharlie" achievement counter >> [Achievement] Dodge Charlie
AddPrefabPostInit("winona", function(inst)
    inst:ListenForEvent("resistedgrue", function(inst)
        if inst and inst.components.allachivevent then
            inst.components.allachivevent:CountAchievement(inst, "dodgecharlie")
        end
    end)
end)

-- CC : add "vilewormwood" achievement counter >> [Achievement] Vile Wormwood
AddPrefabPostInit("wormwood", function(inst)
    inst:ListenForEvent("plantkilled", function(src, data)
        if data.doer then
            local distsq = inst:GetDistanceSqToPoint(data.pos)
            if distsq < 100 then
                if data.doer and data.doer.components.allachivevent then
                    data.doer.components.allachivevent:CountAchievement(data.doer, "vilewormwood")
                end
            end
        end
    end, TheWorld)
end)

-- CC : add waterbaloon achievement counter >> [Achievement] Vile waterbaloon
AddPrefabPostInit("waterballoon", function(inst)
    if inst.components.complexprojectile then
        local old_onhitfn = inst.components.complexprojectile.onhitfn
        inst.components.complexprojectile:SetOnHit(function (inst, attacker, target, ...)
            if attacker and attacker.components.allachivevent and not attacker.components.allachivevent.waterballoon then
                if attacker:HasTag("player") then
                    local pos = Vector3(inst.Transform:GetWorldPosition())
                    local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 2, {"player"})
                    for k,v in pairs(ents) do
                        if attacker and attacker.components.allachivevent then
                            attacker.components.allachivevent:CountAchievement(attacker, "waterballoon")
                        end
                    end
                end
            end
            old_onhitfn(inst, attacker, target, ...)
        end)
    end
end)

-- CC : add "pipspook" achievement counter >> [Achievement] Misc Help Pipspook
AddPrefabPostInit("smallghost", function(inst)
    local oldPickupToy = inst.PickupToy
    inst.PickupToy = function(inst, toy, ...)
        local pos = Vector3(toy.Transform:GetWorldPosition())
        local ents = TheSim:FindEntities(pos.x,pos.y,pos.z, 15, {"player"})
        for k,v in pairs(ents) do
            if v.prefab == "wendy" then
                if v and v.components.allachivevent then
                    v.components.allachivevent:CountAchievement(v, "pipspook")
                end
            end
        end
        oldPickupToy(inst, toy, ...)
    end
end)

-- CC : add "sewing" achievement checker >> [Achievement] Misc Sew things
AddComponentPostInit("sewing", function(self)
    local _DoSewing = self.DoSewing
    self.DoSewing = function(self, target, doer, ...)
        local returnval = _DoSewing(self, target, doer, ...)
        if returnval and doer and doer.components.allachivevent then
            doer.components.allachivevent:CheckAchievement(doer, "sewing")
        end
        return returnval
    end
end)

-- CC : add "sittable" achievement checker >> [Achievement] Misc Sit
AddComponentPostInit("sittable", function(self)
    local _SetOccupier = self.SetOccupier
    self.SetOccupier = function(self, occupier, ...)
        _SetOccupier(self, occupier, ...)
        if occupier and occupier.components.allachivevent then
            occupier.components.allachivevent:CheckAchievement(occupier, "sitting")
        end
    end
end)

-- CC : add "cotlfirepit" achievement checker >> [Achievement] Misc COTL
AddPrefabPostInit("rabbit", function(inst)
    if TheWorld.ismastersim then
        local old_oncooked = inst.components.cookable.oncooked
        inst.components.cookable.oncooked = function(inst, cooker, chef, ...)
            old_oncooked(inst, cooker, chef, ...)
            if cooker and cooker.prefab == "cotl_tabernacle_level3" and chef and chef.components.allachivevent then
                chef.components.allachivevent:CheckAchievement(chef, "sacrificecotl")
            end
        end
    end
end)

-- CC : add "hitstagehand" achievement checker >> [Achievement] Misc COTL
AddPrefabPostInit("stagehand", function(inst)
    if TheWorld.ismastersim then
        if inst.components.workable then
            local old_onwork = inst.components.workable.onwork
            inst.components.workable:SetOnWorkCallback(function(inst, worker, ...)
                if inst.sg and inst.sg.mem and worker and worker.components.allachivevent then
                    if inst.sg.mem.hits_left and inst.sg.mem.hits_left <= 1 and worker and worker.components.allachivevent then
                        worker.components.allachivevent:CheckAchievement(worker, "hitstagehand")
                    end
                end
                return old_onwork and old_onwork(inst, worker, ...) or nil
            end)
        end
    end
end)

-- CC : add "onputininventory" listener for Have achievement checker >> [Achievement] Have
local function OnPutInInventory(inst, owner, achievement_key, items)
    local allachiv = owner.components.allachivevent
    if allachiv and not allachiv[achievement_key] then
        local counts = {}
        local has_all = true

        for _, item in ipairs(items) do
            local has, count = owner.components.inventory:Has(item, ach_lists[achievement_key].current or 1)
            counts[#counts + 1] = count
            has_all = has_all and has
        end

        if ach_lists[achievement_key].current then
            local min_count = #counts > 0 and math.min(unpack(counts)) or 0
            allachiv[achievement_key .. "amount"] = math.min(min_count, ach_lists[achievement_key].current)
        end
        if has_all then
            allachiv:CheckAchievement(owner, achievement_key)
        end
    end
end

local function SetupPrefabHave(prefab, achievement_key, items)
    AddPrefabPostInit(prefab, function(inst)
        if TheWorld.ismastersim and inst.components.inventoryitem then
            local old_OnPutInInventoryFn = inst.components.inventoryitem.onputininventoryfn
            inst.components.inventoryitem:SetOnPutInInventoryFn(function(inst_, owner, ...)
                local delay = achievement_key == "cursedtrinket" and 3 or 0
                inst_:DoTaskInTime(delay, function()
                    OnPutInInventory(inst_, owner, achievement_key, items)
                end)
                if old_OnPutInInventoryFn then
                    return old_OnPutInInventoryFn(inst_, owner, ...)
                end
            end)
        end
    end)
end

local log_items = {"log", "cutgrass", "twigs"}
for _, item in ipairs(log_items) do
    SetupPrefabHave(item, "logs", log_items)
end

local rock_items = {"rocks", "flint"}
for _, item in ipairs(rock_items) do
    SetupPrefabHave(item, "rocks", rock_items)
end

local spore_items = {"spore_small", "spore_medium", "spore_tall"}
for _, item in ipairs(spore_items) do
    SetupPrefabHave(item, "spore", spore_items)
end

local cursed_items = {"cursed_monkey_token"}
for _, item in ipairs(cursed_items) do
    SetupPrefabHave(item, "cursedtrinket", cursed_items)
end

local rabbit_items = {"rabbitking_lucky"}
for _, item in ipairs(rabbit_items) do
    SetupPrefabHave(item, "luckyrabbit", rabbit_items)
end

-- CC : add "darkheart" achievement counter >> [Achievement] HAVE Possessed Shadow Atrium
AddComponentPostInit("trap", function(self)
    local _Harvest = self.Harvest
    function self:Harvest(doer, ...)
        local allachiv = doer and doer.components.allachivevent
        if allachiv and allachiv.darkheart ~= true then
            if self.lootprefabs ~= nil then
                for i, v in ipairs(self.lootprefabs) do
                    if v == "shadowheart_infused" then
                        doer.components.allachivevent:CheckAchievement(doer, "darkheart")
                        break
                    end
                end
            end
        end
        return _Harvest(self, doer, ...)
    end
end)

-- CC : add "OceanFishing" achievement counter >> [Achievement] HAVE Fish different oceanfish
AddComponentPostInit("oceanfishingrod", function(self)
    local _CatchFish = self.CatchFish
    function self:CatchFish(...)
        local allachiv = self.fisher and self.fisher.components.allachivevent
        if allachiv and allachiv.oceanfish ~= true and self.target and self.target.components.oceanfishable then
            allachiv:AddListAchievement(self.fisher, "oceanfish", self.target.prefab)
        end
        return _CatchFish(self, ...)
    end
end)

-- CC : add "aquarium" achievement checker >> [Achievement] Misc Functional Aquarium
AddPrefabPostInit("gelblob_storage", function(inst)
    if TheWorld.ismastersim then
        if inst.components.inventoryitemholder then
            local old_onitemgivenfn = inst.components.inventoryitemholder.onitemgivenfn
            inst.components.inventoryitemholder:SetOnItemGivenFn(function(inst_, item, giver, ...)
                if giver and giver.components.allachivevent and ((item.prefab == "oceanfish_small_8_inv" and TheWorld.state.iswinter) or (item.prefab == "oceanfish_medium_8_inv" and TheWorld.state.issummer)) then
                    giver.components.allachivevent:CheckAchievement(giver, "aquarium")
                end
                if old_onitemgivenfn then
                    return old_onitemgivenfn(inst_, item, giver, ...)
                end
            end)
        end
    end
end)