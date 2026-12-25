-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    -- Dynamic Island (Quickshell) primeiro para assumir org.freedesktop.Notifications no D-Bus
    -- Para travar em um monitor específico sem editar este arquivo, defina QS_MONITOR em config/local.lua
    local qs_cmd = "env QS_LAYER_GLASS=1 "
    if QS_MONITOR and QS_MONITOR ~= "" then
        qs_cmd = qs_cmd .. "QS_MONITOR=" .. QS_MONITOR .. " "
    end
    hl.exec_cmd(qs_cmd .. "qs")
    -- Noctalia (com notification.enable_daemon = false no config.toml)
    hl.exec_cmd("noctalia")
    hl.exec_cmd("xhost +SI:localuser:root")
    hl.exec_cmd("fcitx5 -d")
end)
