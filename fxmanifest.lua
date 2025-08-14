fx_version 'cerulean'
game 'gta5'

name 'zab_attachments'
version '1.0.0'
description 'Weapon Attachment Script using QBX Core and ox_lib'
author 'VentuZAB'

dependencies {
    'qbx_core',
    'ox_lib',
    'ox_inventory'
}

shared_scripts {
    '@ox_lib/init.lua',
    'shared.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

lua54 'yes'
use_experimental_fxv2_oal 'yes'
