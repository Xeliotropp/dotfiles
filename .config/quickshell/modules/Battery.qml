import Quickshell.Io
import QtQuick
import ".."

// battery: reads /sys/class/power_supply/BAT* like waybar
Module {
    id: root
    pill: true
    property int capacity: 0
    property string status: ""        // charging | discharging | plugged | full
    property string time: ""
    property bool alt: false
    readonly property var icons: ["", "", "", "", ""]
    readonly property string icon: icons[Math.min(Math.floor(capacity / 20), 4)]

    tooltip: time
    onClicked: alt = !alt

    BarText {
        icon: true
        font.pixelSize: 17   // <span size="13000"> = 13pt
        text: (root.alt || ["charging", "plugged", "full"].indexOf(root.status) < 0 ? root.icon
             : root.status === "full" ? "" : "") + " "
    }
    BarText {
        text: root.alt ? " " + root.time
            : ["charging", "plugged", "full"].indexOf(root.status) >= 0 ? root.capacity + "%"
            : " " + root.capacity + "%"
    }

    Process {
        id: read
        command: ["sh", "-c", "b=$(ls -d /sys/class/power_supply/BAT* | head -n1); cd \"$b\" && cat status capacity energy_now energy_full power_now 2>/dev/null"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const [st, cap, now, full, power] = text.trim().split("\n");
                root.capacity = parseInt(cap) || 0;
                let s = (st ?? "").toLowerCase();
                if (s === "not charging") s = "plugged";
                if (root.capacity >= 100 && s !== "discharging") s = "full";
                root.status = s;

                const p = parseFloat(power);
                let hours = 0;
                if (p > 0 && s === "discharging") hours = parseFloat(now) / p;
                else if (p > 0 && s === "charging") hours = (parseFloat(full) - parseFloat(now)) / p;
                if (hours > 0) {
                    const h = Math.floor(hours), mins = Math.round((hours - h) * 60);
                    root.time = h + " h " + mins + " min";
                } else root.time = "";
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: read.running = true
    }
}
