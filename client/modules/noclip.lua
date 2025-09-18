local noclip = {
    state = false,
    cameraId = 0
}

---@return boolean
function Freework.IsPlayerNoclip()
    return noclip?.state or false
end

---@param state boolean
---@return nil
function Freework.ToggleNoclip(state)
    assert(type(state) == 'boolean', "state is not a boolean!")

    noclip.state = state
    FreezeEntityPosition(Freework.PlayerData.ped, state)
    SetEntityVisible(Freework.PlayerData.ped, not state, 0)
    NetworkSetEntityInvisibleToNetwork(Freework.PlayerData.ped, state)
    SetPlayerInvincible(PlayerId(), state)
    SetEntityCollision(Freework.PlayerData.ped, not state)

    if state then
        CreateThread(function()
            local function RotationToDirection(rot)
                local radX = math.rad(rot.x)
                local radZ = math.rad(rot.z)
                local cosX = math.cos(radX)

                return vector3(-math.sin(radZ) * cosX, math.cos(radZ) * cosX, math.sin(radX))
            end

            noclip.cameraId = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", GetEntityCoords(Freework.PlayerData.ped), GetGameplayCamRot(2), GetGameplayCamFov(), true, 2)
            RenderScriptCams(true, true, 1000, true, true)

            while noclip.state do
                local forward = GetControlNormal(0, 32)
                local backward = GetControlNormal(0, 33)
                local left = GetControlNormal(0, 34)
                local right = GetControlNormal(0, 35)

                local camCoords = GetCamCoord(noclip.cameraId)
                local camRot = GetGameplayCamRot(2)
                local direction = RotationToDirection(camRot)

                local speed = Config.noclip.initialSpeed
                local moveVec = vector3(0, 0, 0)

                if IsControlPressed(0, 21) then
                    speed = Config.noclip.speedUp
                elseif IsControlPressed(0, 19) then
                    speed = Config.noclip.speedDown
                end

                if forward > 0 then
                    moveVec = moveVec + (direction * speed)
                elseif backward > 0 then
                    moveVec = moveVec - (direction * speed)
                end

                if left > 0 then
                    moveVec = moveVec - (vector3(direction.y, -direction.x, 0.0) * speed)
                elseif right > 0 then
                    moveVec = moveVec + (vector3(direction.y, -direction.x, 0.0) * speed)
                end

                local finalCoords = camCoords + moveVec

                SetCamCoord(noclip.cameraId, finalCoords.x, finalCoords.y, finalCoords.z)
                SetCamRot(noclip.cameraId, camRot, 2)
                SetEntityCoordsNoOffset(Freework.PlayerData.ped, finalCoords.x, finalCoords.y, finalCoords.z)
                SetEntityHeading(Freework.PlayerData.ped, camRot.z)

                Wait(0)
            end
        end)
    else
        if DoesCamExist(noclip.cameraId) then
            RenderScriptCams(false, true, 1000, true, false)
            DestroyCam(noclip.cameraId, false)
        end
        noclip.cameraId = 0
    end
end