RegisterNetEvent('freework:onPlayerConnect')
AddEventHandler('freework:onPlayerConnect', function()
    local _source <const> = source
    CheckPlayerAccount(_source)
end)

RegisterNetEvent('freework:onPlayerLoaded')
AddEventHandler('freework:onPlayerLoaded', function(playerId, xPlayer)
    if math.type(xPlayer.lastBucket) == 'integer' then
        xPlayer.setBucket(xPlayer.lastBucket)
    end
    
    TriggerClientEvent('freework:sendCommands', playerId, Freework.Commands)
end)

AddEventHandler('playerDropped', function(reason, resourceName, clientDropReason)
    local _source <const> = source
    TriggerEvent('freework:onPlayerUnloaded', _source, reason)
    TriggerClientEvent('freework:onPlayerUnloaded', _source, reason)
end)

RegisterNetEvent('freework:setWeaponAmmo')
AddEventHandler('freework:setWeaponAmmo', function(weaponName, ammo)
    local _source <const> = source
    local xPlayer <const> = Freework.GetPlayerFromId(_source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end
    xPlayer.setAmmo(weaponName, ammo)
end)