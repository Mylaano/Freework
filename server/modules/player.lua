local players = {}

---@return table
function Freework.GetPlayers()
    return players or {}
end

---@param playerId integer
---@return table
function Freework.GetPlayerFromId(playerId)
    assert(math.type(playerId) == 'integer', "playerId is not a integer!")
    return players[playerId] or {}
end

---@param identifier string
---@return table
function Freework.GetPlayerFromIdentifier(identifier)
    assert(type(identifier) == 'string', "identifier is not a string!")

    local players <const> = Freework.GetPlayers()
    if type(players) == 'table' and next(players) then
        for _, xPlayer in pairs(players) do
            if xPlayer.getIdentifier() == identifier then
                return xPlayer
            end
        end
    end

    return {}
end

---@param playerId integer
---@return nil
function CheckPlayerAccount(playerId)
    assert(math.type(playerId) == 'integer', "playerId is not a integer!")
    local identifier <const> = GetPlayerIdentifierByType(playerId, 'license')

    MySQL.query('SELECT * FROM `accounts` WHERE `identifier` = ? LIMIT 1', {
        identifier
    }, function(response)
        if response then
            if type(response) == 'table' and next(response) then
                players[playerId] = CreatePlayer(
                    response[1].id, 
                    playerId, 
                    identifier, 
                    response[1].group,
                    json.decode(response[1].vip),
                    json.decode(response[1].last_coords),
                    response[1].last_bucket,
                    json.decode(response[1].weapons)
                )
                SendDebugMessage('debug', string.format("Account ^2%s (%d) ^7has been loaded.", players[playerId].getName(), playerId))
                LoadPlayerAccount(playerId, players[playerId], false)
            else
                MySQL.insert('INSERT INTO `accounts` (`identifier`, `registration_date`) VALUES (?, ?)', {
                    identifier, os.time()
                }, function(id)
                    if id then
                        players[playerId] = CreatePlayer(
                            id,
                            playerId, 
                            identifier,
                            'player', -- group
                            {}, -- vip
                            vector4(0.0, 0.0, 0.0, 0.0), -- last coords
                            0,  -- last bucket
                            {} -- weapons
                        )
                        SendDebugMessage('debug', string.format("Player ^2%s (%d) ^7has been created.", players[playerId].getName(), playerId))
                        LoadPlayerAccount(playerId, players[playerId], true)
                    end
                end)
            end
        else
            SendDebugMessage('error', "An error occured when load player data.")
        end
    end)
end

---@param playerId integer
---@param playerData table
---@param isNew boolean
---@return nil
function LoadPlayerAccount(playerId, playerData, isNew)
    ExecuteCommand(string.format("add_principal identifier.%s group.%s", playerData.getIdentifier(), playerData.getGroup()))
    TriggerClientEvent('freework:onPlayerLoaded', playerId, players[playerId], isNew)
    TriggerEvent('freework:onPlayerLoaded', playerId, players[playerId], isNew)
end

---@param id integer
---@param playerId integer
---@param identifier string
---@param group string
---@param vip table
---@param lastCoords vector4
---@param lastBucket integer
---@param weapons table
---@return table
function CreatePlayer(id, playerId, identifier, group, vip, lastCoords, lastBucket, weapons)
    local self = {}
    self.id = id
    self.playerId = playerId
    self.identifier = identifier
    self.name = GetPlayerName(playerId)
    self.group = group
    self.vip = vip
    self.lastCoords = lastCoords
    self.lastBucket = lastBucket
    self.weapons = weapons

    ---@return string
    function self.getIdentifier()
        return self?.identifier or ""
    end
    
    ---@return string
    function self.getName()
        return self?.name or ""
    end

    ---@param message string
    ---@param flash? boolean
    ---@param saveInBrief? boolean
    ---@return nil
    function self.sendNotification(message, flash, saveInBrief)
        assert(type(message) == 'string', "message is not a string!")
        if flash then assert(type(flash) == 'boolean', "flash is not a boolean!") end
        if saveInBrief then assert(type(saveInBrief) == 'boolean', "saveInBrief is not a boolean!") end
        TriggerClientEvent('freework:sendNotification', self.playerId, message, flash, saveInBrief)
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
    function self.sendAdvancedNotification(sender, subject, message, texture, iconType, backgroundColor, flash, saveInBrief)
        assert(type(sender) == 'string', "sender is not a string!")
        assert(type(subject) == 'string', "subject is not a string!")
        assert(type(message) == 'string', "message is not a string!")
        assert(type(texture) == 'string', "texture is not a string!")
        if iconType then assert(math.type(iconType) == 'integer', "iconType is not a integer!") end
        if backgroundColor then assert(math.type(backgroundColor) == 'integer', "backgroundColor is not a integer!") end
        if flash then assert(type(flash) == 'boolean', "flash is not a boolean!") end
        if saveInBrief then assert(type(saveInBrief) == 'boolean', "saveInBrief is not a boolean!") end
        TriggerClientEvent('freework:sendAdvancedNotification', self.playerId, sender, subject, message, texture, iconType, backgroundColor, flash, saveInBrief)
    end

    ---@param name string
    ---@param time integer
    ---@return nil
    function self.setVip(name, time)
        assert(type(name) == 'string', "name is not a string!")
        assert(math.type(time) == 'integer', "time is not a integer!")
        assert(Freework.DoesVipExist(name), string.format("%s is not a valid vip!", name))

        local vip <const> = { name = name, time = os.time() + time }
        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'vip', vip)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'vip', vip)
        self.vip = vip
    end

    ---@return boolean
    function self.isVip()
        if type(self.vip) ~= 'table' or not next(self.vip) then return false end
        if type(self.vip.name) ~= 'string' or math.type(self.vip.time) ~= 'integer' then return false end
        return self.vip.time > os.time() 
    end

    ---@return table
    function self.getVip()
        if not self.isVip() then return {} end
        return self?.vip or {}
    end

    ---@param group string
    ---@return nil
    function self.setGroup(group)
        assert(type(group) == 'string', "group is not a string!")
        assert(Freework.DoesGroupExist(group), string.format("%s is not a valid group!", group))

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'group', group)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'group', group)
        self.group = group
    end

    ---@param weaponName string
    ---@param ammo integer
    ---@return nil
    function self.giveWeapon(weaponName, ammo)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(Freework.DoesWeaponExist(weaponName), Translate('invalid_weapon'))
        assert(math.type(ammo) == 'integer', "ammo is not a integer!")
        
        weaponName = string.upper(weaponName)
        if self.weapons[weaponName] then return end

        self.weapons[weaponName] = {
            ammo = ammo,
            components = {},
            tintIndex = 0
        }

        local weaponHash <const> = Freework.GetWeaponHash(weaponName)
        GiveWeaponToPed(self.getPed(), weaponHash, ammo, false, true)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@return nil
    function self.removeWeapon(weaponName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(Freework.DoesWeaponExist(weaponName), Translate('invalid_weapon'))
        
        weaponName = string.upper(weaponName)
        if not self.hasWeapon(weaponName) then return end

        local weaponHash <const> = Freework.GetWeaponHash(weaponName)
        RemoveWeaponFromPed(self.getPed(), weaponHash)
        self.weapons[weaponName] = nil

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@return boolean
    function self.hasWeapon(weaponName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")

        weaponName = string.upper(weaponName)
        return self.weapons[weaponName] ~= nil
    end

    ---@param weaponName string
    ---@return integer
    function self.getAmmo(weaponName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")

        weaponName = string.upper(weaponName)
        return self.weapons[weaponName]?.ammo or 0
    end

    ---@param weaponName string
    ---@param ammo integer
    ---@return nil
    function self.setAmmo(weaponName, ammo)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(math.type(ammo) == 'integer', "ammo is not a integer!")

        weaponName = string.upper(weaponName)

        local maxAmmo <const> = Freework.GetWeaponMaxAmmo(weaponName)
        local nextAmmo <const> = ammo > maxAmmo and maxAmmo or ammo
        self.weapons[weaponName].ammo = nextAmmo
        SetPedAmmo(self.getPed(), joaat(weaponName), nextAmmo)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@param ammo integer
    ---@return nil
    function self.giveAmmo(weaponName, ammo)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(math.type(ammo) == 'integer', "ammo is not a integer!")

        weaponName = string.upper(weaponName)

        local maxAmmo <const> = Freework.GetWeaponMaxAmmo(weaponName)
        local currentAmmo <const> = self.getAmmo(weaponName)
        local nextAmmo <const> = (currentAmmo + ammo) > maxAmmo and maxAmmo or (currentAmmo + ammo)
        self.weapons[weaponName].ammo = nextAmmo
        SetPedAmmo(self.getPed(), joaat(weaponName), nextAmmo)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@param ammo integer
    ---@return nil
    function self.removeAmmo(weaponName, ammo)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(math.type(ammo) == 'integer', "ammo is not a integer!")

        weaponName = string.upper(weaponName)

        local currentAmmo <const> = self.getAmmo(weaponName)
        local nextAmmo <const> = (currentAmmo - ammo) < 0 and 0 or (currentAmmo - ammo)
        self.weapons[weaponName].ammo = nextAmmo
        SetPedAmmo(self.getPed(), joaat(weaponName), nextAmmo)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@param tintIndex integer
    ---@return nil
    function self.giveWeaponTint(weaponName, tintIndex)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(math.type(tintIndex) == 'integer', "tintIndex is not a integer!")

        weaponName = string.upper(weaponName)

        local tintType <const> = Freework.GetWeaponTintType(weaponName)
        local tints <const> = Freework.GetWeaponTints(tintType)
        if type(tints) ~= 'table' or not next(tints) then return end
        if not tints[tintIndex] then return end

        self.weapons[weaponName].tintIndex = tintIndex
        TriggerClientEvent('freework:applyWeaponTint', self.playerId, joaat(weaponName), tintIndex)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@param componentName string
    ---@return nil
    function self.giveWeaponComponent(weaponName, componentName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(type(componentName) == 'string', "componentName is not a string!")

        weaponName = string.upper(weaponName)
        
        local component <const> = Freework.GetWeaponComponent(weaponName, componentName)
        if type(component) ~= 'table' or not next(component) then return end

        if self.hasWeaponComponent(weaponName, componentName) then return end
        table.insert(self.weapons[weaponName].components, componentName)
        GiveWeaponComponentToPed(self.getPed(), joaat(weaponName), component.hash)

        TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
        TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
    end

    ---@param weaponName string
    ---@param componentName string
    ---@return nil
    function self.removeWeaponComponent(weaponName, componentName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(type(componentName) == 'string', "componentName is not a string!")

        weaponName = string.upper(weaponName)
        
        local component <const> = Freework.GetWeaponComponent(weaponName, componentName)
        if type(component) ~= 'table' or not next(component) then return end

        if not self.hasWeaponComponent(weaponName, componentName) then return end
        
        for _, name in ipairs(self.weapons[weaponName].components) do
            if string.lower(name) == string.lower(componentName) then
                RemoveWeaponComponentFromPed(self.getPed(), joaat(weaponName), component.hash)
        
                TriggerEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
                TriggerClientEvent('freework:onPlayerDataChange', self.playerId, 'weapons', self.weapons)
                break
            end
        end
    end

    ---@param weaponName string
    ---@param componentName string
    ---@return boolean
    function self.hasWeaponComponent(weaponName, componentName)
        assert(type(weaponName) == 'string', "weaponName is not a string!")
        assert(type(componentName) == 'string', "componentName is not a string!")

        weaponName = string.upper(weaponName)
        
        local component <const> = Freework.GetWeaponComponent(weaponName, componentName)
        if type(component) ~= 'table' or not next(component) then return false end

        return Freework.Table.Contains(self.weapons[weaponName].components, componentName)
    end

    ---@return string
    function self.getGroup()
        return self?.group or "player"
    end

    ---@return integer
    function self.getPed()
        return GetPlayerPed(self.playerId)
    end

    ---@return vector4
    function self.getCoords()
        local ped <const> = self.getPed()
        return vector4(GetEntityCoords(ped), GetEntityHeading(ped))
    end

    ---@return integer
    function self.getBucket()
        return GetPlayerRoutingBucket(self.playerId)
    end
    
    ---@return integer
    function self.setBucket(bucket)
        assert(math.type(bucket) == 'integer', "bucket is not a integer!")

        TriggerClientEvent('freework:onPlayerBucketChange', playerId, bucket)
        TriggerEvent('freework:onPlayerBucketChange', playerId, bucket)
        SetPlayerRoutingBucket(self.playerId, bucket)
    end

    ---@return function?
    function self.save(cb)
        MySQL.update('UPDATE `accounts` SET `vip` = ?, `group` = ?, `last_coords` = ?, `last_bucket` = ?, `weapons` = ? WHERE `id` = ? LIMIT 1', {
            json.encode(self.vip), self.group, json.encode(self.getCoords()), self.getBucket(), json.encode(self.weapons), self.id
        }, function(affectedRows)
            if cb then
                cb(affectedRows ~= nil)
            end
        end)
    end

    return self
end

RegisterNetEvent('freework:onPlayerUnloaded')
AddEventHandler('freework:onPlayerUnloaded', function(playerId, reason)
    local xPlayer <const> = Freework.GetPlayerFromId(playerId)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end
    
    xPlayer.save(function(success)
        SendDebugMessage('debug', string.format("%s (%d) has disconnected, reason: %s", xPlayer.getName(), playerId, reason))
        players[playerId] = nil
    end)
end)