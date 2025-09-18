Freework.SecureEvents = {}

---@param playerId integer
---@param eventName string
---@param token string
---@return boolean
local function IsValidToken(playerId, eventName, token)
    assert(math.type(playerId) == 'integer', "playerId is not a integer!")
    if not DoesPlayerExist(playerId) then return false end
    
    assert(type(eventName) == 'string', "eventName is not a string!")
    if not Freework.SecureEvents[eventName] then return false end
    
    if type(token) ~= 'string' then return false end
    if not Freework.SecureEvents[eventName][playerId] or Freework.SecureEvents[eventName][playerId].token ~= token then return false end
    if Freework.SecureEvents[eventName][playerId].expiry < os.time() then return false end

    return true
end

---@param playerId integer
---@param eventName string
---@return string
local function RequestToken(playerId, eventName)
    assert(math.type(playerId) == 'integer', "playerId is not a integer!")
    if not DoesPlayerExist(playerId) then return false end
    
    assert(type(eventName) == 'string', "eventName is not a string!")
    if not Freework.SecureEvents[eventName] then return false end

    local token <const> = tostring(math.random(100000, 999999)) .. "-" .. os.time()
    Freework.SecureEvents[eventName][playerId] = {
        token = token,
        expiry = os.time() + 30
    }

    return token
end

---@param eventName string
---@param callback function
---@return nil
function Freework.RegisterServerEvent(eventName, callback)
    Freework.SecureEvents[eventName] = Freework.SecureEvents[eventName] or {}

    RegisterNetEvent(eventName)
    AddEventHandler(eventName, function(...)
        if not Freework.SecureEvents[eventName] then return end
        
        local _source <const> = source
        local packed = table.pack(...)
        local token <const> = packed[1]

        if not IsValidToken(_source, eventName, token) and Config.logs.enabled then
            Freework.SendDiscordMessage(Config.logs.webhookEvent, Translate('webhook_title_secure_event'), Translate('webhook_message_secure_event_invalid_token', eventName, _source))
            return
        end

        local ok, result = xpcall(function()
            callback(_source, table.unpack(packed, 2, packed.n))
        end, function(err)
            SendDebugMessage('error', "[Secure Event] [%s] error executing callback: %s\n%s", eventName, tostring(err), debug.traceback())
        end)
    end)
end

Freework.RegisterServerEvent('freework:requestNewToken', function(source, eventName)
    if not Freework.SecureEvents[eventName] and Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookEvent, Translate('webhook_title_secure_event'), Translate('webhook_message_secure_event_unsecured', _source, eventName))
        return
    end

    local token <const> = RequestToken(source, eventName)
    TriggerClientEvent('freework:setAuthToken', source, eventName, token)
end)
