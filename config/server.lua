--[[
    PIERCER ERRORWATCH - CONFIGURAÇÃO DO SERVIDOR / SERVER CONFIGURATION

    [PT] Carregado apenas no servidor (nunca enviado aos clientes). Permissões,
         limites de armazenamento, notificações e injetor do shim.lua.
    [EN] Server-only file (never sent to clients). Permissions, storage limits,
         admin notifications and shim.lua injector rules.
]]

Config = Config or {}

-- Comando in-game: /errorwatch. Qualquer regra abaixo libera o acesso:
-- In-game command: /errorwatch. Matching any rule below grants access:
Config.Permissions = {
    -- Grupos/permissões/jobs resolvidos via framezero_bridge / Resolved via framezero_bridge
    bridge      = { "admin", "Admin", "admin.acess", "superadmin", "owner" },
    -- ACE nativo (add_ace group.admin piercer_errorwatch.use allow) / Native FiveM ACE
    ace         = { "piercer_errorwatch.use" },
    -- Identificadores fixos (ex.: "license:abc123", "discord:123") / Fixed identifiers
    identifiers = {},
}

-- Máximo de entradas distintas salvas em data/errors.json / Max distinct entries in data/errors.json
Config.MaxEntries  = 500
-- Quantas entradas a NUI in-game recebe por consulta / Entries returned per NUI query
Config.IngameLimit = 150
-- Erros nos primeiros N segundos após subir são marcados como "boot" / Boot window (seconds)
Config.BootSeconds = 120
-- Reabre erro resolvido caso volte a ocorrer / Reopen resolved error if it happens again
Config.ReopenResolved = true

-- Aviso aos admins online quando surgem erros novos / Admin alerts for new errors
Config.Notify = {
    enabled         = true,
    cooldown        = 20,    -- segundos entre avisos / seconds between alerts
    includeWarnings = false,
}

-- Rate limit contra reports falsos de client / Rate limit for client reports
Config.Client = {
    maxPer10s = 30,
}

-- Injeção do shim.lua nos manifests de outros resources / shim.lua manifest injector
Config.Injector = {
    enabled         = true,
    allowFromWeb    = true,  -- desligue se expor o painel web na rede / disable if panel is exposed
    allowRestart    = false, -- opção de reiniciar o resource após aplicar / allow restarting target
    protected       = { "framezero_bridge", "oxmysql", "monitor", "sessionmanager", "mapmanager", "spawnmanager", "chat", "hardcap" },
    protectedGroups = { "system", "cfx-default" },
}

-- Intervalo de gravação em disco (ms) / Disk flush interval (ms)
Config.SaveIntervalMs = 2000
