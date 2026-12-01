--[[
    PIERCER ERRORWATCH - CONFIGURAÇÃO GERAL / GENERAL CONFIGURATION

    [PT] Arquivo aberto (fora do Escrow). Idioma inicial, padrões de captura
         de erros/avisos e envio em lote do client. Nada sensível aqui.
    [EN] Open file (outside Escrow). Initial language, error/warning capture
         patterns and client batch sending. Nothing sensitive here.
]]

Config       = Config or {}
ConfigShared = ConfigShared or {}

-- Idioma padrão do console, avisos aos admins e NUI/painel web ("pt-br" ou "en")
-- Default language for server console, admin notices and NUI/web panel ("pt-br" or "en")
Config.Locale = "pt-br"

-- Captura também avisos (warning/deprecated), marcados como "warn"
-- Also capture warnings (warning/deprecated), tagged as "warn"
ConfigShared.captureWarnings = true

-- Linhas impressas em vermelho (^1) contam como erro, mesmo sem palavra-chave
-- Lines printed in red (^1) count as errors even without a keyword match
ConfigShared.redIsError = true

-- Janela (ms) para agrupar linhas do mesmo erro (stack trace) em uma única entrada
-- Window (ms) to group lines of the same error (stack trace) into a single entry
ConfigShared.groupWindowMs = 250
ConfigShared.maxLines      = 40

-- Padrões Lua (case-insensitive) para erros e avisos
-- Lua patterns (case-insensitive) for errors and warnings
ConfigShared.errorPatterns = {
    "script error", "error running", "error loading", "error parsing",
    "failed to", "couldn't", "could not", "attempt to", "unhandled",
    "exception", "sql error", "syntax error",
    "%f[%a]error%f[%A]",
}

ConfigShared.warnPatterns = {
    "%f[%a]warning%f[%A]", "%f[%a]warn%f[%A]", "deprecated",
}

-- Linhas ignoradas (ruído conhecido) / Ignored lines (known noise)
ConfigShared.ignore = {
    "thread hitch warning",     -- assunto do piercer_hitchhunter
    "%[errorwatch%]",           -- logs deste proprio resource
    "no errors", "0 errors", "errors: 0",
}

-- Envio em lote dos erros de client (shim.lua / export Report)
-- Client-side error batching (shim.lua / Report export)
ConfigShared.client = {
    enabled     = true,
    flushMs     = 2000, -- agrupa e envia ao servidor a cada N ms / batch interval (ms)
    maxPerBatch = 10,   -- máximo de erros distintos por envio / max distinct errors per batch
}
