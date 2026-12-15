import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import ".."

// Notification center: top-right panel with the 3 most recent notifications.
// Toggled with `qs ipc call notifications toggle` (opens on the focused monitor).
PanelWindow {
    id: center
    property int shown: 3
    property bool open: false
    onOpenChanged: Notifs.centerOpen = open

    Connections {
        target: ShellState
        function onToggleNotifications(screenName) {
            if (!center.open)
                center.screen = Quickshell.screens.find(s => s.name === screenName) ?? Quickshell.screens[0];
            center.open = !center.open;
        }
    }

    anchors { top: true; right: true }
    margins { top: 4; right: 4 }  // matches hyprland gaps_out
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "quickshell-notification-center"
    implicitWidth: 400
    implicitHeight: content.implicitHeight + 24
    color: "transparent"
    visible: open

    // auto-hide after 3s; paused while the mouse is over the panel
    Timer {
        interval: 3000
        running: center.open && !panelHover.hovered
        onTriggered: center.open = false
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        border.color: Theme.textAlt
        border.width: 1
        radius: Theme.rounding

        HoverHandler { id: panelHover }

        ColumnLayout {
            id: content
            anchors { left: parent.left; right: parent.right; top: parent.top; margins: 12 }
            spacing: 8

            RowLayout {
                Layout.fillWidth: true
                Text {
                    Layout.fillWidth: true
                    text: "Notifications"
                    color: Theme.text
                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize + 2; bold: true }
                }
                HeaderButton {
                    icon: Notifs.dnd ? "\uf1f6" : "\uf0f3"
                    text: " DND"
                    active: Notifs.dnd
                    onClicked: Notifs.dnd = !Notifs.dnd
                }
                HeaderButton {
                    text: "Clear"
                    visible: Notifs.history.length > 0
                    onClicked: Notifs.clear()
                }
            }

            Repeater {
                model: ScriptModel { values: Notifs.history.slice(0, center.shown) }

                NotificationCard {
                    required property var modelData
                    Layout.fillWidth: true
                    summary: modelData.summary
                    body: modelData.body
                    appName: modelData.appName
                    icon: modelData.icon
                    urgency: modelData.urgency
                    time: modelData.time
                    onCloseClicked: Notifs.remove(modelData)
                }
            }

            Text {
                Layout.fillWidth: true
                Layout.topMargin: 8
                Layout.bottomMargin: 8
                visible: Notifs.history.length === 0
                horizontalAlignment: Text.AlignHCenter
                text: "No notifications"
                color: Theme.textAlt
                font { family: Theme.fontFamily; pixelSize: Theme.fontSize }
            }

            Text {
                Layout.fillWidth: true
                visible: Notifs.history.length > center.shown
                horizontalAlignment: Text.AlignHCenter
                text: "+" + (Notifs.history.length - center.shown) + " older"
                color: Theme.textAlt
                font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 2 }
            }
        }
    }

    component HeaderButton: Rectangle {
        id: btn
        property alias text: label.text
        property string icon: ""
        property bool active: false
        signal clicked()

        implicitWidth: content.implicitWidth + 16
        implicitHeight: content.implicitHeight + 6
        radius: 6
        color: active ? Theme.purple : (area.containsMouse ? Theme.backgroundShade : "transparent")
        border.width: 1
        border.color: Theme.textAlt

        Row {
            id: content
            anchors.centerIn: parent
            Text {
                visible: btn.icon !== ""
                anchors.verticalCenter: parent.verticalCenter
                text: btn.icon
                color: label.color
                font { family: Theme.iconFont; pixelSize: Theme.fontSize - 2 }
            }
            Text {
                id: label
                anchors.verticalCenter: parent.verticalCenter
                color: btn.active ? Theme.background : Theme.text
                font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 2; bold: true }
            }
        }
        MouseArea {
            id: area
            anchors.fill: parent
            hoverEnabled: true
            onClicked: btn.clicked()
        }
    }
}
