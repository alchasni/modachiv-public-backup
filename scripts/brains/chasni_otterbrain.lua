require "behaviours/runaway"
require "behaviours/doaction"
require "behaviours/attackwall"
require "behaviours/chaseandattack"
require "behaviours/wander"

local BrainCommon = require("brains/braincommon")

local START_FACE_DIST = 14
local KEEP_FACE_DIST = 16
local MAX_CHASE_TIME = 30
local RUN_AWAY_DIST = 6
local STOP_RUN_AWAY_DIST = 12

local Chasni_OtterBrain = Class(Brain, function(self, inst)
    Brain._ctor(self, inst)
end)

local function GetFaceTargetFn(inst)
    local target = FindClosestPlayerToInst(inst, START_FACE_DIST, true)
    return target and not target:HasTag("notarget") and target or nil
end

local function KeepFaceTargetFn(inst, target)
    return inst:IsNear(target, KEEP_FACE_DIST) and not target:HasTag("notarget")
end

local function ShouldRunAway(guy)
    return guy:HasTag("character") and not guy:HasTag("notarget") and not guy:HasTag("animallover")
end

function Chasni_OtterBrain:OnStart()
    local root = PriorityNode({
        BrainCommon.PanicTrigger(self.inst),
        IfNode(function() return self.inst.components.combat.target end, "hastarget", AttackWall(self.inst)),
        ChaseAndAttack(self.inst, MAX_CHASE_TIME),

        SequenceNode{
            RunAway(self.inst, ShouldRunAway, RUN_AWAY_DIST, STOP_RUN_AWAY_DIST),
            FaceEntity(self.inst, GetFaceTargetFn, KeepFaceTargetFn, 0.5),
        },
        FaceEntity(self.inst, GetFaceTargetFn, KeepFaceTargetFn),
        Wander(self.inst)
    }, .25)

    self.bt = BT(self.inst, root)
end

return Chasni_OtterBrain
