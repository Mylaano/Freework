Freework.RegisterCommand("giveweapon", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end
    
    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_weapon'))
        end
        return
    end

    xTarget.giveWeapon(args.weaponName, args.ammo)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)

    if source == 0 then
        SendConsoleMessage(Translate('console_give_weapon', weaponLabel, args.ammo, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_give_weapon', weaponLabel, args.ammo, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_giveweapon', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), weaponLabel, args.ammo, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_giveweapon'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' },
        { name = "ammo",        help = Translate('command_help_param_ammo_amount'), type = 'number' }
    }
})

Freework.RegisterCommand("removeweapon", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    xTarget.removeWeapon(args.weaponName)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_remove_weapon', weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_remove_weapon', weaponLabel, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_removeweapon', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_removeweapon'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' }
    }
})

Freework.RegisterCommand("setammo", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    if args.ammo <= 0 then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_ammo_amount'))
        else
            xPlayer.sendNotification(Translate('invalid_ammo_amount'))
        end
        return
    end

    xTarget.setAmmo(args.weaponName, args.ammo)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_set_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_set_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    end
        
    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_setammo', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), args.ammo, weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_setammo'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' },
        { name = "ammo",        help = Translate('command_help_param_ammo_amount'), type = 'number' }
    }
})

Freework.RegisterCommand("giveammo", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    if args.ammo <= 0 then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_ammo_amount'))
        else
            xPlayer.sendNotification(Translate('invalid_ammo_amount'))
        end
        return
    end

    xTarget.giveAmmo(args.weaponName, args.ammo)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_give_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_give_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_giveammo', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), args.ammo, weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_giveammo'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' },
        { name = "ammo",        help = Translate('command_help_param_ammo_amount'), type = 'number' }
    }
})

Freework.RegisterCommand("removeammo", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    if args.ammo <= 0 then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_ammo_amount'))
        else
            xPlayer.sendNotification(Translate('invalid_ammo_amount'))
        end
        return
    end

    xTarget.removeAmmo(args.weaponName, args.ammo)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_remove_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_remove_ammo', args.ammo, weaponLabel, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_removeammo', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), args.ammo, weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_removeammo'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' },
        { name = "ammo",        help = Translate('command_help_param_ammo_amount'), type = 'number' }
    }
})

Freework.RegisterCommand("giveweaponcomponent", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    local component <const> = Freework.GetWeaponComponent(args.weaponName, args.componentName)
    if type(component) ~= 'table' or not next(component) then
        xPlayer.sendNotification(Translate('invalid_weapon_component'))
        return
    end

    xTarget.giveWeaponComponent(args.weaponName, args.componentName)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)

    if source == 0 then
        SendConsoleMessage(Translate('console_give_weapon_component', component.label, weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_give_weapon_component', component.label, weaponLabel, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_giveweaponcomponent', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), component.label, weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_giveweaponcomponent'),
    params = {
        { name = "playerId",        help = Translate('command_help_param_player'),          type = 'player' },
        { name = "weaponName",      help = Translate('command_help_param_weaponname'),      type = 'string' },
        { name = "componentName",   help = Translate('command_help_param_componentname'),   type = 'string' }
    }
})

Freework.RegisterCommand("removeweaponcomponent", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    if not xTarget.hasWeapon(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_weapon'))
        else
            xPlayer.sendNotification(Translate('player_has_not_weapon'))
        end
        return
    end

    local component <const> = Freework.GetWeaponComponent(args.weaponName, args.componentName)
    if type(component) ~= 'table' or not next(component) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon_component'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon_component'))
        end
        return
    end

    if not xTarget.hasWeaponComponent(args.weaponName, args.componentName) then
        if source == 0 then
            SendConsoleMessage(Translate('player_has_not_component'))
        else
            xPlayer.sendNotification(Translate('player_has_not_component'))
        end
        return
    end

    xTarget.removeWeaponComponent(args.weaponName, args.componentName)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_remove_weapon_component', component.label, weaponLabel, xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_remove_weapon_component', component.label, weaponLabel, xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_removeweaponcomponent', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), component.label, weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_removeweaponcomponent'),
    params = {
        { name = "playerId",        help = Translate('command_help_param_player'),          type = 'player' },
        { name = "weaponName",      help = Translate('command_help_param_weaponname'),      type = 'string' },
        { name = "componentName",   help = Translate('command_help_param_componentname'),   type = 'string' }
    }
})

Freework.RegisterCommand("giveweapontint", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget = Freework.GetPlayerFromId(source)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if not Freework.DoesWeaponExist(args.weaponName) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon'))
        end
        return
    end

    local tintType <const> = Freework.GetWeaponTintType(args.weaponName)
    local tints <const> = Freework.GetWeaponTints(tintType)
    if not tints[args.tintIndex] then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_weapon_tint'))
        else
            xPlayer.sendNotification(Translate('invalid_weapon_tint'))
        end
        return
    end

    xTarget.giveWeaponTint(args.weaponName, args.tintIndex)

    local weaponLabel <const> = Freework.GetWeaponLabel(args.weaponName)
    if source == 0 then
        SendConsoleMessage(Translate('console_give_weapon_tint', tints[args.tintIndex], weaponLabel, GetPlayerName(args.playerId), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_give_weapon_tint', tints[args.tintIndex], weaponLabel, GetPlayerName(args.playerId), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_giveweapontint', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), tints[args.tintIndex], weaponLabel, xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_giveweapontint'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "weaponName",  help = Translate('command_help_param_weaponname'),  type = 'string' },
        { name = "tintIndex",   help = Translate('command_help_param_tint'),        type = 'number' }
    }
})

Freework.RegisterCommand("revive", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end
    
    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    TriggerClientEvent('freework:revivePlayer', args.playerId)

    if source == 0 then
        SendConsoleMessage(Translate('console_revive', xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_revive', xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_revive', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_revive'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("setbucket", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end
    
    xTarget.setBucket(args.bucket)

    if source == 0 then
        SendConsoleMessage(Translate('console_set_bucket', xTarget.getName(), args.playerId, args.bucket))
    else
        xPlayer.sendNotification(Translate('admin_set_bucket', xTarget.getName(), args.playerId, args.bucket))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_setbucket', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier(), args.bucket))
    end
end, true, {
    help = Translate('command_help_setbucket'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'), type = 'player' },
        { name = "bucket",      help = Translate('command_help_param_bucket'), type = 'number' }
    }
})

Freework.RegisterCommand("ban", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end
    
    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if source == 0 then
        SendConsoleMessage(Translate('console_ban', xTarget.getName(), args.playerId, args.reason))
    else
        xPlayer.sendNotification(Translate('admin_ban', xTarget.getName(), args.playerId, args.reason))
    end
    
    BanPlayer(xTarget.getIdentifier(), source == 0 and "Console" or xPlayer.getIdentifier(), args.reason)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_ban', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier(), args.reason))
    end
end, true, {
    help = Translate('command_help_ban'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'), type = 'player' },
        { name = "reason",      help = Translate('command_help_param_reason'), type = 'string' }
    }
})

Freework.RegisterCommand("unban", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    CheckPlayerBan(args.identifier, function(isBanned, banData)
        if not isBanned then
            if source == 0 then
                SendConsoleMessage(Translate('player_not_banned', args.identifier))
            else
                xPlayer.sendNotification(Translate('player_not_banned', args.identifier))
            end
            return
        end

        UnbanPlayer(args.identifier, function(success)
            if success then
                if source == 0 then
                    SendConsoleMessage(Translate('admin_unban', args.identifier))
                else
                    xPlayer.sendNotification(Translate('admin_unban', args.identifier))
                end
                
                if Config.logs.enabled then
                    Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_unban', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), args.identifier))
                end
            end
        end)
    end)
end, true, {
    help = Translate('command_help_unban'),
    params = {
        { name = "identifier",    help = Translate('command_help_param_identifier'), type = 'string' }
    }
})

Freework.RegisterCommand("baninfo", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    CheckPlayerBan(args.identifier, function(isBanned, banData)
        if not isBanned then
            if source == 0 then
                SendConsoleMessage(Translate('player_not_banned', args.identifier))
            else
                xPlayer.sendNotification(Translate('player_not_banned', args.identifier))
            end
            return
        end

        if source == 0 then
            SendConsoleMessage(Translate('admin_baninfo', os.date("%d/%m/%Y %H:%M:%S", banData.date), banData.time > 0 and os.date("%d/%m/%Y %H:%M:%S", banData.time) or Translate('permanent'), banData.reason))
        else
            xPlayer.sendNotification(Translate('admin_baninfo', os.date("%d/%m/%Y %H:%M:%S", banData.date), banData.time > 0 and os.date("%d/%m/%Y %H:%M:%S", banData.time) or Translate('permanent'), banData.reason))
        end
    end)
end, true, {
    help = Translate('command_help_baninfo'),
    params = {
        { name = "identifier",    help = Translate('command_help_param_identifier'), type = 'string' }
    }
})

Freework.RegisterCommand("tempban", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end
    
    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    if source == 0 then
        SendConsoleMessage(Translate('console_tempban', xTarget.getName(), args.playerId, args.hour, args.reason))
    else
        xPlayer.sendNotification(Translate('admin_tempban', xTarget.getName(), args.playerId, args.hour, args.reason))
    end
    
    BanPlayer(xTarget.getIdentifier(), source == 0 and "Console" or xPlayer.getIdentifier(), args.reason, args.hour)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_tempban', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier(), args.hour, args.reason))
    end
end, true, {
    help = Translate('command_help_tempban'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "hour",        help = Translate('command_help_param_duration'),    type = 'number' },
        { name = "reason",      help = Translate('command_help_param_reason'),      type = 'string' }
    }
})

Freework.RegisterCommand("tpm", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end
    
    TriggerClientEvent('freework:teleportToWaypoint', source)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_tpm', xPlayer.getName(), xPlayer.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_tpm')
})

Freework.RegisterCommand("slap", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    local targetCoords <const> = GetEntityCoords(xTarget.getPed())
    SetEntityCoords(xTarget.getPed(), targetCoords.x, targetCoords.y, targetCoords.z + 3.0)
    
    if source == 0 then
        SendConsoleMessage(Translate('console_slap', xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_slap', xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_slap', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_slap'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("goto", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    local targetCoords <const> = GetEntityCoords(xTarget.getPed())
    SetEntityCoords(xPlayer.getPed(), targetCoords.x, targetCoords.y, targetCoords.z)
    xPlayer.setBucket(xTarget.getBucket())
    xPlayer.sendNotification(Translate('admin_goto', xTarget.getName(), args.playerId))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_goto', xPlayer.getName(), xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_goto'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("bring", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    local playerCoords <const> = GetEntityCoords(xPlayer.getPed())
    SetEntityCoords(xTarget.getPed(), playerCoords.x, playerCoords.y, playerCoords.z)
    xPlayer.sendNotification(Translate('admin_bring', xTarget.getName(), args.playerId))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_bring', xPlayer.getName(), xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_bring'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("kick", {"moderator", "admin"}, function(source, args)
    DropPlayer(args.playerId, args.reason)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_kick', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier(), args.reason))
    end
end, true, {
    help = Translate('command_help_kick'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'), type = 'player' },
        { name = "reason",      help = Translate('command_help_param_reason'), type = 'string' }
    }
})

Freework.RegisterCommand("freeze", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    FreezeEntityPosition(xTarget.getPed(), true)
    xPlayer.sendNotification(Translate('admin_freeze', xTarget.getName(), args.playerId))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_freeze', xPlayer.getName(), xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_freeze'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("unfreeze", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    FreezeEntityPosition(xTarget.getPed(), false)
    xPlayer.sendNotification(Translate('admin_unfreeze', xTarget.getName(), args.playerId))
    
    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_unfreeze', xPlayer.getName(), xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_unfreeze'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("setgroup", {"admin"}, function(source, args)   
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end
    
    if not Freework.DoesGroupExist(args.group) then
        if source == 0 then
            SendConsoleMessage(Translate('invalid_group'))
        else
            xPlayer.sendNotification(Translate('invalid_group'))
        end
        return
    end

    local groupLabel <const> = Freework.GetGroupLabel(args.group)
    xTarget.setGroup(args.group)
    xTarget.sendNotification(Translate('group_changed', groupLabel))

    if source == 0 then
        SendConsoleMessage(Translate('console_set_group', xTarget.getName(), args.playerId, groupLabel))
    else
        xPlayer.sendNotification(Translate('admin_set_group', xTarget.getName(), args.playerId, groupLabel))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_setgroup', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier(), groupLabel))
    end
end, true, {
    help = Translate('command_help_setgroup'),
    params = {
        { name = "playerId",    help = Translate('command_help_param_player'),      type = 'player' },
        { name = "group",       help = Translate('command_help_param_groupname'),   type = 'string' },
    }
})

Freework.RegisterCommand("car", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local coords <const> = xPlayer.getCoords()
    Freework.CreateVehicle(args.model, coords.x, coords.y, coords.z, coords.w, function(entityId)
        SetPedIntoVehicle(xPlayer.getPed(), entityId, -1)
    end)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_car', xPlayer.getName(), xPlayer.getIdentifier(), args.model))
    end
end, false, {
    help = Translate('command_help_car'),
    params = {
        { name = "model", help = Translate('command_help_param_vehiclename'), type = 'string' }
    }
})

Freework.RegisterCommand("tp", {'moderator', 'admin'}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    SetEntityCoords(xPlayer.getPed(), args.x+0.0, args.y+0.0, args.z+0.0)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_tp', xPlayer.getName(), xPlayer.getIdentifier(), args.x+0.0, args.y+0.0, args.z+0.0))
    end
end, false, {
    help = Translate('command_help_tp'),
    params = {
        { name = "x", help = Translate('command_help_param_x'), type = 'number' },
        { name = "y", help = Translate('command_help_param_y'), type = 'number' },
        { name = "z", help = Translate('command_help_param_z'), type = 'number' }
    }
})

Freework.RegisterCommand({"fix", "repair"}, {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    local vehicle = GetVehiclePedIsIn(xTarget.getPed(), false)
    if vehicle == 0 or GetPedInVehicleSeat(vehicle, -1) ~= xTarget.getPed() then
        if source == 0 then
            SendConsoleMessage(Translate('error_player_not_in_vehicle'))
        else
            xPlayer.sendNotification(Translate('error_player_not_in_vehicle'))
        end
        return
    end

    TriggerClientEvent('freework:repairVehicle', NetworkGetEntityOwner(vehicle), NetworkGetNetworkIdFromEntity(vehicle))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_repair', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end

    if source == 0 then
        SendConsoleMessage(Translate('console_repair', xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_repair', xTarget.getName(), args.playerId))
    end
end, true, {
    help = Translate('command_help_repair'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand({"wash", "clean"}, {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    local vehicle = GetVehiclePedIsIn(xTarget.getPed(), false)
    if vehicle == 0 or GetPedInVehicleSeat(vehicle, -1) ~= xTarget.getPed() then
        if source == 0 then
            SendConsoleMessage(Translate('error_player_not_in_vehicle'))
        else
            xPlayer.sendNotification(Translate('error_player_not_in_vehicle'))
        end
        return
    end

    SetVehicleDirtLevel(vehicle, 0.0)

    if source == 0 then
        SendConsoleMessage(Translate('console_wash', xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_wash', xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_wash', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_wash'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand({"delcar", "deletecar"}, {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local coords <const> = xPlayer.getCoords()
    local radius <const> = args.radius + 0.0
    local entities <const> = Freework.GetEntitiesInRadius(coords.x, coords.y, coords.z, radius, 2, true)
    local count = 0

    if type(entities) == 'table' and next(entities) then
        for i = 1, #entities do
            local entityId <const> = entities[i]
            if DoesEntityExist(entityId) then
                DeleteEntity(entityId)
                count += 1
            end
        end
    end

    xPlayer.sendNotification(Translate('admin_delcar', count, radius))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_delcar', xPlayer.getName(), xPlayer.getIdentifier(), count, radius))
    end
end, false, {
    help = Translate('command_help_delcar'),
    params = {
        { name = "radius", help = Translate('command_help_param_radius'), type = 'number' }
    }
})

Freework.RegisterCommand("heal", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if source ~= 0 and (type(xPlayer) ~= 'table' or not next(xPlayer)) then return end

    local xTarget <const> = Freework.GetPlayerFromId(args.playerId)
    if type(xTarget) ~= 'table' or not next(xTarget) then return end

    TriggerClientEvent('freework:healPlayer', args.playerId)

    if source == 0 then 
        SendConsoleMessage(Translate('console_heal', xTarget.getName(), args.playerId))
    else
        xPlayer.sendNotification(Translate('admin_heal', xTarget.getName(), args.playerId))
    end

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_heal', source == 0 and "Console" or xPlayer.getName(), source == 0 and "0" or xPlayer.getIdentifier(), xTarget.getName(), xTarget.getIdentifier()))
    end
end, true, {
    help = Translate('command_help_heal'),
    params = {
        { name = "playerId", help = Translate('command_help_param_player'), type = 'player' }
    }
})

Freework.RegisterCommand("noclip", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    TriggerClientEvent('freework:toggleNoclip', source)

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_noclip', xPlayer.getName(), xPlayer.getIdentifier()))
    end
end, false, {
    help = Translate('command_help_noclip')
})

Freework.RegisterCommand("weather", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local weatherName <const> = string.lower(args.weather)
    local weatherLabel <const> = Config.weathers[weatherName]
    
    if not weatherLabel then
        xPlayer.sendNotification(Translate('invalid_weather'))
        return
    end

    TriggerClientEvent('freework:setWeather', -1, weatherName)
    xPlayer.sendNotification(Translate('admin_weather', weatherLabel))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_weather', xPlayer.getName(), xPlayer.getIdentifier(), weatherLabel))
    end
end, false, {
    help = Translate('command_help_weather'),
    params = {
        { name = "weather", help = Translate('command_help_param_name'), type = 'string' }
    }
})

Freework.RegisterCommand("time", {"moderator", "admin"}, function(source, args)
    local xPlayer <const> = Freework.GetPlayerFromId(source)
    if type(xPlayer) ~= 'table' or not next(xPlayer) then return end

    local hour <const> = args.hour
    if math.type(hour) ~= 'integer' then
        xPlayer.sendNotification(Translate('invalid_format'))
        return
    end
    
    if hour > 23 or hour < 0 then
        xPlayer.sendNotification(Translate('invalid_time'))
        return
    end

    TriggerClientEvent('freework:setTime', -1, hour)
    xPlayer.sendNotification(Translate('admin_time', hour))

    if Config.logs.enabled then
        Freework.SendDiscordMessage(Config.logs.webhookCommand, Translate('webhook_title_command'), Translate('webhook_message_time', xPlayer.getName(), xPlayer.getIdentifier(), hour))
    end
end, false, {
    help = Translate('command_help_time'),
    params = {
        { name = "hour", help = Translate('command_help_param_hour'), type = 'number' }
    }
})