// Papel de parede atual (Noctalia com fallback para hypr-wall)
pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: wall
    property string path: ""
    property int version: 0
    readonly property url source: path === "" ? "" : "file://" + encodeURI(path) + "?v=" + version

    function applyPath(p) {
        const clean = (p || "").trim();
        if (clean !== "" && clean !== wall.path) {
            wall.path = clean;
            wall.version++;
        }
    }

    FileView {
        id: noctaliaWall
        path: Quickshell.env("HOME") + "/.local/state/noctalia/settings.toml"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: {
            const m = text().match(/^\s*path\s*=\s*"([^"]+\.(?:png|jpe?g|webp|avif|jxl|bmp))"/im);
            if (m && m[1]) wall.applyPath(m[1]);
        }
    }

    FileView {
        id: hyprWall
        path: Quickshell.env("HOME") + "/.local/share/hypr-wall/current"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: {
            if (wall.path === "") wall.applyPath(text());
        }
    }
}
