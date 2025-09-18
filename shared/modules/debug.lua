local debugTypes <const> = {
    ['DEBUG'] =     { color = '^3',   debugRequired = true },
    ['ERROR'] =     { color = '^8' },
    ['WARNING'] =   { color = '^1' },
}

---@param debugType string
---@param message string
---@return nil
function SendDebugMessage(debugType, message)
    assert(type(debugType) == 'string', "debugType is not a string!")
    assert(type(message) == 'string', "message is not a string!")

    debugType = string.upper(debugType)
    assert(debugTypes[debugType], string.format("%s is not a valid debug type.", debugType))

    if not Config.debug and debugTypes[debugType]?.debugRequired then return end
    print(string.format("%s[%s] ^7%s", debugTypes[debugType].color, debugType, message))
end