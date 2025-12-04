-- CC : add mermprotectorspawner >> [Reward] expertwurt2, basic wurt
AddPrefabPostInit("wurt", function(inst)
    if TheWorld.ismastersim then
        inst:AddComponent("mermprotectorspawner")
        inst:ListenForEvent("onmermkingcreated_anywhere", function()
            inst:DoTaskInTime(1.1, function()
                if inst.components.levelsystem then
                    inst.components.levelsystem:resetbasestat()
                end
            end)
        end, TheWorld)
        inst:ListenForEvent("onmermkingdestroyed_anywhere", function()
            inst:DoTaskInTime(1.1, function()
                if inst.components.levelsystem then
                    inst.components.levelsystem:resetbasestat()
                end
            end)
        end, TheWorld)
    end
end)

AddComponentPostInit("armor",function(self)
    local oldTakeDamage = self.TakeDamage
    function self:TakeDamage(damage_amount, ...)
        if self.inst and self.inst.components.inventoryitem and self.inst.components.inventoryitem:GetGrandOwner().prefab == "wurt" then
            damage_amount = 0
        end
        return oldTakeDamage(self, damage_amount, ...)
    end
end)
