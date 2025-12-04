local assets =
{
    Asset("ANIM", "anim/crockit.zip"),
    Asset("ATLAS", "images/inventoryimages/crockit.xml"),
}

local prefabs =
{
    "gridplacer",
    "dock_damage",
}

local function CLIENT_CanDeployDockKit(inst, pt, mouseover, deployer, rotation)
    local tile = TheWorld.Map:GetTileAtPoint(pt.x, 0, pt.z)
    if (TileGroupManager:IsOceanTile(tile)) then
        local tx, ty = TheWorld.Map:GetTileCoordsAtPoint(pt.x, 0, pt.z)
        local found_adjacent_safetile = false
        for x_off = -1, 1, 1 do
            for y_off = -1, 1, 1 do
                if (x_off ~= 0 or y_off ~= 0) and IsLandTile(TheWorld.Map:GetTile(tx + x_off, ty + y_off)) then
                    found_adjacent_safetile = true
                    break
                end
            end
            if found_adjacent_safetile then break end
        end

        if found_adjacent_safetile then
            local center_pt = Vector3(TheWorld.Map:GetTileCenterPoint(tx, ty))
            return found_adjacent_safetile and TheWorld.Map:CanDeployDockAtPoint(center_pt, inst, mouseover)
        end
    end

    return false
end

local function on_deploy(inst, pt, deployer)
    if TheWorld.components.dockmanager then
        if deployer and deployer.SoundEmitter then
            deployer.SoundEmitter:PlaySoundWithParams("turnoftides/common/together/boat/damage", { intensity = 0.8 })
        end

        TheWorld.components.dockmanager:CreateDockAtPoint(pt.x, pt.y, pt.z, WORLD_TILES.MONKEY_DOCK)

        local dock_unsafe = TheWorld.components.dockmanager:ResolveDockSafetyAtPoint(pt.x, pt.y, pt.z)
        if dock_unsafe and deployer.components.talker then
            deployer.components.talker:Say(GetString(deployer, "ANNOUNCE_BOAT_SINK"))
        end
    end

    inst.components.stackable:Get():Remove()
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    inst.AnimState:SetBank("dock_kit")
    inst.AnimState:SetBuild("crockit")
    inst.AnimState:PlayAnimation("idle")

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst, "med", 0.2, 0.75)

    inst:AddTag("groundtile")
    inst:AddTag("usedeployspacingasoffset")

    inst.pickupsound = "wood"
    inst._custom_candeploy_fn = CLIENT_CanDeployDockKit

    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")
    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.imagename = "crockit"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/crockit.xml"

    inst:AddComponent("deployable")
    inst.components.deployable:SetDeployMode(DEPLOYMODE.CUSTOM)
    inst.components.deployable:SetUseGridPlacer(true)
    inst.components.deployable.ondeploy = on_deploy

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_MEDITEM

    return inst
end

return Prefab("crockit", fn, assets, prefabs)