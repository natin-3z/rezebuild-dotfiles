-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
require("config.colors")
require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.workspaces")

-- Plugin hypr-liquid-glass (permanente, caminho absoluto)
local function plugin_loaded(name)
    for _, p in ipairs(hl.get_loaded_plugins()) do
        if p.name == name then return true end
    end
    return false
end

local glass_so = (os.getenv("HOME") or "") .. "/src/hypr-liquid-glass/liquid-glass.so"
local glass_f = io.open(glass_so, "r")
if glass_f then
    glass_f:close()
    hl.plugin.load(glass_so)
end

if plugin_loaded("liquid-glass") then
    hl.config({
        plugin = {
            liquid_glass = {
                refraction = 32,
                edge_clarity = 0.6,
                layer_glass = true,
                layer_namespace = "(quickshell-glass.*|noctalia-(bar-.+|dock|panel|attached-panel|osd|window-switcher))",
            },
        },
    })
end
