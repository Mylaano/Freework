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

Config.weathers = {
    ['clear'] = Translate('weather_clear'),
    ['extrasunny'] = Translate('weather_extrasunny'),
    ['clouds'] = Translate('weather_clouds'),
    ['overcast'] = Translate('weather_overcast'),
    ['rain'] = Translate('weather_rain'),
    ['clearing'] = Translate('weather_clearing'),
    ['thunder'] = Translate('weather_thunder'),
    ['smog'] = Translate('weather_smog'),
    ['foggy'] = Translate('weather_foggy'),
    ['xmas'] = Translate('weather_xmas'),
    ['snow'] = Translate('weather_snow'),
    ['snowlight'] = Translate('weather_snowlight'),
    ['blizzard'] = Translate('weather_blizzard'),
    ['halloween'] = Translate('weather_halloween'),
    ['neutral'] = Translate('weather_neutral'),
    ['rain_halloween'] = Translate('weather_rain_halloween'),
    ['snow_halloween'] = Translate('weather_snow_halloween'),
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