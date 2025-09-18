Freework.Table = {}

---@param tb table
---@param value any
---@return boolean
function Freework.Table.Contains(tb, value)
    if type(tb) == 'table' and next(tb) then
        for _, v in pairs(tb) do
            if v == value then
                return true
            end
        end
    end
    return false
end