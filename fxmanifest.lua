fx_version 'cerulean'
game 'gta5'
author 'CriziiTV'
description 'LSPD Police ID Badge Display'
version '1.0.2'

ui_page 'html/index.html'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
server_script 'server/sv_scheduler.lua'
server_script 'server/module_helper.lua'
    'server/main.lua'
}

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/badge.png'
}

lua54 'yes'