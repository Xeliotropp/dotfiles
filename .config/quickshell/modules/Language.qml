import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import ".."

// hyprland/language: "󰌌 {short}", tooltip "{long}"
Module {
    id: root
    pill: true
    property string shortName: ""
    property string longName: ""
    tooltip: longName

    BarText { icon: true; text: String.fromCodePoint(0xF030C) }
    BarText { text: " " + root.shortName }

    Process {
        id: query
        command: ["hyprctl", "devices", "-j"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const kb = JSON.parse(text).keyboards.find(k => k.main);
                    if (!kb) return;
                    root.shortName = kb.layout.split(",")[kb.active_layout_index] ?? "";
                    root.longName = kb.active_keymap;
                } catch (e) {}
            }
        }
    }

    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "activelayout") query.running = true;
        }
    }
}
