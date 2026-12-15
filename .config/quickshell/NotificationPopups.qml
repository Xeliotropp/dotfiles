import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import QtQuick
import "modules"

// Toasts in the top-right corner of the focused monitor.
PanelWindow {
    id: win
    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
    visible: Notifs.popups.length > 0 && !Notifs.centerOpen

    anchors { top: true; right: true }
    margins { top: 4; right: 4 }  // matches hyprland gaps_out
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "quickshell-notifications"

    implicitWidth: 380
    implicitHeight: Math.max(1, column.implicitHeight)
    color: "transparent"

    Column {
        id: column
        width: parent.width
        spacing: 8

        Repeater {
            model: ScriptModel { values: Notifs.popups.slice(0, 5) }

            NotificationCard {
                id: toast
                required property var modelData
                readonly property var n: modelData

                width: column.width
                color: Theme.background
                summary: n.summary
                body: n.body
                appName: n.appName
                icon: Notifs.iconFor(n)
                urgency: n.urgency

                // left-click: default action (if any) then close; × just closes
                onClicked: {
                    const def = n.actions.find(a => a.identifier === "default");
                    if (def) def.invoke(); else n.dismiss();
                }
                onCloseClicked: n.dismiss()

                Timer {
                    // expireTimeout is in seconds; <= 0 means "server default"
                    interval: toast.n.expireTimeout > 0 ? Math.min(toast.n.expireTimeout * 1000, 30000) : 5000
                    running: toast.n.urgency !== NotificationUrgency.Critical && !toast.hovered
                    onTriggered: toast.n.expire()
                }

                readonly property bool hovered: hoverWatch.hovered
                HoverHandler { id: hoverWatch }
            }
        }
    }
}
