//@ pragma UseQApplication
// Своя оболочка для Hyprland на Quickshell (QML).
// Перезагружается сама при сохранении файлов. Запуск вручную: qs
import Quickshell
import QtQuick
import "glass"

ShellRoot {
    // Modo isolado: apenas Dynamic Island + Gather + Settings (sem substituir a barra do Noctalia).
    // Para ativar os demais módulos depois, basta descomentar abaixo.
    // Variants {
    //     model: Quickshell.screens
    //     Bar {}
    // }
    // Стиль всего стекла (жидкое / размытие) — из настроек в библиотеку glass.
    Binding { target: GlassStyle; property: "classicTarget"; value: Settings.glassStyle === "blur" ? 1 : 0 }
    Binding { target: GlassStyle; property: "classicBlur"; value: Settings.blurRadius }
    Binding { target: GlassStyle; property: "dark"; value: Theme.dark }
    Binding { target: GlassStyle; property: "accent"; value: Theme.accent }
    // Osd {}
    // Ilha dinâmica + onda: recriada automaticamente se o monitor desconectar/reconectar (DisplayPort/DPMS)
    readonly property string preferredMonitor: Quickshell.env("QS_MONITOR") || ""
    readonly property var targetScreen: (preferredMonitor ? Quickshell.screens.find(s => s.name === preferredMonitor) : null) ?? Quickshell.screens[0] ?? null
    Variants {
        model: targetScreen ? [targetScreen] : []
        Scope {
            required property var modelData
            Gather { id: gather; targetScreen: modelData }
            LiveIsland { gatherFx: gather; screen: modelData }
        }
    }
    // Приложение настроек (qs ipc call settings toggle)
    SettingsApp {}
    // Launcher {}
    // LyrX desativado (mantendo apenas MPRIS)
    // Component.onCompleted: void LyrxStore.connected
    // PowerMenu {}
}
