-- Monitor wiki: https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Padrão portável: detecta qualquer monitor automaticamente no modo preferido.
-- Para layout multi-monitor fixo, veja config/monitors.lua.example e descubra os nomes com `hyprctl monitors`.

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1",
})
