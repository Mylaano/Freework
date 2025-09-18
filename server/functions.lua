---@param message string
---@return nil
function SendConsoleMessage(message)
    assert(type(message) == 'string', "message is not a string!")
    print("^5[CONSOLE] ^7" .. message)
end

---@param webhookUrl string
---@param title string
---@param message string
---@return nil
function Freework.SendDiscordMessage(webhookUrl, title, message)
    assert(type(webhookUrl) == 'string', "webhookUrl is not a string!")
    assert(type(title) == 'string', "title is not a string!")
    assert(type(message) == 'string', "message is not a string!")

    PerformHttpRequest(webhookUrl, nil, 'POST', json.encode({
        username = Config.discord.botName,
        avatar_url = Config.discord.iconUrl,
        embeds = {
            {
                ["color"] = Config.discord.color,
                ["author"] = {
                    ["icon_url"] = Config.discord.iconUrl,
                    ["name"] = Config.discord.serverName..' - Logs',
                },
                ["title"] = title,
                ["description"] = message,
    
                ["footer"] = {
                    ["text"] = os.date(Config.discord.dateFormat),
                }
            }
        }
    }), {
        ['Content-Type'] = 'application/json'
    })
end

---@param model string | integer
---@param x number
---@param y number
---@param z number
---@param heading number
---@param cb function
---@return nil
function Freework.CreateVehicle(model, x, y, z, heading, cb)
    assert(type(x) == 'number', "x is not a number!")
    assert(type(y) == 'number', "y is not a number!")
    assert(type(z) == 'number', "z is not a number!")
    assert(type(heading) == 'number', "heading is not a number!")

    if type(model) == 'string' then
        model = joaat(model)
    end
    
    local vehicleId <const> = CreateVehicle(model, x+0.0, y+0.0, z+0.0, heading+0.0, true, false)

    local created <const> = Freework.WaitFor(function()
        return DoesEntityExist(vehicleId)
    end)

    assert(created, "An error occurred while creating the vehicle.")
    SetEntityOrphanMode(vehicleId, 2)

    cb(vehicleId)
end