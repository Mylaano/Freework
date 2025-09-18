Freework.Commands = {}

---@param commandName string | table
---@param groups string | table
---@param cb function
---@param allowConsole? boolean
---@param suggestions? table²
---@return nil
function Freework.RegisterCommand(commandName, groups, cb, allowConsole, suggestions)
    assert(type(commandName) == 'string' or type(commandName) == 'table', "commandName is not a string or table!")
    assert(type(groups) == 'string' or type(groups) == 'table', "groups is not a string or table!")
    assert(type(cb) == 'function', "cb is not a function!")

    if type(commandName) == 'table' and next(commandName) then
        for i = 1, #commandName do
            Freework.RegisterCommand(commandName[i], groups, cb, allowConsole, suggestions)
        end
        return
    end
    
    if Freework.Commands[commandName] then
        SendDebugMessage('warning', string.format("Command /%s has been rewrited.", commandName))

        if type(Freework.Commands[commandName].suggestions) == 'table' and next(Freework.Commands[commandName].suggestions) then
            TriggerClientEvent("chat:removeSuggestion", -1, '/' .. commandName)
        end

        if Freework.Commands[commandName].groups then
            if type(Freework.Commands[commandName].groups) == 'string' then
                if IsPrincipalAceAllowed('group.' .. Freework.Commands[commandName].groups, 'command.' .. commandName) then
                    ExecuteCommand(string.format("remove_ace group.%s command.%s allow", Freework.Commands[commandName].groups, commandName))
                end
            elseif type(Freework.Commands[commandName].groups) == 'table' and next(Freework.Commands[commandName].groups) then
                for _, groupName in ipairs(Freework.Commands[commandName].groups) do
                    if IsPrincipalAceAllowed('group.' .. groupName, 'command.' .. commandName) then
                        ExecuteCommand(string.format("remove_ace group.%s command.%s allow", groupName, commandName))
                    end
                end
            end
        end
    end

    if suggestions then
        assert(type(suggestions) == 'table', "suggestions is not a table!")
        TriggerClientEvent('chat:addSuggestion', -1, '/' .. commandName, suggestions.help, suggestions.params)
    end

    Freework.Commands[commandName] = {
        groups = groups,
        cb = cb,
        allowConsole = type(allowConsole) == 'boolean' and allowConsole or false,
        suggestions = suggestions or {}
    }

    RegisterCommand(commandName, function(source, args)
        local command <const> = Freework.Commands[commandName]

        if not command.allowConsole and source == 0 then
            SendDebugMessage('error', "Console is not allow to execute this command!")
            return
        end
        
        if command.suggestions and command.suggestions.params then
            if #args ~= #command.suggestions.params and (command.suggestions.params[#command.suggestions.params].type ~= 'string' or args[#args] == nil) then
                exports.chat.addMessage(source, {
                    color = { 255, 0, 0 },
                    args = { commandName, string.format("Le nombre d'arguments est invalide (Argument(s) donné(s): %d, Argument(s) demandé(s): %d)", #args, #command.suggestions.params) }
                })
                return
            end

            if type(command.suggestions.params) == 'table' and next(command.suggestions.params) then
                local argsSent = {}

                for paramId, paramData in ipairs(command.suggestions.params) do
                    if paramData.type == 'number' then
                        local arg = tonumber(args[paramId])
                        
                        if type(arg) ~= paramData.type then
                            exports.chat.addMessage(source, {
                                color = { 255, 0, 0 },
                                args = { commandName, string.format("Type de données de l'argument #%d invalide (Type donné: texte, Type demandé: nombre)", paramId) }
                            })
                            return
                        end

                        argsSent[paramData.name] = arg
                    elseif paramData.type == 'player' then
                        local arg = tonumber(args[paramId])

                        if args[paramId] == 'me' and source ~= 0 then
                            argsSent[paramData.name] = source
                        else
                            if type(arg) ~= 'number' then
                                exports.chat.addMessage(source, {
                                    color = { 255, 0, 0 },
                                    args = { commandName, string.format("Type de données de l'argument #%d invalide (Type donné: texte, Type demandé: nombre)", paramId) }
                                })
                                return
                            end

                            if not DoesPlayerExist(arg) then
                                if source > 0 then
                                    exports.chat.addMessage(source, Translate('invalid_player'))
                                else
                                    SendDebugMessage('error', "Invalid player")
                                end

                                return
                            end
    
                            argsSent[paramData.name] = arg
                        end
                    elseif paramData.type == 'string' then
                        local arg = tonumber(args[paramId])

                        if arg then
                            exports.chat.addMessage(source, {
                                color = { 255, 0, 0 },
                                args = { commandName, string.format("Type de données de l'argument #%d invalide (Type donné: nombre, Type demandé: texte)", paramId) }
                            })
                            return
                        end

                        argsSent[paramData.name] = #command.suggestions.params == paramId and table.concat(args, " ", paramId, #args) or args[paramId]
                    end
                end

                args = argsSent
            end
        end

        cb(source, args)
    end, true)

    if type(groups) == 'table' and next(groups) then
        for i = 1, #groups do
            ExecuteCommand(string.format("add_ace group.%s command.%s allow", groups[i], commandName))
        end
    elseif type(groups) == 'string' and string.len(groups) > 0 then
        ExecuteCommand(string.format("add_ace group.%s command.%s allow", groups, commandName))
    end
end