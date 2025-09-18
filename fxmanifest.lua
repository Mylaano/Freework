fx_version 'cerulean'
games { 'gta5' }
lua54 'yes'

author 'Mylano <mylano354@gmail.com>'
description 'Freework - A framework designed for freeroam servers'
version '1.0.0'

client_scripts {
    'client/modules/*.lua',
    'client/functions.lua',
    'client/events.lua',
    'client/threads.lua',
}

exports {
    'GetSharedObject'
}

shared_scripts {
    'shared/main.lua',
    'shared/modules/*.lua',
    'locales/*.lua',
    'shared/config.lua',
    'shared/config.weapons.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/modules/*.lua',
    'server/*.lua',
}

server_exports {
    'GetSharedObject'
}

dependencies {
    'oxmysql'
}