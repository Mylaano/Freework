---@param coords vector3
---@param radius number
---@return integer
function Freework.GetClosestPlayer(coords, radius)
    assert(type(coords) == 'vector3', "coords is not a vector3!")
    assert(type(radius) == 'number', "radius is not a number!")

    local closestPlayer = 0
    local closestDistance = radius+0.0
    local players <const> = GetActivePlayers()

    for _, playerIndex in pairs(players) do
        if playerIndex ~= PlayerId() then
            local playerPed <const> = GetPlayerPed(playerIndex)
            if playerPed ~= -1 then
                local distance <const> = #(coords - GetEntityCoords(playerPed))
                if distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = playerIndex
                end
            end
        end
    end

    return closestPlayer
end

---@param message string
---@param flash? boolean
---@param saveInBrief? boolean
---@return nil
function Freework.SendNotification(message, flash, saveInBrief)
    assert(type(message) == 'string', "message is not a string!")
    if flash then assert(type(flash) == 'boolean', "flash is not a boolean!") end
    if saveInBrief then assert(type(saveInBrief) == 'boolean', "saveInBrief is not a boolean!") end

    BeginTextCommandThefeedPost("STRING")
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(flash, saveInBrief)
end

---@param sender string
---@param subject string
---@param message string
---@param texture string
---@param iconType? integer
---@param backgroundColor? integer
---@param flash? boolean
---@param saveInBrief? boolean
---@return nil
function Freework.SendAdvancedNotification(sender, subject, message, texture, iconType, backgroundColor, flash, saveInBrief)
    assert(type(sender) == 'string', "sender is not a string!")
    assert(type(subject) == 'string', "subject is not a string!")
    assert(type(message) == 'string', "message is not a string!")
    assert(type(texture) == 'string', "texture is not a string!")
    if iconType then assert(math.type(iconType) == 'integer', "iconType is not a integer!") end
    if backgroundColor then assert(math.type(backgroundColor) == 'integer', "backgroundColor is not a integer!") end
    if flash then assert(type(flash) == 'boolean', "flash is not a boolean!") end
    if saveInBrief then assert(type(saveInBrief) == 'boolean', "saveInBrief is not a boolean!") end
    
    AddTextEntry("advanceNotification", message)
    BeginTextCommandThefeedPost("advanceNotification")
    ThefeedSetNextPostBackgroundColor(backgroundColor or 140)
    if not HasStreamedTextureDictLoaded(texture) then
        RequestStreamedTextureDict(texture, true)
        while not HasStreamedTextureDictLoaded(texture) do Wait(0) end
    end
    EndTextCommandThefeedPostMessagetext(texture, texture, flash or false, iconType or 4, sender, subject)
    EndTextCommandThefeedPostTicker(flash or false, saveInBrief or false)
    SetStreamedTextureDictAsNoLongerNeeded(texture)
end

---@param text string
---@param duration integer
---@param drawImmediately? boolean
---@return nil
function Freework.ShowSubtitle(text, duration, drawImmediately)
    BeginTextCommandPrint("STRING")
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandPrint(duration, drawImmediately or true)
end

---@param ped integer
---@param vehicle integer
---@return integer
function Freework.GetSeatPedIsUsing(ped, vehicle)
    assert(math.type(ped) == 'integer', "ped is not a integer!")
    assert(math.type(vehicle) == 'integer', "vehicle is not a integer!")

    if not DoesEntityExist(ped) then return 255 end
    local pedModelHash <const> = GetEntityModel(ped)
    if not IsModelAPed(pedModelHash) then return 255 end
    
    if not DoesEntityExist(vehicle) then return 255 end
    local vehicleModelHash <const> = GetEntityModel(vehicle)
    if not IsModelAVehicle(vehicleModelHash) then return 255 end

    local maxSeats <const> = GetVehicleModelNumberOfSeats(vehicleModelHash)

    for i = 1, maxSeats do
        local seatIndex <const> = i - 2
        if GetPedInVehicleSeat(vehicle, seatIndex) == ped then
            return seatIndex
        end
    end

    return 255
end

---@return boolean
function Freework.IsPlayerLoaded()
    return type(Freework.PlayerData) == 'table' and next(Freework.PlayerData)
end

---@param key string
---@param value any
---@return nil
function Freework.SetPlayerData(key, value)
    assert(type(key) == 'string', "key is not a string!")
    assert(type(value), "value is empty!")

    if not Freework.IsPlayerLoaded() then return end
    Freework.PlayerData[key] = value
end

---@param key? string
---@return any
function Freework.GetPlayerData(key)
    if not Freework.IsPlayerLoaded() then return end

    if key then
        assert(type(key) == 'string', "key is not a string!")
        return Freework.PlayerData[key]
    end

    return Freework.PlayerData
end

---@param model string | integer
---@param x number
---@param y number
---@param z number
---@param heading number
---@param networked boolean
---@param cb function
---@return nil
function Freework.CreateVehicle(model, x, y, z, heading, networked, cb)
    assert(type(x) == 'number', "x is not a number!")
    assert(type(y) == 'number', "y is not a number!")
    assert(type(z) == 'number', "z is not a number!")
    assert(type(heading) == 'number', "heading is not a number!")
    assert(type(networked) == 'boolean', "networked is not a boolean!")

    if type(model) == 'string' then
        model = joaat(model)
    end

    assert(IsModelValid(model), "This model is invalid!")
    assert(IsModelAVehicle(model), "This model is not a vehicle!")

    RequestModel(model)
    local loaded <const> = Freework.WaitFor(function()
        return HasModelLoaded(model)
    end)

    assert(loaded, "An error occurred while loading the model.")
    
    local vehicleId <const> = CreateVehicle(model, x+0.0, y+0.0, z+0.0, heading+0.0, networked, false)
    SetModelAsNoLongerNeeded(model)

    local created <const> = Freework.WaitFor(function()
        return DoesEntityExist(vehicleId)
    end)

    assert(created, "An error occurred while creating the vehicle.")
    cb(vehicleId)
end

---@return nil
function LaunchChangeDetection()
    CreateThread(function()
        while Freework.IsPlayerLoaded() do
            -- Ped
            local playerPed <const> = PlayerPedId()
            if playerPed ~= Freework.PlayerData?.ped then
                TriggerEvent('freework:onPlayerDataChange', 'ped', playerPed)
                TriggerServerEvent('freework:onPlayerDataChange', 'ped', NetworkGetNetworkIdFromEntity(playerPed))
            end

            -- Pause
            local pauseMenuActive <const> = IsPauseMenuActive()
            if pauseMenuActive ~= Freework.PlayerData?.pauseMenuActive then
                Freework.SetPlayerData('pauseMenuActive', pauseMenuActive)
                TriggerEvent('freework:onPlayerPauseMenuChange', pauseMenuActive)
                TriggerServerEvent('freework:onPlayerPauseMenuChange', pauseMenuActive)
            end

            -- Weapon
            local _, weaponHash <const> = GetCurrentPedWeapon(Freework.PlayerData.ped, 1)
            if weaponHash ~= Freework.PlayerData?.currentWeapon then
                Freework.SetPlayerData('currentWeapon', weaponHash)
                TriggerEvent('freework:onPlayerWeaponChange', weaponHash)
                TriggerServerEvent('freework:onPlayerWeaponChange', weaponHash)
            end

            -- Ammo
            if weaponHash ~= `weapon_unarmed` and type(Freework.PlayerData.weapons) == 'table' then
                local ammo <const> = GetAmmoInPedWeapon(Freework.PlayerData.ped, weaponHash)
                local weaponName <const> = Freework.GetWeaponNameFromHash(weaponHash)
                if Freework.PlayerData.weapons[weaponName].ammo ~= ammo then
                    TriggerServerEvent('freework:setWeaponAmmo', weaponName, ammo)
                    Freework.PlayerData.weapons[weaponName].ammo = ammo
                end
            end

            -- Vehicle
            local vehicleId <const> = GetVehiclePedIsIn(Freework.PlayerData.ped, false)
            if vehicleId ~= 0 and not Freework.PlayerData.vehicle then
                Freework.SetPlayerData('vehicle', vehicleId)
                Freework.SetPlayerData('seat', Freework.GetSeatPedIsUsing(Freework.PlayerData.ped, vehicleId))
                TriggerEvent('freework:onPlayerEnteredVehicle', vehicleId, Freework.PlayerData.seat)
                if NetworkGetEntityIsNetworked(vehicleId) then
                    TriggerServerEvent('freework:onPlayerEnteredVehicle', NetworkGetNetworkIdFromEntity(vehicleId), Freework.PlayerData.seat)
                end
            elseif vehicleId == 0 and Freework.PlayerData.vehicle then
                TriggerEvent('freework:onPlayerExitedVehicle', Freework.PlayerData.vehicle, Freework.PlayerData.seat)
                if NetworkGetEntityIsNetworked(Freework.PlayerData.vehicle) then
                    TriggerServerEvent('freework:onPlayerExitedVehicle', NetworkGetNetworkIdFromEntity(Freework.PlayerData.vehicle), Freework.PlayerData.seat)
                end
                Freework.SetPlayerData('vehicle', nil)
                Freework.SetPlayerData('seat', nil)
            end

            Wait(1000)
        end
    end)
end