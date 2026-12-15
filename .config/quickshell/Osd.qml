import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

// Volume / brightness on-screen display (top of screen, under the bar) (replaces dunst/volume_brightness.sh).
// Driven from Hyprland keybinds:  qs ipc call osd <function>
Scope {
    id: root

    readonly property string volumeStep: "5%"
    readonly property string maxVolume: "1.0"
    readonly property string brightnessStep: "2%"

    // what the OSD currently shows
    property string icon: ""
    property real value: 0
    property bool muted: false
    property bool shown: false

    function show(icon, value, muted) {
        root.icon = icon;
        root.value = value;
        root.muted = muted;
        root.shown = true;
        hideTimer.restart();
    }

    // Runs `cmd`, then reports the device's state on stdout. wpctl/brightnessctl
    // apply changes synchronously, so the readback is always the new value.
    function run(kind, cmd) {
        const report = kind === "brightness"
            ? "brightnessctl -m"
            : "wpctl get-volume " + (kind === "mic" ? "@DEFAULT_AUDIO_SOURCE@" : "@DEFAULT_AUDIO_SINK@");
        proc.kind = kind;
        proc.command = ["sh", "-c", cmd + " >/dev/null; " + report];
        proc.running = true;
    }

    IpcHandler {
        target: "osd"

        function volumeUp(): void {
            root.run("volume", "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l " + root.maxVolume + " @DEFAULT_AUDIO_SINK@ " + root.volumeStep + "+");
        }
        function volumeDown(): void {
            root.run("volume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ " + root.volumeStep + "-");
        }
        function volumeMute(): void { root.run("volume", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"); }
        function micMute(): void { root.run("mic", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"); }
        function brightnessUp(): void { root.run("brightness", "brightnessctl set " + root.brightnessStep + "+"); }
        function brightnessDown(): void { root.run("brightness", "brightnessctl set " + root.brightnessStep + "-"); }
    }

    Process {
        id: proc
        property string kind: ""
        stdout: StdioCollector {
            onStreamFinished: {
                const out = text.trim();
                if (proc.kind === "brightness") {
                    // device,class,current,percent%,max
                    const f = out.split("\n").pop().split(",");
                    const cur = parseInt(f[2]), max = parseInt(f[4]);
                    if (max > 0) root.show("\uf185", cur / max, false);
                    return;
                }
                // "Volume: 0.45" or "Volume: 0.45 [MUTED]"
                const v = parseFloat(out.split(" ")[1]) || 0;
                const m = out.includes("[MUTED]");
                if (proc.kind === "mic")
                    root.show(m ? "\u{f036d}" : "\u{f036c}", v, m);
                else
                    root.show(m || v === 0 ? "\uf026" : v < 0.5 ? "\uf027" : "\uf028", v, m);
            }
        }
    }

    Timer {
        id: hideTimer
        interval: 1500
        onTriggered: root.shown = false
    }

    LazyLoader {
        active: root.shown

        PanelWindow {
            screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
            anchors { top: true; right: true }
            margins { top: 4; right: 4 }   // matches hyprland gaps_out
            exclusionMode: ExclusionMode.Normal   // sits just below the bar
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "quickshell-osd"
            implicitWidth: 320
            implicitHeight: 52
            color: "transparent"
            mask: Region {}   // click-through

            Rectangle {
                anchors.fill: parent
                radius: Theme.rounding
                color: Theme.background
                border.width: 1
                border.color: Theme.textAlt

                RowLayout {
                    anchors { fill: parent; leftMargin: 20; rightMargin: 20 }
                    spacing: 14

                    Text {
                        Layout.preferredWidth: 24
                        text: root.icon
                        color: root.muted ? Theme.textAlt : Theme.rose
                        font { family: Theme.iconFont; pixelSize: 20 }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 8
                        radius: 4
                        color: Theme.backgroundShade

                        Rectangle {
                            width: parent.width * Math.max(0, Math.min(1, root.value))
                            height: parent.height
                            radius: parent.radius
                            color: root.muted ? Theme.textAlt : Theme.rose
                            Behavior on width { NumberAnimation { duration: 80 } }
                        }
                    }

                    Text {
                        Layout.preferredWidth: 40
                        horizontalAlignment: Text.AlignRight
                        text: Math.round(root.value * 100) + "%"
                        color: Theme.text
                        font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
                    }
                }
            }
        }
    }
}
