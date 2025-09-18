---@param playerId integer
---@param adminId integer
---@param reason string
---@param hour? integer
---@return nil
function BanPlayer(playerIdentifier, adminIdentifier, reason, hour)
    assert(type(playerIdentifier) == 'string', "playerIdentifier is not a string!")
    assert(type(adminIdentifier) == 'string', "adminIdentifier is not a string!")
    assert(type(reason) == 'string', "reason is not a string!")
    if hour then assert(math.type(hour) == 'integer', "hour is not a integer!") end

    MySQL.insert('INSERT INTO `bans` (`player_identifier`, `admin_identifier`, `date`, `reason`, `time`) VALUES (?, ?, ?, ?, ?)', {
        playerIdentifier, adminIdentifier, os.time(), reason, hour and (os.time() + (hour * 60 * 60)) or 0
    }, function(id)
        if id then
            local xPlayer <const> = Freework.GetPlayerFromIdentifier(playerIdentifier)
            if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

            DropPlayer(xPlayer.playerId, reason)
        end
    end)
end

---@param identifier string
---@param cb function
---@return nil
function UnbanPlayer(identifier, cb)
    MySQL.query('DELETE FROM `bans` where `player_identifier` = ? LIMIT 1', {
        identifier
    }, function(response)
        cb(response and type(response) == 'table' and next(response) and true or false)
    end)
end

---@param identifier string
---@param cb function
---@return nil
function CheckPlayerBan(identifier, cb)
    MySQL.query('SELECT * FROM `bans` WHERE `player_identifier` = ? LIMIT 1', {
        identifier
    }, function(response)
        if response and type(response) == 'table' and next(response) then
            cb(true, response[1])
        else
            cb(false, {})
        end
    end)
end

AddEventHandler('playerConnecting', function(playerName, setKickReason, deferrals)
    local _source <const> = source
    deferrals.defer()
    Wait(50)

    local identifier <const> = GetPlayerIdentifierByType(_source, 'license')
    CheckPlayerBan(identifier, function(isBanned, banData)
        if isBanned then       
            if banData.time ~= 0 and os.time() >= banData.time then
                UnbanPlayer(identifier, function(success)
                    if success then
                        deferrals.done()
                    end
                end)
            else
                local cardData = {
                    type = "AdaptiveCard",
                    body = {
                        {
                            type = "TextBlock",
                            text = Translate('ban_title'),
                            weight = "bolder",
                            size = "large",
                            color = "attention"
                        },
                        {
                            type = "TextBlock",
                            text = Translate('ban_message', banData.reason, os.date("%d/%m/%Y %H:%M:%S", banData.date), banData.time > 0 and os.date("%d/%m/%Y %H:%M:%S", banData.time) or Translate('permanent')),
                            size = "large",
                            wrap = true
                        }
                    },
                    actions = {
                        {
                            type = "Action.OpenUrl",
                            title = Translate('unban_button'),
                            url = Config.discord.inviteLink
                        }
                    },
                    schema = "http://adaptivecards.io/schemas/adaptive-card.json",
                    version = "1.2"
                }
            
                deferrals.presentCard(cardData, function(data, rawData) end)
            end
        else
            deferrals.done()
        end
    end)
end)