-- Monitor wiki: https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Padrão portável: detecta qualquer monitor automaticamente no modo preferido.
-- Para layout multi-monitor fixo sem alterar arquivos do Git, crie ~/.config/hypr/config/local.lua
-- (veja config/monitors.lua.example) definindo LOCAL_MONITORS = true e seus hl.monitor(...).

if not LOCAL_MONITORS then
    hl.monitor({
        output   = "",
        mode     = "preferred",
        position = "auto",
        scale    = "1",
    })
end
