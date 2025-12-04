require("stategraphs/commonstates")

local actionhandlers =
{
    ActionHandler(ACTIONS.EAT, "eat"),
    ActionHandler(ACTIONS.HARVEST, "eat"),
}

local events =
{
    CommonHandlers.OnAttack(),
    CommonHandlers.OnAttacked(),
    CommonHandlers.OnDeath(),
    CommonHandlers.OnSleep(),
    CommonHandlers.OnFreeze(),
    CommonHandlers.OnLocomote(true, true),
}

local states=
{
    State {
        name = "idle",
        tags = { "idle", "canrotate" },
        onenter = function(inst, playanim)
            inst.Physics:Stop()
            if playanim then
                inst.AnimState:PlayAnimation(playanim)
                inst.AnimState:PushAnimation("idle", true)
            else
                inst.AnimState:PlayAnimation("idle", true)
            end
        end,
    },

    State {
        name = "attack",
        tags = {"attack", "busy"},
        onenter = function(inst, target)
            inst.sg.statemem.target = target
            inst.Physics:Stop()
            inst.components.combat:StartAttack()
            inst.AnimState:PlayAnimation("bite")
            inst.SoundEmitter:PlaySound(inst.sounds.attack, nil, 0.15)
        end,
        timeline =
        {
            TimeEvent(16 * FRAMES, function(inst) inst.SoundEmitter:PlaySound(inst.sounds.bite, nil, 0.15) end),
            TimeEvent(15 * FRAMES, function(inst) inst.components.combat:DoAttack(inst.sg.statemem.target) end),
        },
        events =
        {
            EventHandler("animqueueover", function(inst) inst.sg:GoToState("idle") end),
        },
    },

    State {
        name = "attack2",
        tags = { "busy" },
        onenter = function(inst, target)
            inst.sg.statemem.target = target
            inst.Physics:Stop()
            inst.components.combat:StartAttack()
            inst.AnimState:PlayAnimation("attack")
            inst.SoundEmitter:PlaySound(inst.sounds.attack2, nil, 0.15)
        end,
        timeline =
        {
            TimeEvent(5 * FRAMES, function(inst) inst.components.combat:DoAttack(inst.sg.statemem.target) end),
            --TimeEvent(5*FRAMES, function(inst)
            --    inst:PerformBufferedAction()
            --end)
        },
        events =
        {
            EventHandler("animqueueover", function(inst) inst.sg:GoToState("idle") end),
        },
    },

    State {
        name = "eat",
        tags = { "busy" },
        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("eat_pre", false)
            inst.AnimState:PushAnimation("eat_pst", false)
            inst.SoundEmitter:PlaySound(inst.sounds.eat_pre, nil, 0.15)
        end,

        timeline =
        {
            TimeEvent(10*FRAMES, function(inst)
                inst.SoundEmitter:PlaySound(inst.sounds.eat_pst, nil, 0.15)
                --inst:PerformBufferedAction()
            end)
        },
        events =
        {
            EventHandler("animqueueover", function(inst) inst.sg:GoToState("idle") end),
        },
    },

    State {
        name = "hit",
        tags = {"busy", "hit"},
        onenter = function(inst, cb)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("hit")
            inst.SoundEmitter:PlaySound(inst.sounds.hit, nil, 0.15)
        end,
        events =
        {
            EventHandler("animover", function(inst) inst.sg:GoToState("idle") end),
        },
    },

    State {
        name = "death",
        tags = {"busy"},
        onenter = function(inst)
            inst.SoundEmitter:PlaySound(inst.sounds.death, nil, 0.15)
            inst.AnimState:PlayAnimation("death")
            inst.Physics:Stop()
            RemovePhysicsColliders(inst)
            inst.components.lootdropper:DropLoot(Vector3(inst.Transform:GetWorldPosition()))
        end,
    },

    State {
        name = "taunt",
        tags = { "busy" },
        onenter = function(inst)
            inst.components.locomotor:StopMoving()
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("taunt")
            inst.SoundEmitter:PlaySound(inst.sounds.taunt, nil, 0.15)
            inst.SoundEmitter:PlaySound(inst.sounds.taunt2, nil, 0.15)
        end,
        events =
        {
            EventHandler("animqueueover", function(inst) inst.sg:GoToState("idle") end),
        },
    },

    State {
        name = "sleep",
        tags = { "sleeping" },

        onenter = function(inst)
            if inst.components.locomotor then
                inst.components.locomotor:StopMoving()
            end
            inst.AnimState:PlayAnimation("sleep_pre")
            inst.SoundEmitter:PlaySound(inst.sounds.sleep_pre, nil, 0.15)
        end,

        events =
        {
            EventHandler("animqueueover", function(inst) inst.sg:GoToState("sleeping") end),
            EventHandler("onwakeup", function(inst) inst.sg:GoToState("wake") end),
        },
    },

    State
    {
        name = "sleeping",
        tags = { "sleeping" },
        onenter = function(inst)
            inst.components.locomotor:StopMoving()
            inst.AnimState:PlayAnimation("sleep_loop")
            inst.SoundEmitter:PlaySound(inst.sounds.sleep_loop1, nil, 0.15)
        end,
        timeline=
        {
            TimeEvent(5*FRAMES, function(inst) inst.SoundEmitter:PlaySound(inst.sounds.sleep_loop2, nil, 0.15) end),
        },
        events =
        {
            EventHandler("animover", function(inst) inst.sg:GoToState("sleeping") end),
            EventHandler("onwakeup", function(inst) inst.sg:GoToState("wake") end),
        },
    },

    State
    {
        name = "wake",
        tags = { "busy", "waking" },
        onenter = function(inst)
            inst.components.locomotor:StopMoving()
            inst.AnimState:PlayAnimation("sleep_pst")
            if inst.components.sleeper and inst.components.sleeper:IsAsleep() then
                inst.components.sleeper:WakeUp()
            end
        end,
        events =
        {
            EventHandler("animover", function(inst) inst.sg:GoToState("idle") end),
        },
    },
}

CommonStates.AddRunStates(states,
        {
            runtimeline =
            {
                TimeEvent(3*FRAMES, function(inst)
                    if inst:HasTag("swimming") then
                        inst.SoundEmitter:PlaySound("turnoftides/common/together/water/splash/small")
                    else
                        inst.SoundEmitter:PlaySound(inst.sounds.step, nil, 0.15)
                    end
                end),
                TimeEvent(9*FRAMES, function(inst)
                    if inst:HasTag("swimming") then
                        inst.SoundEmitter:PlaySound("turnoftides/common/together/water/splash/small")
                    else
                        inst.SoundEmitter:PlaySound(inst.sounds.step, nil, 0.15)
                    end
                end),
            },
        })
CommonStates.AddFrozenStates(states)

return StateGraph("chasni_otter", states, events, "idle", actionhandlers)

