local UIAnim = require "widgets/uianim"

-- CC : 24 max charge module >> [Reward] expertwx1
AddClassPostConstruct("widgets/upgrademodulesdisplay",function(self, ...)
    for _ = 1, 18 do
        local chip_object = self:AddChild(UIAnim())
        chip_object:GetAnimState():SetBank("status_wx")
        chip_object:GetAnimState():SetBuild("status_wx")
        chip_object:GetAnimState():AnimateWhilePaused(false)

        chip_object:GetAnimState():Hide("plug_on")
        chip_object._power_hidden = true

        chip_object:MoveToBack()
        chip_object:Hide()

        table.insert(self.chip_objectpool, chip_object)
    end

    for _, v in ipairs(self.chip_objectpool) do
        v:SetPosition(0,-60)
    end

    self.battery_frame:SetPosition(0,165)
end)

AddClassPostConstruct("widgets/secondarystatusdisplays",function(self, ...)
    if self.upgrademodulesdisplay then
        if _G.INTEGRATEDBACKPACK_CONFIG then
            self.upgrademodulesdisplay:SetPosition(self.column1,-200)
        else
            self.upgrademodulesdisplay:SetPosition(-90,-310)
        end
    end
end)

TUNING.WX78_MOVESPEED_CHIPBOOSTS = {0.00, 0.25, 0.40, 0.50, 0.60, 0.70, 0.85, 1, 1, 1.25, 1.5, 1.75, 2}
TUNING.WX78_MAXELECTRICCHARGE = 24
TUNING.WX78_MAXELECTRICCHARGE_CURRENT = 6

AddPrefabPostInit("player_classified",function(inst)
    for i=7,24,1 do
        table.insert(inst.upgrademodules,net_smallbyte(inst.GUID, "upgrademodules.mods"..i, "upgrademoduleslistdirty"))
    end
    local OnUpgradeModulesListDirty = function(_inst)
        if _inst._parent then
            local module1 = _inst.upgrademodules[1]:value()
            local module2 = _inst.upgrademodules[2]:value()
            local module3 = _inst.upgrademodules[3]:value()
            local module4 = _inst.upgrademodules[4]:value()
            local module5 = _inst.upgrademodules[5]:value()
            local module6 = _inst.upgrademodules[6]:value()
            local module7 = _inst.upgrademodules[7]:value()
            local module8 = _inst.upgrademodules[8]:value()
            local module9 = _inst.upgrademodules[9]:value()
            local module10 = _inst.upgrademodules[10]:value()
            local module11 = _inst.upgrademodules[11]:value()
            local module12 = _inst.upgrademodules[12]:value()
            local module13 = _inst.upgrademodules[13]:value()
            local module14 = _inst.upgrademodules[14]:value()
            local module15 = _inst.upgrademodules[15]:value()
            local module16 = _inst.upgrademodules[16]:value()
            local module17 = _inst.upgrademodules[17]:value()
            local module18 = _inst.upgrademodules[18]:value()
            local module19 = _inst.upgrademodules[19]:value()
            local module20 = _inst.upgrademodules[20]:value()
            local module21 = _inst.upgrademodules[21]:value()
            local module22 = _inst.upgrademodules[22]:value()
            local module23 = _inst.upgrademodules[23]:value()
            local module24 = _inst.upgrademodules[24]:value()

            if module1 == 0 and module2 == 0 and module3 == 0 and module4 == 0 and module5 == 0 and module6 == 0
                    and module7 == 0 and module8 == 0 and module9 == 0 and module10 == 0 and module11 == 0 and module12 == 0 and module13 == 0 and module14 == 0 and module15 == 0 and module16 == 0 and module17 == 0 and module18 == 0 and module19 == 0 and module20 == 0 and module21 == 0 and module22 == 0 and module23 == 0 and module24 == 0
            then
                _inst._parent:PushEvent("upgrademoduleowner_popallmodules")
            else
                _inst._parent:PushEvent("upgrademodulesdirty", {
                    module1, module2, module3, module4, module5, module6,
                    module7, module8, module9, module10, module11, module12, module13, module14, module15, module16, module17, module18, module19, module20, module21, module22, module23, module24
                })
            end
        end
    end
    if not TheWorld.ismastersim then
        inst.event_listeners["upgrademoduleslistdirty"]={}
        inst.event_listening["upgrademoduleslistdirty"]={}
        inst:ListenForEvent("upgrademoduleslistdirty", OnUpgradeModulesListDirty)
    end
end)

AddComponentPostInit("upgrademoduleowner", function(self)
    self.SetChargeLevel = function(_self, new_level)
        local currentmaxcharge = _self.inst.components.allachivcoin and _self.inst.components.allachivcoin.expertwx1 and 24 or 6
        _self.charge_level = math.clamp(new_level, 0, currentmaxcharge)
        _self:UpdateActivatedModules()
    end
    self.ChargeIsMaxed = function(_self)
        local currentmaxcharge = _self.inst.components.allachivcoin and _self.inst.components.allachivcoin.expertwx1 and 24 or 6
        return _self.charge_level == currentmaxcharge
    end
end)

AddPrefabPostInit("wx78",function(inst)
    if TheWorld.ismastersim then
        inst:DoTaskInTime(.1,function()
            local old_OnAllUpgradeModulesRemoved = inst.components.upgrademoduleowner.onallmodulespopped
            local function _OnAllUpgradeModulesRemoved(_inst)
                old_OnAllUpgradeModulesRemoved(_inst)
                local isAchieve = _inst.components.allachivcoin and _inst.components.allachivcoin.expertwx1
                if isAchieve then
                    SpawnPrefab("wx78_big_spark"):AlignToTarget(_inst)

                    _inst:PushEvent("upgrademoduleowner_popallmodules")

                    if _inst.player_classified then
                        for i=7,24,1 do
                            _inst.player_classified.upgrademodules[i]:set(0)
                        end
                    end
                end
            end

            local old_CanUseUpgradeModule = inst.components.upgrademoduleowner.canupgradefn
            local function _CanUseUpgradeModule(_inst, moduleent)
                local currentmaxcharge = _inst.components.allachivcoin and _inst.components.allachivcoin.expertwx1 and 24 or 6
                if (currentmaxcharge - _inst._chip_inuse) < moduleent.components.upgrademodule.slots then
                    return false, "NOTENOUGHSLOTS"
                else
                    return true
                end
                local isAchieve = _inst.components.allachivcoin and _inst.components.allachivcoin.expertwx1
                if isAchieve then
                    return old_CanUseUpgradeModule(_inst, moduleent)
                end
            end

            inst.components.upgrademoduleowner.onallmodulespopped = _OnAllUpgradeModulesRemoved
            inst.components.upgrademoduleowner.canupgradefn = _CanUseUpgradeModule
        end)
    end
end)

-- CC : remove module didnt reduce finiteuses >> [Reward] expertwx2
AddPrefabPostInit("wx78",function(inst)
    if TheWorld.ismastersim then
        inst:DoTaskInTime(.1,function()
            local old_OnUpgradeModuleRemoved = inst.components.upgrademoduleowner.onmoduleremoved
            local function _OnUpgradeModuleRemoved(_inst, moduleent)
                local notrepaired = true
                if _inst.components.allachivcoin.expertwx2 and (moduleent.components.finiteuses == nil or moduleent.components.finiteuses:GetUses() == 1) then
                    notrepaired = false
                    moduleent.components.finiteuses:Repair(1)
                end
                old_OnUpgradeModuleRemoved(_inst, moduleent)
                _inst:DoTaskInTime(.1,function()
                    if _inst.components.allachivcoin.expertwx2 and notrepaired then moduleent.components.finiteuses:Repair(1) end
                end)
            end
            inst.components.upgrademoduleowner.onmoduleremoved = _OnUpgradeModuleRemoved
        end)
    end
end)
