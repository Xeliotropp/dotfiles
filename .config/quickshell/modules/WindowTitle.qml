import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import ".."

// hyprland/window: "{class}|{title}" + rewrite rules; center pill hidden when empty
Rectangle {
    id: root
    property string cls: ""
    property string title: ""
    readonly property bool empty: cls === "" && title === ""

    readonly property var rewrite: [
        [/^(org\.mozilla\.)?firefox\|.*$/, "Firefox"],
        [/^(thunar)\|.*$/, "Thunar"],
        [/^(kitty)\|.*$/, "terminal"],
        [/^[^|]*\|(.*)$/, "$1"],
    ]

    function format(c, t) {
        const s = c + "|" + t;
        for (const [re, rep] of rewrite)
            if (re.test(s)) return s.replace(re, rep);
        return s;
    }

    implicitWidth: label.implicitWidth
    radius: 16
    color: empty ? "transparent" : Theme.background

    BarText {
        id: label
        anchors.centerIn: parent
        text: root.empty ? "" : root.format(root.cls, root.title)
    }

    Process {
        id: query
        command: ["hyprctl", "activewindow", "-j"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const w = JSON.parse(text);
                    root.cls = w.class ?? "";
                    root.title = w.title ?? "";
                } catch (e) { root.cls = ""; root.title = ""; }
            }
        }
    }

    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "activewindow") {
                const i = event.data.indexOf(",");
                root.cls = event.data.slice(0, i);
                root.title = event.data.slice(i + 1);
            } else if (event.name === "windowtitlev2" || event.name === "closewindow" || event.name === "workspacev2") {
                query.running = true;
            }
        }
    }
}
