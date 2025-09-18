Config = {}

-- Language
Config.locale = 'en'

-- Enable debug mode ?
Config.debug = false

-- Disable wanted level ?
Config.disableWantedLevel = true

-- Disable health recharge ?
Config.disableHealthRecharge = true

-- Spawns
Config.spawnPoints = {
    vector4(161.611816, -985.582458, 30.091934, 157.343109)
}

-- Noclip
Config.noclip = {
    initialSpeed = 0.5,
    speedUp = 1.5,
    speedDown = 0.1
}

-- Groups
Config.groups = {
    ['player'] = {
        label = Translate('group_player')
    },
    ['moderator'] = {
        label = Translate('group_moderator')
    },
    ['admin'] = {
        label = Translate('group_administrator')
    }
}

-- Vips
Config.vips = {
    ['bronze'] = {
        label = Translate('vip_bronze')
    },
    ['silver'] = {
        label = Translate('vip_silver')
    },
    ['gold'] = {
        label = Translate('vip_gold')
    }
}

-- Discord
Config.discord = {
    inviteLink = "https://discord.gg/freework",
    botName = 'Freework - Bot',
    serverName = 'Freework',
    iconUrl = '',
    color = 0xFFFFFF,
    dateFormat = '%d/%m/%Y %X'
}

-- Logs
Config.logs = {
    enabled = false,
    webhookCommand = '',
    webhookEvent = ''
}