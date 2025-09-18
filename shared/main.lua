--[[
    VARIABLES
]]--

Freework = {}

--[[
    FUNCTIONS
]]--

---@return table
function GetSharedObject()
    return Freework
end

---@param groupName string
---@return boolean
function Freework.DoesGroupExist(groupName)
    assert(type(groupName) == 'string', "groupName is not a string!")
    return Config.groups[groupName] ~= nil
end

---@param groupName string
---@return string
function Freework.GetGroupLabel(groupName)
    assert(type(groupName) == 'string', "groupName is not a string!")
    if not Freework.DoesGroupExist(groupName) then return "" end
    return Config.groups[groupName]?.label or ""
end

---@param vipName string
---@return boolean
function Freework.DoesVipExist(vipName)
    assert(type(vipName) == 'string', "vipName is not a string!")
    return Config.vips[vipName] ~= nil
end

---@param vipName string
---@return string
function Freework.GetVipLabel(vipName)
    assert(type(vipName) == 'string', "vipName is not a string!")
    if not Freework.DoesVipExist(vipName) then return "" end
    return Config.vips[vipName]?.label or ""
end

---@param weaponName string
---@return boolean
function Freework.DoesWeaponExist(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    return Config.weapons[weaponName] ~= nil
end

---@param weaponName string
---@return string
function Freework.GetWeaponLabel(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName]?.label or "Label not found"
end

---@param weaponName string
---@return hash
function Freework.GetWeaponObject(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName]?.object or nil
end

---@param weaponName string
---@return hash
function Freework.GetWeaponHash(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName].hash
end

---@param weaponName string
---@return integer
function Freework.GetWeaponMaxAmmo(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName]?.maxAmmo or 0
end

---@param tintType string
---@return table
function Freework.GetWeaponTints(tintType)
    assert(type(tintType) == 'string', "tintType is not a string!")
    return Config.weaponTints[tintType] or {}
end

---@param weaponName string
---@return string
function Freework.GetWeaponTintType(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName]?.tintType
end

---@param weaponName string
---@return table
function Freework.GetWeaponComponents(weaponName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))
    return Config.weapons[weaponName]?.components or {}
end

---@param weaponName string
---@param componentName string
---@return table
function Freework.GetWeaponComponent(weaponName, componentName)
    assert(type(weaponName) == 'string', "weaponName is not a string!")
    assert(type(componentName) == 'string', "componentName is not a string!")

    weaponName = string.upper(weaponName)
    assert(Freework.DoesWeaponExist(weaponName), Translate('error_invalid_weapon'))

    local components <const> = Freework.GetWeaponComponents(weaponName)

    if type(components) == 'table' and next(components) then
        for i = 1, #components do 
            if string.lower(components[i].name) == string.lower(componentName) then
                return components[i]
            end
        end
    end

    return {}
end

---@param weaponHash integer
---@return string
function Freework.GetWeaponNameFromHash(weaponHash)
    assert(math.type(weaponHash) == 'integer', "weaponHash is not a integer!")

    for weaponName, weaponData in pairs(Config.weapons) do
        if weaponData.hash == weaponHash then
            return weaponName
        end
    end

    return ""
end

---@param x number
---@param y number
---@param z number
---@param radius number
---@param entityType integer
---@param sortByDistance? boolean
---@param models? table
---@return table
function Freework.GetEntitiesInRadius(x, y, z, radius, entityType, sortByDistance, models)
    local types <const> = {'CPed', 'CVehicle', 'CObject'}
    local entities <const> = GetGamePool(types[entityType])
    local nearestEntities = {}

    if type(entities) == 'table' and next(entities) then
        local allowedModels <const> = type(models) == 'table' and next(models) 

        for i = 1, #entities do
            local entityId <const> = entities[i]
            if not allowedModels or Freework.Table.Contains(models, GetEntityModel(entityId)) then
                local distance <const> = #(vector3(x+0.0, y+0.0, z+0.0) - GetEntityCoords(entityId))
                if distance <= radius+0.0 then
                    table.insert(nearestEntities, {
                        entityId = entityId,
                        distance = distance
                    })
                end
            end
        end

        if sortByDistance then
            table.sort(nearestEntities, function(a, b)
                return a.distance < b.distance
            end)
        end

        local copy = nearestEntities
        for i = 1, #nearestEntities do
            copy[i] = nearestEntities[i].entityId
        end
        nearestEntities = copy
    end

    return nearestEntities
end

---@param condition function
---@param timeout? integer
---@param interval? integer
---@return boolean
function Freework.WaitFor(condition, timeout, interval)
    assert(type(condition) == 'function', "condition is not a function!")

    timeout = timeout or 5000
    interval = interval or 0
    local expire = GetGameTimer() + timeout

    while not condition() and GetGameTimer() < expire do
        Wait(interval)
    end

    return condition()
end