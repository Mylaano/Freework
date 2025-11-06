AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    
    if Freework.IsPlayerNoclip() then
        Freework.ToggleNoclip(false)
    end
end)

RegisterNetEvent('freework:onPlayerLoaded')
AddEventHandler('freework:onPlayerLoaded', function(playerData)
    Freework.PlayerData = playerData

    local modelHash <const> = joaat('mp_m_freemode_01')
    if not IsModelValid(modelHash) or not IsModelInCdimage(modelHash) then return end
    
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do Wait(0) end

    SetPlayerModel(PlayerId(), modelHash)
    SetModelAsNoLongerNeeded(modelHash)

    Freework.PlayerData.ped = PlayerPedId()
    SetPedDefaultComponentVariation(Freework.PlayerData.ped)

    -- Weapons
    if type(playerData.weapons) == 'table' and next(playerData.weapons) then
        for weaponName, weaponData in pairs(playerData.weapons) do
            if Freework.DoesWeaponExist(weaponName) then
                local weaponHash <const> = joaat(weaponName)
                GiveWeaponToPed(Freework.PlayerData.ped, weaponHash, weaponData.ammo, false, false)
                SetPedWeaponTintIndex(Freework.PlayerData.ped, weaponHash, weaponData.tintIndex)
                if type(weaponData.components) == 'table' and next(weaponData.components) then
                    for i = 1, #weaponData.components do
                        local componentData = Freework.GetWeaponComponent(weaponName, weaponData.components[i])
                        if DoesWeaponTakeWeaponComponent(weaponHash, componentData.hash) then
                            GiveWeaponComponentToPed(Freework.PlayerData.ped, weaponHash, componentData.hash)
                        end
                    end
                end
            end
        end
    end
    
    FreezeEntityPosition(Freework.PlayerData.ped, true)

    if type(playerData.lastCoords) == 'table' then
        SetEntityCoordsNoOffset(Freework.PlayerData.ped, playerData.lastCoords.x, playerData.lastCoords.y, playerData.lastCoords.z)
        SetEntityHeading(Freework.PlayerData.ped, playerData.lastCoords.w)
    else
        local randomIndex <const> = math.random(1, #Config.spawnPoints)
        SetEntityCoordsNoOffset(Freework.PlayerData.ped, Config.spawnPoints[randomIndex].x, Config.spawnPoints[randomIndex].y, Config.spawnPoints[randomIndex].z)
        SetEntityHeading(Freework.PlayerData.ped, Config.spawnPoints[randomIndex].w)
    end

    FreezeEntityPosition(Freework.PlayerData.ped, false)
    LaunchChangeDetection()
    DoScreenFadeIn(500)
end)

RegisterNetEvent('freework:onPlayerDataChange')
AddEventHandler('freework:onPlayerDataChange', function(key, value)
    Freework.SetPlayerData(key, value)
end)

RegisterNetEvent('freework:onPlayerDeath')
AddEventHandler('freework:onPlayerDeath', function(killer, weaponHash)
    Freework.SetPlayerData('dead', true)
end)

RegisterNetEvent('freework:onPlayerRevived')
AddEventHandler('freework:onPlayerRevived', function()
    Freework.SetPlayerData('dead', false)
end)

RegisterNetEvent('freework:sendCommands')
AddEventHandler('freework:sendCommands', function(commands)
    local cmds = {}

    if type(commands) == 'table' and next(commands) then
        for commandName, commandData in pairs(commands) do
            if type(commandData.suggestions) == 'table' then
                table.insert(cmds, {
                    name = '/'..commandName,
                    help = commandData.suggestions.help,
                    params = commandData.suggestions.params
                })
            end
        end
    end

    TriggerEvent('chat:addSuggestions', cmds)
end)

AddEventHandler('gameEventTriggered', function(eventName, args)
    if eventName == 'CEventNetworkEntityDamage' then
        local victim <const> = args[1]
        local culprit <const> = args[2]
        local weaponHash <const> = args[7]
        local isDead <const> = args[6] == 1
        
        if victim == Freework.PlayerData.ped and isDead then
            TriggerEvent('freework:onPlayerDeath', culprit, weaponHash)
            TriggerServerEvent('freework:onPlayerDeath', NetworkGetNetworkIdFromEntity(culprit), weaponHash)
        end
    end
end)

RegisterNetEvent('freework:revivePlayer')
AddEventHandler('freework:revivePlayer', function()
    local playerCoords <const> = GetEntityCoords(Freework.PlayerData.ped)
    local playerHeading <const> = GetEntityHeading(Freework.PlayerData.ped)
    NetworkResurrectLocalPlayer(playerCoords.x, playerCoords.y, playerCoords.z, playerHeading, 1000, false)
    TriggerEvent('freework:onPlayerRevived')
    TriggerServerEvent('freework:onPlayerRevived')
end)

RegisterNetEvent('freework:sendNotification')
AddEventHandler('freework:sendNotification', function(message, flash, saveInBrief)
    Freework.SendNotification(message, flash, saveInBrief)
end)

RegisterNetEvent('freework:sendAdvancedNotification')
AddEventHandler('freework:sendAdvancedNotification', function(sender, subject, message, texture, iconType, backgroundColor, flash, saveInBrief)
    Freework.SendAdvancedNotification(sender, subject, message, texture, iconType, backgroundColor, flash, saveInBrief)
end)

RegisterNetEvent('freework:applyWeaponTint')
AddEventHandler('freework:applyWeaponTint', function(weaponHash, tintIndex)
    SetPedWeaponTintIndex(Freework.PlayerData.ped, weaponHash, tintIndex)
end)

RegisterNetEvent('freework:teleportToWaypoint')
AddEventHandler('freework:teleportToWaypoint', function()
    local blip <const> = GetFirstBlipInfoId(8)
    if not DoesBlipExist(blip) then return end
    
    CreateThread(function()
        local vehicleId <const> = GetVehiclePedIsIn(Freework.PlayerData.ped, false)
        local entityId <const> = (vehicleId ~= 0 and Freework.GetSeatPedIsUsing(Freework.PlayerData.ped, vehicleId) == -1) and vehicleId or Freework.PlayerData.ped
        local savedPosition <const> = vector4(GetEntityCoords(entityId), GetEntityHeading(entityId))
        local blipCoords <const> = GetBlipInfoIdCoord(blip)
        local groundFound, groundZ, height = false, 0.0, blipCoords.z
        local timeout = GetCloudTimeAsInt() + 5
        
        DoScreenFadeOut(250)
        while not IsScreenFadedOut() do Wait(0) end

        FreezeEntityPosition(entityId, true)
        SetPedCoordsKeepVehicle(Freework.PlayerData.ped, blipCoords.x, blipCoords.y, height)
        RequestCollisionAtCoord(blipCoords.x, blipCoords.y, height)

        while not groundFound and timeout > GetCloudTimeAsInt() do
            groundFound, groundZ = GetGroundZFor_3dCoord(blipCoords.x, blipCoords.y, height, false)
            height += 50.0
            Wait(0)
        end
       
        SetPedCoordsKeepVehicle(Freework.PlayerData.ped, not groundFound and savedPosition or vector3(blipCoords.x, blipCoords.y, groundZ))
        while not HasCollisionLoadedAroundEntity(Freework.PlayerData.ped) do Wait(0) end
        FreezeEntityPosition(entityId, false)
        DoScreenFadeIn(250)

        if not groundFound then
            Freework.SendNotification(Translate('error_teleport_to_marker'))
        end
    end)
end)

RegisterNetEvent('freework:repairVehicle')
AddEventHandler('freework:repairVehicle', function(networkId)
    if not NetworkDoesNetworkIdExist(networkId) then return end
    if not NetworkDoesEntityExistWithNetworkId(networkId) then return end

    local vehicle <const> = NetworkGetEntityFromNetworkId(networkId)
    if not DoesEntityExist(vehicle) then return end

    SetVehicleFixed(vehicle)
end)

RegisterNetEvent('freework:healPlayer')
AddEventHandler('freework:healPlayer', function()
    SetEntityHealth(Freework.PlayerData.ped, GetEntityMaxHealth(Freework.PlayerData.ped))
end)

RegisterNetEvent('freework:toggleNoclip')
AddEventHandler('freework:toggleNoclip', function()
    Freework.ToggleNoclip(not Freework.IsPlayerNoclip())
end)

RegisterNetEvent('freework:setWeather')
AddEventHandler('freework:setWeather', function(weatherName)
    SetOverrideWeather(weatherName)
end)

RegisterNetEvent('freework:setTime')
AddEventHandler('freework:setTime', function(hour)
    NetworkOverrideClockTime(hour, 0, 0)
end)