Freework.Callbacks = {
    Server = {}
}

---@param callbackName string
---@param cb function
---@return nil
function Freework.RegisterServerCallback(callbackName, cb)
    Freework.Callbacks.Server[callbackName] = cb
end

RegisterNetEvent("freework:triggerServerCallback", function(name, requestId, ...)
    local src = source
    local cb = Freework.Callbacks.Server[name]
    if not cb then return end

    cb(src, function(...)
        TriggerClientEvent("freework:triggerServerCallback", src, requestId, ...)
    end, ...)
end)