import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

// Logout / power menu (replaces wlogout).
// Toggle: power button in the bar, or `qs ipc call session toggle`.
// Keys: ←/→ or h/l to move, Enter to confirm, letter shortcuts, Esc to close.
Scope {
    id: root

    readonly property var actions: [
        { label: "Logout",   icon: "", key: "e", color: Theme.teal,   run: () => Hyprland.dispatch("exit") },
        { label: "Suspend",  icon: "", key: "u", color: Theme.purple, run: () => Quickshell.execDetached(["systemctl", "suspend"]) },
        { label: "Reboot",   icon: "", key: "r", color: Theme.yellow, run: () => Quickshell.execDetached(["systemctl", "reboot"]) },
        { label: "Shutdown", icon: "", key: "s", color: Theme.red,    run: () => Quickshell.execDetached(["systemctl", "poweroff"]) }
    ]

    function trigger(i) {
        ShellState.sessionOpen = false;
        actions[i].run();
    }

    IpcHandler {
        target: "session"
        function toggle(): void { ShellState.sessionOpen = !ShellState.sessionOpen; }
        function open(): void { ShellState.sessionOpen = true; }
        function close(): void { ShellState.sessionOpen = false; }
    }

    LazyLoader {
        active: ShellState.sessionOpen

        PanelWindow {
            screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
            anchors { top: true; bottom: true; left: true; right: true }
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
            WlrLayershell.namespace: "quickshell-session"
            color: "#cc121118"

            // click on the backdrop closes
            MouseArea {
                anchors.fill: parent
                onClicked: ShellState.sessionOpen = false
            }

            Item {
                id: keys
                anchors.fill: parent
                focus: true
                property int selected: 0

                Keys.onPressed: e => {
                    const n = root.actions.length;
                    if (e.key === Qt.Key_Escape) ShellState.sessionOpen = false;
                    else if (e.key === Qt.Key_Left || e.key === Qt.Key_H || e.key === Qt.Key_Backtab)
                        selected = (selected + n - 1) % n;
                    else if (e.key === Qt.Key_Right || e.key === Qt.Key_L || e.key === Qt.Key_Tab)
                        selected = (selected + 1) % n;
                    else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter || e.key === Qt.Key_Space)
                        root.trigger(selected);
                    else {
                        const i = root.actions.findIndex(a => a.key === e.text.toLowerCase());
                        if (i >= 0) root.trigger(i);
                        else return;
                    }
                    e.accepted = true;
                }

                RowLayout {
                    anchors.centerIn: parent
                    spacing: 24

                    Repeater {
                        model: root.actions

                        Rectangle {
                            id: tile
                            required property var modelData
                            required property int index
                            readonly property bool current: keys.selected === index

                            Layout.preferredWidth: 160
                            Layout.preferredHeight: 180
                            radius: 16
                            color: current ? Theme.backgroundShade : Theme.background
                            border.width: current ? 2 : 1
                            border.color: current ? modelData.color : Theme.textAlt
                            scale: current ? 1.05 : 1
                            Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 12
                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    text: tile.modelData.icon
                                    color: tile.modelData.color
                                    font { family: Theme.iconFont; pixelSize: 56 }
                                }
                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    text: tile.modelData.label
                                    color: Theme.text
                                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize + 2; bold: true }
                                }
                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    text: "[" + tile.modelData.key + "]"
                                    color: Theme.textAlt
                                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 2 }
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: keys.selected = tile.index
                                onClicked: root.trigger(tile.index)
                            }
                        }
                    }
                }
            }
        }
    }
}
