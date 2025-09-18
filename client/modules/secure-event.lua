Freework.SecureEvents = {
    tokens = {},
    pending = {}
}

RegisterNetEvent('freework:setAuthToken')
AddEventHandler('freework:setAuthToken', function(eventName, token)
    Freework.SecureEvents.tokens[eventName] = {
        token = token,
        expiry = GetCloudTimeAsInt() + 30
    }

    if Freework.SecureEvents.pending[eventName] then
        local args = Freework.SecureEvents.pending[eventName]
        Freework.SecureEvents.pending[eventName] = nil
        Freework.TriggerServerEvent(eventName, table.unpack(args, 1, args.n))
    end
end)

---@param eventName string
---@param args any
---@return nil
function Freework.TriggerServerEvent(eventName, ...)
    local tokenData = Freework.SecureEvents.tokens[eventName]
    local now <const> = GetCloudTimeAsInt()

    if not tokenData or tokenData.expiry <= now then
        Freework.SecureEvents.pending[eventName] = table.pack(...)
        Freework.TriggerServerEvent('freework:requestNewToken', eventName)
        return
    end

    TriggerServerEvent(eventName, tokenData.token, ...)
end
