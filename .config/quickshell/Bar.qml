import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "modules"

PanelWindow {
    id: bar
    required property var modelData
    screen: modelData
    readonly property var monitor: Hyprland.monitorFor(modelData)

    anchors { top: true;}
    implicitHeight: Theme.barHeight
    implicitWidth: Theme.barWidth
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        radius: 8
        topLeftRadius: 0
        topRightRadius: 0

        RowLayout {
            anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
            spacing: Theme.spacing
            Clock {}
        }

        RowLayout {
            anchors { centerIn: parent }
            spacing: Theme.spacing
            Workspaces { monitor: bar.monitor }
        }

        

        RowLayout {
            anchors { right: parent.right; top: parent.top; bottom: parent.bottom }
            spacing: Theme.spacing
            Language {}
            BluetoothModule {}
            Battery {}
            Tray {}
            PowerMenu {}
        }
    }
}
