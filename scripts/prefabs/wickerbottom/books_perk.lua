local assets =
{
    book_gather = {
        Asset("ANIM", "anim/swap_book_gather.zip"),
        Asset("ANIM", "anim/book_gather.zip"),
        Asset("ATLAS", "images/inventoryimages/book_gather.xml"),
        Asset("IMAGE", "images/inventoryimages/book_gather.tex"),
    },
    book_teleport = {
        Asset("ANIM", "anim/swap_book_teleport.zip"),
        Asset("ANIM", "anim/book_teleport.zip"),
        Asset("ATLAS", "images/inventoryimages/book_teleport.xml"),
        Asset("IMAGE", "images/inventoryimages/book_teleport.tex"),
    },
    book_shield = {
        Asset("ANIM", "anim/swap_book_shield.zip"),
        Asset("ANIM", "anim/book_shield.zip"),
        Asset("ATLAS", "images/inventoryimages/book_shield.xml"),
        Asset("IMAGE", "images/inventoryimages/book_shield.tex"),
    },
    book_shadow = {
        Asset("ANIM", "anim/swap_book_shadow.zip"),
        Asset("ANIM", "anim/book_shadow.zip"),
        Asset("ATLAS", "images/inventoryimages/book_shadow.xml"),
        Asset("IMAGE", "images/inventoryimages/book_shadow.tex"),
    },
    book_lunar = {
        Asset("ANIM", "anim/swap_book_lunar.zip"),
        Asset("ANIM", "anim/book_lunar.zip"),
        Asset("ATLAS", "images/inventoryimages/book_lunar.xml"),
        Asset("IMAGE", "images/inventoryimages/book_lunar.tex"),
    },
    book_voker = {
        Asset("ANIM", "anim/swap_book_voker.zip"),
        Asset("ANIM", "anim/swap_book_invoker.zip"),
        Asset("ANIM", "anim/book_voker.zip"),
        Asset("ATLAS", "images/inventoryimages/book_voker.xml"),
        Asset("IMAGE", "images/inventoryimages/book_voker.tex"),
        Asset("SOUNDPACKAGE", "sound/chasjoker.fev"),
        Asset("SOUND", "sound/chasjoker.fsb"),
    },
}

-- book_gather
local function dopuff(inst)
    local fx = SpawnPrefab("small_puff")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx.Transform:SetScale(1.1, 1.1, 1.1)
end

local function trypicking(inst, reader)
    if inst.components.pickable and inst.components.pickable:CanBePicked() then
        inst.components.pickable:Pick(reader)
        dopuff(inst)
    elseif inst.components.harvestable and inst.components.harvestable:CanBeHarvested() then 
        inst.components.harvestable:Harvest(reader)
        dopuff(inst)
    elseif inst.components.inventoryitem and inst.components.inventoryitem.canbepickedup == true then
        reader.components.inventory:GiveItem(inst)
        dopuff(inst)
    end
end

--book tele
local function Appear(target)
    target.sg:GoToState(target:HasTag("playerghost") and "appear" or "doshortaction")
    target:Show()
end

local function TeleEffect(target)
    SpawnPrefab("statue_transition_2").Transform:SetPosition(target.Transform:GetWorldPosition())
    SpawnPrefab("spawn_fx_medium").Transform:SetPosition(target.Transform:GetWorldPosition())
    if target.DynamicShadow then
        target.DynamicShadow:Enable(true)
    end
end

local function TeleportTime(target)
    local x, y, z = target.Transform:GetWorldPosition()
    local telebases = FindNearestActiveTelebase(x, y, z, nil, 1)
    if telebases then
        local teleport = telebases:GetPosition()
        target.Transform:SetPosition(teleport.x, 0, teleport.z)
        target:SnapCamera()
        target:ScreenFade(true, 2)
        target:DoTaskInTime(1.8, TeleEffect)
    else
        target:SnapCamera()
        target:ScreenFade(true, 2)
        target:DoTaskInTime(1.8, TeleEffect)
    end
end

-- book_shield
local SHIELD_DURATION = chasni_getitemconfig("book_shield", "DUR") or 7
local function fxanim(inst, data)
    inst.chasniForceShield_fx.AnimState:PlayAnimation("hit")
    inst.chasniForceShield_fx.AnimState:PushAnimation("idle_loop")
end

local function removeshield_fn(inst)
    if inst.chasniForceShield_fx then
        inst.chasniForceShield_fx:kill_fx()
        inst.chasniForceShield_fx = nil
    end
    if inst.chasniForceShield_fx_task then
        inst.chasniForceShield_fx_task:Cancel()
        inst.chasniForceShield_fx_task = nil
    end
    inst.forceshield_counter = nil
    inst:RemoveEventCallback("attacked", fxanim)
    inst:RemoveTag("chasniForceShield")
end

local giveshield = function(inst, reader)
    if not inst:HasTag("chasniForceShield") and inst.forceshield_counter == nil and inst.chasniForceShield_fx_task == nil then
        inst:AddTag("chasniForceShield")
        inst.chasniForceShield_fx = SpawnPrefab("forcefieldfx")
        inst.chasniForceShield_fx.entity:SetParent(inst.entity)
        inst.chasniForceShield_fx.Transform:SetPosition(0, 0.2, 0)
        inst:ListenForEvent("attacked", fxanim)

        inst.forceshield_counter = SHIELD_DURATION
        inst.chasniForceShield_fx_task = inst:DoPeriodicTask(1, function(inst)
            if inst.forceshield_counter and inst.forceshield_counter > 0 then
                inst.forceshield_counter = inst.forceshield_counter -1
            elseif inst.forceshield_counter == nil or inst.forceshield_counter <= 0 then
                removeshield_fn(inst)
            end
        end)
    elseif inst:HasTag("chasniForceShield") and inst.forceshield_counter and inst.chasniForceShield_fx_task then
        inst.forceshield_counter = SHIELD_DURATION
    end
end

-- book_voker
local BASE_DAMAGE = chasni_getitemconfig("book_voker", "DMG") or 17
local DAMAGE_MULT = chasni_getitemconfig("book_voker", "EXO") or 6
local HEAL_MULT = chasni_getitemconfig("book_voker", "QUAS") or 0.2
local FAIL_USE = chasni_getitemconfig("book_voker", "FAIL") or 5
local HUGE_FAIL_USE = chasni_getitemconfig("book_voker", "HFAIL") or 10
local function spawnball(angle)
    local ball = chasni_spawnprefab("groundlight_fx")
    ball.Transform:SetScale(.3, .3, .3)
    ball._angle = angle
    return ball
end

local function stopball(inst)
    if inst._rotatingtask == nil then
        inst._rotatingtask:Cancel()
        inst._rotatingtask = nil
    end
    if inst._qwe and #inst._qwe > 0 then
        for _, ball in ipairs(inst._qwe) do
            ball:Remove()
        end
        inst._qwe = {}
    end
end

local function rotateball(inst)
    local owner = inst.components.inventoryitem:GetGrandOwner()
    if not owner or inst._qwe == nil then
        stopball(inst)
    end

    for _, ball in ipairs(inst._qwe) do
        local speed = 0.01
        ball._angle = ball._angle and ball._angle + speed or 0
        local distance = 1.2
        local offset = Vector3(distance * math.cos(ball._angle), 0, -distance * math.sin(ball._angle))
        local x, _, z = owner.Transform:GetWorldPosition()
        ball.Transform:SetPosition(x + offset.x, 0, z + offset.z)
    end
end

local function healtask(inst)
    local owner = inst.components.inventoryitem:GetGrandOwner()
    if owner then
        if owner.components.health then
            local q = 0 + (inst._qwei[1] == 1 and 1 or 0) + (inst._qwei[2] == 1 and 1 or 0) + (inst._qwei[3] == 1 and 1 or 0)
            owner.components.health:DoDelta(q * q * HEAL_MULT)
        end
    end
end

local function reticule_target_function(inst)
    return Vector3(ThePlayer.entity:LocalToWorldSpace(10, 0.001, 0))
end

local function getDamage(inst, attacker, target)
    local e = 0 + (inst._qwei[1] == 3 and 1 or 0) + (inst._qwei[2] == 3 and 1 or 0) + (inst._qwei[3] == 3 and 1 or 0)
    return BASE_DAMAGE + (e * e * DAMAGE_MULT)
end

local function onattack(weapon, attacker, target)
    attacker.AnimState:OverrideSymbol("book_closed", "swap_book_invoker", "book_closed")
    attacker.AnimState:Hide("ARM_carry")
    if attacker and attacker.components.debuffable then
        attacker.components.debuffable:RemoveDebuff("chasni_invis")
    end
end

local function DoFail(inst, owner)
    if owner.components.talker then
        owner.components.talker:Say(GetString(owner, "FAIL_VOKER"))
    end
    inst.components.finiteuses:Use(FAIL_USE)
end

local function DoColdSnap(inst, target, owner)
    if owner and target and target.components.freezable then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/coldsnap", nil, 0.1)

        target.components.freezable:AddColdness(100, 12)
        return
    end
    DoFail(inst, owner)
end

local function DoGhostWalk(inst, owner)
    if owner and owner.components.debuffable then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/ghostwalk", nil, 0.3)

        owner.components.debuffable:RemoveDebuff("chasni_invis")
        owner.components.debuffable:AddDebuff("chasni_invis", "chasni_invis")
        return
    end
    DoFail(inst, owner)
end

local function DoIceWall(inst, position, target, owner)
    if owner and position or target then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/icewall", nil, 0.3)

        local px, py, pz = chasni_getPos(position, target)
        chasni_spawnprefab("voker_icewall", px, py, pz)
        return
    end
    DoFail(inst, owner)
end

local function DoTornado(inst, position, target, owner)
    if owner and (position or target) and target ~= owner then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/tornado", nil, 0.3)

        local x, _, z = owner.Transform:GetWorldPosition()
        local px, _, pz = chasni_getPos(position, target)
        local rad = math.rad(inst:GetAngleToPoint(px, 0, pz))
        local tornado = chasni_spawnprefab("voker_tornado", x, _, z)
        tornado.velx = math.cos(rad)
        tornado.velz = -math.sin(rad)
        return
    end
    DoFail(inst, owner)
end

local SKILL_CANT_TAGS = { "FX", "INLIMBO", "notarget", "noattack", "invisible", "injoker" }
local DISARM_TIME = 7
local function sparktask(inst)
    SpawnPrefab("electricchargedfx"):SetTarget(inst)
end
local function DoDeafening(inst, owner)
    if owner then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/deafening", nil, 0.3)

        local x, _, z = owner.Transform:GetWorldPosition()
        chasni_spawnprefab("whitefx_ring", x, 0, z)
        local ents = TheSim:FindEntities(x, 0, z, 12, nil, SKILL_CANT_TAGS)
        for _, ent in pairs(ents) do
            if ent and ent ~= inst and ent.components.combat then
                ent.components.combat:BlankOutAttacks(DISARM_TIME)
                if not ent._sparktask then
                    ent._sparktask = ent:DoPeriodicTask(1.5, sparktask)
                end
                if ent._sparktaskender then
                    ent._sparktaskender:Cancel()
                    ent._sparktaskender = nil
                end
                ent._sparktaskender = ent:DoTaskInTime(DISARM_TIME, function(i)
                    if i._sparktask then
                        i._sparktask:Cancel()
                        i._sparktask = nil
                    end
                end)
            end
        end
        return
    end
    DoFail(inst, owner)
end

local function DoForgeSpirit(inst, position, target, owner)
    if owner then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/forgespirit", nil, 0.3)

        local px, py, pz = chasni_getPos(position, target)
        chasni_spawnprefab("voker_forgespirit", px, py, pz)
        return
    end
    DoFail(inst, owner)
end

local PANIC_TIME = 5
local function DoEMP(inst, position, target, owner)
    if owner then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/emp", nil, 0.3)

        local px, py, pz = chasni_getPos(position, target)
        local emp = chasni_spawnprefab("purplefx_ring", px, py, pz)
        emp.Transform:SetScale(0.8, 0.8, 0.8)
        local ents = TheSim:FindEntities(px, 0, pz, 6, nil, SKILL_CANT_TAGS)
        local paniccount = 0
        for _, ent in pairs(ents) do
            if ent and ent ~= inst and ent.components.hauntable and ent.components.hauntable.panicable then
                ent.components.hauntable:Panic(PANIC_TIME)
                paniccount = paniccount + 1
            end
        end
        if owner.components.sanity then
            owner.components.sanity:DoDelta(paniccount * 5)
        end
        return
    end
    DoFail(inst, owner)
end

local function DoAlacrity(inst, target, owner)
    if owner and target and target.components.debuffable then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/alacrity", nil, 0.3)

        target.components.debuffable:RemoveDebuff("voker_alacrity")
        local fx = target.components.debuffable:AddDebuff("voker_alacrity", "voker_alacrity")
        fx.Transform:SetPosition(0, 2.5, 0)
        return
    end
    DoFail(inst, owner)
end

local function DoMeteor(inst, position, target, owner)
    if owner and position or target then
        --owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/meteor", nil, 0.3)

        local px, py, pz = chasni_getPos(position, target)
        chasni_spawnprefab("shadowmeteor", px, py, pz)
        return
    end
    DoFail(inst, owner)
end

local SUNSTRIKE_DAMAGE = 150
local function DoSunStrike(inst, position, target, owner)
    if owner and position or target then
        owner.SoundEmitter:PlaySound("chasjoker/chasni_invoker/sunstrike", nil, 0.3)

        local px, py, pz = chasni_getPos(position, target)
        local sunstrike = chasni_spawnprefab("deer_yellow_circle", px, py, pz)
        sunstrike.voker = owner
        sunstrike.vokerdamage = SUNSTRIKE_DAMAGE
        return
    end
    DoFail(inst, owner)
end

local function DoVokerSpell(inst, target, position)
    local owner = inst.components.inventoryitem:GetGrandOwner()
    if owner == nil then
        return
    end

    local spellname = chasni_getinvokerspellname(inst._qwei)
    if spellname == "QQQ" then DoColdSnap(inst, target, owner)
    elseif spellname == "QQW" then DoGhostWalk(inst, owner)
    elseif spellname == "QQE" then DoIceWall(inst, position, target, owner)
    elseif spellname == "QWW" then DoTornado(inst, position, target, owner)
    elseif spellname == "QWE" then DoDeafening(inst, owner)
    elseif spellname == "QEE" then DoForgeSpirit(inst, position, target, owner)
    elseif spellname == "WWW" then DoEMP(inst, position, target, owner)
    elseif spellname == "WWE" then DoAlacrity(inst, target, owner)
    elseif spellname == "WEE" then DoMeteor(inst, position, target, owner)
    elseif spellname == "EEE" then DoSunStrike(inst, position, target, owner)
    else DoFail(inst, owner) end
    if inst._prevspell and inst._prevspell == spellname then
        inst.components.finiteuses:Use(HUGE_FAIL_USE)
    end
    inst._prevspell = spellname
end

local function perusefn(inst,reader)
    if reader.peruse_web then
        reader.peruse_web(reader)
    end
    reader.components.talker:Say(GetString(reader, "ANNOUNCE_READ_BOOK","BOOK_LIGHT_UPGRADED"))
    return true
end

local book_defs =
{
    {
        name = "book_gather",
        animbuild = "book_gather",
        animbank = "book_meteor",
        animplay = "book_meteor1",
        swapprefix = "book_meteor",
        invename = "book_gather",
        uses = chasni_getitemconfig("book_gather", "USE") or 4,
        read_sanity = -TUNING.SANITY_LARGE,
        peruse_sanity = -TUNING.SANITY_MED,
        deps = { "small_puff" },
        fn = function(inst, reader)
            local worked = false
            local x, y, z = reader.Transform:GetWorldPosition()
            local range = chasni_getitemconfig("book_gather", "RNG") or 10
            local trees = TheSim:FindEntities(x, y, z, range)
            for i, v in ipairs(trees) do
                if v.components.workable then
                    if v.components.workable.action == ACTIONS.CHOP then
                        v.components.workable:WorkedBy(reader, v.components.workable.workleft)
                        worked = true
                    end
                    if v.components.workable.action == ACTIONS.MINE then
                        v.components.workable:WorkedBy(reader, v.components.workable.workleft)
                        worked = true
                    end
                end
            end

            local stump = TheSim:FindEntities(x, y, z, range, {"stump"})
            for i, v in ipairs(stump) do
                if v.components.workable and v.components.workable.action == ACTIONS.DIG then
                    v.components.workable:WorkedBy(reader, v.components.workable.workleft)
                    worked = true
                end
            end

            reader:DoTaskInTime(.5, function()
                local ents = TheSim:FindEntities(x, y, z, range, nil, { "barren", "stump", "withered", "INLIMBO" })
                for i, v in ipairs(ents) do
                    local timevar = 2 - 1 / (#ents + 1)
                    v:DoTaskInTime(timevar * math.random(), trypicking(v, reader))
                    worked = true
                end
            end)
            if worked then return true end
            return false
        end,
    },
    {
        name = "book_teleport",
        animbuild = "book_teleport",
        animbank = "book_meteor",
        animplay = "book_meteor1",
        swapprefix = "book_meteor",
        invename = "book_teleport",
        uses = chasni_getitemconfig("book_teleport", "USE") or 5,
        read_sanity = -TUNING.SANITY_LARGE,
        peruse_sanity = -TUNING.SANITY_LARGE,
        deps = { "spawn_fx_medium", "statue_transition_2" },
        fn = function(inst, reader)
            local x, y, z = reader.Transform:GetWorldPosition()
            local range = chasni_getitemconfig("book_teleport", "RNG") or 15
            local ents = TheSim:FindEntities(x, y, z, range, {"player"})
            for i, v in ipairs(ents) do
                v:ScreenFade(false)
                v:DoTaskInTime(3, Appear, v)
                v.sg:GoToState("forcetele")
                v:Hide()
                v:DoTaskInTime(1, TeleportTime)
            end
            return true
        end,
    },
    {
        name = "book_shield",
        animbuild = "book_shield",
        animbank = "book_meteor",
        animplay = "book_meteor1",
        swapprefix = "book_meteor",
        invename = "book_shield",
        uses = chasni_getitemconfig("book_shield", "USE") or 2,
        read_sanity = -100,
        peruse_sanity = 10,
        deps = { "forcefieldfx" },
        fn = function(inst, reader)
            local x, y, z = reader.Transform:GetWorldPosition()
            local range = chasni_getitemconfig("book_shield", "RNG") or 10
            local ents = TheSim:FindEntities(x, y, z, range, {"player"})
            for i, v in ipairs(ents) do
                if not v:HasTag("playerghost") then
                    giveshield(v, reader)
                end
            end
            return true
        end,
    },
    {
        name = "book_shadow",
        animbuild = "book_shadow",
        animbank = "book_meteor",
        animplay = "book_meteor1",
        swapprefix = "book_meteor",
        invename = "book_shadow",
        uses = chasni_getitemconfig("book_shadow", "USE") or 4,
        read_sanity = -50,
        peruse_sanity = -100,
        deps = { "book_shadow_buff" },
        fn = function(inst, reader)
            if reader:HasDebuff("book_lunar_buff") then
                reader:RemoveDebuff("book_lunar_buff")
                return true
            end
            if reader:HasDebuff("book_shadow_buff") then
                return false
            end

            reader:AddDebuff("book_shadow_buff", "book_shadow_buff")
            if reader:HasDebuff("book_shadow_buff") then
                if reader.components.sanity then
                    reader.components.sanity:SetPercent(0)
                end
                return true
            end
            return false
        end,
    },
    {
        name = "book_lunar",
        animbuild = "book_lunar",
        animbank = "book_meteor",
        animplay = "book_meteor1",
        swapprefix = "book_meteor",
        invename = "book_lunar",
        uses = chasni_getitemconfig("book_lunar", "USE") or 4,
        read_sanity = 20,
        peruse_sanity = -100,
        deps = { "book_lunar_buff" },
        fn = function(inst, reader)
            if reader:HasDebuff("book_shadow_buff") then
                reader:RemoveDebuff("book_shadow_buff")
                if reader.components.sleeper then
                    reader.components.sleeper:AddSleepiness(5, 5)
                end
                return true
            end
            if reader:HasDebuff("book_lunar_buff") then
                return false
            end

            reader:AddDebuff("book_lunar_buff", "book_lunar_buff")
            if reader:HasDebuff("book_lunar_buff") then
                return true
            end
            return false
        end,
    },
    {
        name = "book_voker",
        animbuild = "book_voker",
        animbank = "book_voker",
        animplay = "idle",
        swapprefix = "book",
        invename = "book_voker",
        uses = 50,
        read_sanity = 0,
        peruse_sanity = 0,
        deps = { "groundlight_fx" },
        tag = "book_voker",
        onequipfn = function(inst, owner)
            inst._qwe = { spawnball(0), spawnball(2), spawnball(4) }
            inst._qwei = { 0,0,0 }
            inst._qweid = 1
            if inst._rotatingtask == nil then
                inst._rotatingtask = inst:DoPeriodicTask(FRAMES, rotateball)
            end
            if inst._healtask == nil then
                inst._healtask = inst:DoPeriodicTask(1, healtask)
            end
            owner:AddTag("injoker")
        end,
        onunequipfn = function(inst, owner)
            stopball(inst)
            if owner and owner.components.debuffable then
                owner.components.debuffable:RemoveDebuff("chasni_invis")
            end
            if inst._healtask == nil then
                inst._healtask:Cancel()
                inst._healtask = nil
            end
            owner:RemoveTag("injoker")
        end,
        fn = function(inst, reader)
            DoVokerSpell(inst, reader)
            return true
        end,
        perusefn = function(inst,reader) perusefn(inst,reader) end,
    },
}

local function MakeBook(def)
    local prefabs
    if def.deps then
        prefabs = {}
        for i, v in ipairs(def.deps) do
            table.insert(prefabs, v)
        end
    end

    local function fn()
        local inst = CreateEntity()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        MakeInventoryPhysics(inst)
        MakeInventoryFloatable(inst, "med", nil, 0.75)

        inst.AnimState:SetBank(def.animbank)
        inst.AnimState:SetBuild(def.animbuild)
        inst.AnimState:PlayAnimation(def.animplay)

        inst:AddTag("book")
        inst:AddTag("bookcabinet_item")
        if def.tag then
            inst:AddTag(def.tag)
            inst:AddTag("allow_action_on_impassable")

            inst:AddComponent("reticule")
            inst.components.reticule.targetfn = reticule_target_function
            inst.components.reticule.ease = true
            inst.components.reticule.ispassableatallpoints = true
        end

        inst.entity:SetPristine()
        if not TheWorld.ismastersim then
            return inst
        end

        -----------------------------------

        inst.def = def
        inst.swap_build = "swap_"..def.animbuild
        inst.swap_prefix = def.swapprefix

        inst:AddComponent("inspectable")
        inst:AddComponent("book")
        inst.components.book:SetOnRead(def.fn)
        inst.components.book:SetOnPeruse(def.perusefn or perusefn)
        inst.components.book:SetReadSanity(def.read_sanity)
        inst.components.book:SetPeruseSanity(def.peruse_sanity)
        inst.components.book:SetFx(def.fx, def.fxmount)

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.imagename = def.invename
        inst.components.inventoryitem.atlasname = "images/inventoryimages/"..def.invename..".xml"

        if def.onequipfn then
            inst:AddComponent("weapon")
            inst.components.weapon:SetDamage(getDamage)
            inst.components.weapon:SetOnAttack(onattack)
            inst.components.weapon.attackwear = 0 -- >>>> might not have finiteuses

            inst:AddComponent("equippable")
            inst.components.equippable.restrictedtag = "reader"
            inst.components.equippable:SetOnEquip(def.onequipfn)
            inst.components.equippable:SetOnUnequip(def.onunequipfn)

            inst:AddComponent("shadowlevel")
            inst.components.shadowlevel:SetDefaultLevel(4)

            inst:AddComponent("spellcaster")
            inst.components.spellcaster.canuseonpoint_water = true
            inst.components.spellcaster.canuseonpoint = true
            inst.components.spellcaster.canuseontargets = true
            inst.components.spellcaster:SetCanCastFn(function() return true end)
            inst.components.spellcaster:SetSpellFn(function(inst, target, position)
                DoVokerSpell(inst, target, position)
                local owner = inst.components.inventoryitem:GetGrandOwner()
                if owner then
                    owner:PushEvent("chasni_readbook", { book = inst, success = true }) -- >>>> not actually always success. but we dont care
                end
            end)
        end

        inst:AddComponent("finiteuses")
        inst.components.finiteuses:SetMaxUses(def.uses)
        inst.components.finiteuses:SetUses(def.uses)
        inst.components.finiteuses:SetOnFinished(inst.Remove)

        inst:AddComponent("fuel")
        inst.components.fuel.fuelvalue = TUNING.MED_FUEL

        MakeSmallBurnable(inst, TUNING.MED_BURNTIME)
        MakeSmallPropagator(inst)
        MakeHauntableLaunch(inst)

        return inst
    end

    return Prefab("chasni_"..def.name, fn, assets[def.animbuild], prefabs)
end

local ret = { }
for i, v in ipairs(book_defs) do
    table.insert(ret, MakeBook(v))
end
book_defs = nil
return unpack(ret)
