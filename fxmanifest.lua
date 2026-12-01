fx_version "cerulean"
game "gta5"
lua54 "yes"

name "piercer_errorwatch"
author "PIERCER"
version "1.1.0"
description "Server & client error/warning collector with live NUI and local web dashboard (ESX, QBCore, Qbox, vRP, Creative)"

ui_page "web/index.html"

shared_scripts {
    "@framezero_bridge/import.lua",
    "config/general.lua",
    "shared/parser.lua",
}

client_scripts {
    "client/main.lua",
}

server_scripts {
    "config/server.lua",
    "server/i18n.lua",
    "server/utils.lua",
    "server/framework.lua",
    "server/store.lua",
    "server/collector.lua",
    "server/injector.lua",
    "server/actions.lua",
    "server/api.lua",
    "server/ingame.lua",
}

files {
    "web/index.html",
    "locales/*.json",
    -- Opcional: client_script '@piercer_errorwatch/shim.lua' nos resources monitorados
    "shim.lua",
}

dependencies {
    "/onesync",
    "framezero_bridge",
}

escrow_ignore {
    "config/*.lua",
    "locales/*.json",
    "shim.lua",
    "tools/**/*",
    "data/**/*",
    "README.md",
    "README.pt-BR.md",
    "LICENSE.md",
}
