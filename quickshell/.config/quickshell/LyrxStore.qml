pragma Singleton
// LyrX desativado (apenas MPRIS em uso via MediaStore.qml).
// Mantém as propriedades esperadas por LiveIsland.qml sem FileView nem polling.
import Quickshell
import QtQuick

Singleton {
    id: root
    readonly property bool connected: false
    readonly property string title: ""
    readonly property string artist: ""
    readonly property var lines: []
    readonly property bool synced: false
    readonly property bool playing: false
    readonly property bool fresh: false
    readonly property bool active: false
    readonly property real now: 0
    readonly property int index: -1
    readonly property string line: ""
    readonly property real progress: 0
}
