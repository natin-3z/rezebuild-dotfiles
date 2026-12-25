-- CachyOS Hyprland Configuration

require("config.animations")
require("config.colors")
require("config.decorations")
require("config.variables")
pcall(require, "config.local") -- overrides locais da máquina (fora do Git)
require("config.autostart")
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
                refraction = 38,
                bevel = 44,
                edge_band = 0.45,
                magnify = 0.035,
                dispersion = 0.16,
                clarity = 0.52,
                edge_clarity = 0.85,
                rim = 0.65,
                fresnel = 0.06,
                reflection = 0.24,
                caustic = 0.14,
                saturation = 1.22,
                layer_glass = true,
                layer_blur = 0.22,
                layer_magnify = 0.02,
                layer_rim = 0.65,
                layer_fresnel = 0.06,
                layer_caustic = 0.12,
                layer_saturation = 1.22,
                layer_namespace = "(quickshell-glass.*|noctalia-(bar-.+|dock|panel|attached-panel|osd|window-switcher))",
            },
        },
    })
end
