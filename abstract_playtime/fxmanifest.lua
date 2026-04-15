shared_script '@WaveShield/resource/include.lua'
shared_script '@WaveShield/resource/waveshield.js'

shared_script "@ReaperV4/imports/bypass.js"
shared_script "@ReaperV4/imports/bypass.lua"
shared_script "@ReaperV4/imports/bypass_s.lua"
shared_script "@ReaperV4/imports/bypass_c.lua"
lua54 "yes" -- needed for Reaper

fx_version   'cerulean'
use_experimental_fxv2_oal 'yes'
lua54        'yes'
game         'gta5'

name         'Abstract Playtime'
author       'Abstract'
version      '1.0'
description  'Simple Playtime Script For ESX and QB'


dependencies {
	'/server:7290',
	'/onesync',
	'ox_inventory',
	'ox_lib',
}

shared_scripts {
	'@es_extended/imports.lua',
	'@ox_lib/init.lua',
	'config/client.lua',
}

server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'modules/**/server.lua',
	'config/server.lua',
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'server/utils/.setupTests.js',
}

client_scripts {
	'modules/**/client.lua',
}

