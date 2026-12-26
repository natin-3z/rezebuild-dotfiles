-- Hyprland default apps

TERMINAL     = "kitty"
FILE_MANAGER = "dolphin"
BROWSER      = "brave"
EDITOR       = "gnome-text-editor --new-window"
CALCULATOR   = "gnome-calculator"

-- Monitors (opcional: descubra os nomes com `hyprctl monitors`, ex.: "DP-1", "eDP-1", "HDMI-A-1")
-- Para fixar monitores sem alterar arquivos rastreados pelo Git, sobrescreva estas variáveis em ~/.config/hypr/config/local.lua.
MONITOR1 = ""
MONITOR2 = ""
-- MONITOR3 = ""
PRIMARY_MONITOR = MONITOR1
QS_MONITOR = "" -- saída opcional para fixar a Dynamic Island (ex.: "DP-2")

-- Workspaces
NUM_WPM = 9 -- Number of workspaces bound to Super+1..9 (Max 10)
