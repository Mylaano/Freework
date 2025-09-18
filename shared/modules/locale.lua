locale = {}

---@param key string
---@param ... any
---@return string
function Translate(key, ...)
    if not locale[Config.locale] then
        return string.format("File %s.lua does not exist", Config.locale)
    end
    
    if not locale[Config.locale][key] then
        return string.format("%s does not exist into %s.lua file", key, Config.locale)
    end

    return string.format(locale[Config.locale][key], ...)
end