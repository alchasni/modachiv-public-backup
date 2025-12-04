local AURA_TICK = 0.5
local BuffAura = Class(function(self, inst)
    self.inst = inst
    self.buffname = ""
    self.radius = 4
    self.findfn = nil
    self.onstartfn = nil
    self.onstopfn = nil
end)

function BuffAura:SetBuff(buffname)
    self.buffname = buffname
end

function BuffAura:SetRadius(radius)
    self.radius = radius
end

function BuffAura:SetFindFn(findfn)
    self.findfn = findfn
end

function BuffAura:SetOnStartFn(onstartfn)
    self.onstartfn = onstartfn
end

function BuffAura:SetOnStopFn(onstopfn)
    self.onstopfn = onstopfn
end

function BuffAura:StartAura()
    if self.aura_task == nil then
        self.aura_task = self.inst:DoPeriodicTask(AURA_TICK, function() self:GiveAura() end)
    end
    if self.onstartfn then
        self.onstartfn(self.inst)
    end
end

function BuffAura:StopAura()
    if self.aura_task ~= nil then
        self.aura_task:Cancel()
        self.aura_task = nil
    end
    if self.onstopfn then
        self.onstopfn(self.inst)
    end
end

function BuffAura:GiveAura()
    local targets = self:FindTarget()
    for _, target in ipairs(targets) do
        target:AddDebuff(self.buffname, self.buffname)
    end
end

function BuffAura:FindTarget()
    local x, y, z = self.inst.Transform:GetWorldPosition()
    return self.findfn and self.findfn(x, y, z, self.radius) or FindPlayersInRange(x, y, z, self.radius, true)
end

return BuffAura