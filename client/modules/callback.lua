Freework.Callbacks = {
    Server = {}
}

---@param callbackName string
---@param cb function
---@param ... any
---@return integer
function Freework.TriggerServerCallback(callbackName, cb, ...)
    local requestId = #Freework.Callbacks.Server + 1

    Freework.Callbacks.Server[requestId] = cb
    TriggerServerEvent("freework:triggerServerCallback", callbackName, requestId, ...)

    return requestId
end

RegisterNetEvent("freework:triggerServerCallback", function(requestId, ...)
    if Freework.Callbacks.Server[requestId] then
        Freework.Callbacks.Server[requestId](...)
        Freework.Callbacks.Server[requestId] = nil
    end
end)