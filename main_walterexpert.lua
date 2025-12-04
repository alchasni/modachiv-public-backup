-- expertwalter4 | make new slingshot perk upgradable
-- BAND
local function ModifySlingshotBand(prefab, bonus_range)
    local function SetRange(slingshot, bonus)
        slingshot.components.weapon:SetRange(TUNING.SLINGSHOT_DISTANCE + bonus, TUNING.SLINGSHOT_DISTANCE_MAX + bonus)
    end

    AddPrefabPostInit(prefab, function(band)
        if band.components.containerinstallableitem then
            local _oninstalledfn = band.components.containerinstallableitem.oninstalledfn
            band.components.containerinstallableitem:SetInstalledFn(function(inst, target, ...)
                if _oninstalledfn then
                    _oninstalledfn(inst, target, ...)

                    if target then
                        if string.find(target.prefab, "splitshot", 1, true) then
                            SetRange(target, bonus_range + 1)
                        elseif string.find(target.prefab, "gereminate", 1, true) then
                            SetRange(target, bonus_range + 3)
                        end
                    end
                end
            end)

            local _onuninstalledfn = band.components.containerinstallableitem.onuninstalledfn
            band.components.containerinstallableitem:SetUninstalledFn(function(inst, target, ...)
                if _onuninstalledfn then
                    _onuninstalledfn(inst, target, ...)

                    if target then
                        if string.find(target.prefab, "splitshot", 1, true) then
                            SetRange(target, 1)
                        elseif string.find(target.prefab, "gereminate", 1, true) then
                            SetRange(target, 3)
                        end
                    end
                end
            end)
        end
    end)
end

-- Apply to different slingshot bands
ModifySlingshotBand("slingshot_band_pigskin", TUNING.SLINGSHOT_MOD_BONUS_RANGE_1)
ModifySlingshotBand("slingshot_band_tentacle", TUNING.SLINGSHOT_MOD_BONUS_RANGE_2)
ModifySlingshotBand("slingshot_band_mimic", TUNING.SLINGSHOT_MOD_BONUS_RANGE_2)

-- FRAME
local function ModifySlingshotFrame(prefab, upgrade_suffix, downgrade_suffix)
    local function ReturnAmmoToOwner(slingshot, slot, owner)
        if owner then
            --Close slingshot container otherwise inventory:GiveItem will
            --keep putting it back in there if it is equipped and opened.
            slingshot.components.container:Close(owner)

            local owner_container = owner.components.inventory or owner.components.container
            local pos = owner:GetPosition()
            while true do
                local ammo = slingshot.components.container:RemoveItemBySlot(slot, true)
                if ammo == nil then
                    break
                end
                owner_container:GiveItem(ammo, nil, pos)
            end
        else
            slingshot.components.container:DropItemBySlot(slot)
        end
    end

    local function MoveAmmoStack(slingshot, slot, newslingshot, newslot)
        local ammo
        if newslingshot.components.container.infinitestacksize then
            slingshot.components.container.ignoreoverstacked = true
            ammo = slingshot.components.container:RemoveItemBySlot(slot)
            slingshot.components.container.ignoreoverstacked = false
        else
            ammo = slingshot.components.container:RemoveItemBySlot(slot, true)
        end
        if ammo then
            if newslingshot.components.container:GiveItem(ammo, newslot) then
                return true
            end
            slingshot.components.container:GiveItem(ammo, slot)
        end
        return false
    end

    local function TransferAmmo(slingshot, new)
        local numslots = slingshot.components.container:GetNumSlots()
        local newnumslots = new.components.container:GetNumSlots()
        local owner = slingshot.components.inventoryitem:GetGrandOwner()
        for i = 1, numslots do
            while MoveAmmoStack(slingshot, i, new) do end
            ReturnAmmoToOwner(slingshot, i, owner)
        end
    end

    local function ReplaceSlingshot(slingshot, newprefab)
        local new = SpawnPrefab(newprefab, slingshot:GetSkinBuild(), slingshot.skin_id)
        slingshot.components.slingshotmods:TransferPartsTo(new.components.slingshotmods)

        TransferAmmo(slingshot, new)

        local container = slingshot.components.inventoryitem:GetContainer()
        if container then
            local wasequipped = slingshot.components.equippable:IsEquipped()
            local slot = slingshot.components.inventoryitem:GetSlotNum()
            slingshot:Remove()

            if new.components.clientpickupsoundsuppressor then
                new.components.clientpickupsoundsuppressor:IgnoreNextPickupSound()
            end

            local temp = container.ignoresound
            container.ignoresound = true
            if wasequipped then
                container:Equip(new)
            else
                container:GiveItem(new, slot)
            end
            container.ignoresound = temp
        else
            local x, y, z = slingshot.Transform:GetWorldPosition()
            slingshot:Remove()
            new.Transform:SetPosition(x, y, z)
        end

        new:PushEvent("installreplacedslingshot")
    end

    AddPrefabPostInit(prefab, function(frame)
        if frame.components.containerinstallableitem then
            local _oninstalledfn = frame.components.containerinstallableitem.oninstalledfn
            frame.components.containerinstallableitem:SetInstalledFn(function(inst, target, ...)
                if target and (string.find(target.prefab, "splitshot", 1, true) or string.find(target.prefab, "gereminate", 1, true)) then
                    local upgraded = "chasni_slingshot" .. upgrade_suffix .. "_" .. (string.find(target.prefab, "splitshot") and "splitshot" or "gereminate")
                    if target.prefab ~= upgraded then
                        ReplaceSlingshot(target, upgraded)
                    end
                elseif _oninstalledfn then
                    _oninstalledfn(inst, target, ...)
                end
            end)

            local _onuninstalledfn = frame.components.containerinstallableitem.onuninstalledfn
            frame.components.containerinstallableitem:SetUninstalledFn(function(inst, target, ...)
                if target and (string.find(target.prefab, "splitshot", 1, true) or string.find(target.prefab, "gereminate", 1, true)) then
                    if not target.components.slingshotmods:HasPartName(prefab) then
                        local downgraded = "chasni_slingshot_" .. (string.find(target.prefab, "splitshot") and "splitshot" or "gereminate")
                        if target.prefab == "chasni_slingshot" .. upgrade_suffix .. "_" .. (string.find(target.prefab, "splitshot") and "splitshot" or "gereminate") then
                            ReplaceSlingshot(target, downgraded)
                        end
                    end
                elseif _onuninstalledfn then
                    _onuninstalledfn(inst, target, ...)
                end
            end)
        end
    end)
end

-- Apply the function to different slingshot frames
ModifySlingshotFrame("slingshot_frame_bone", "2", "")
ModifySlingshotFrame("slingshot_frame_gems", "2ex", "")
ModifySlingshotFrame("slingshot_frame_wagpunk_0", "ex", "")
ModifySlingshotFrame("slingshot_frame_wagpunk", "999ex", "")

-- HANDLE
-- no need, fine as is
