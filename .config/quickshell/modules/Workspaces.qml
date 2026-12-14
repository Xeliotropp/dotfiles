import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import ".."

RowLayout {
    id: ws
    property var monitor

    spacing: Theme.spacing

    Repeater {
    model: [...Hyprland.workspaces.values]
        .filter(w => w.id > 0)
        .sort((a, b) => a.id - b.id)

    Text {
        required property var modelData
        property bool isActive: Hyprland.focusedWorkspace?.id === modelData.id

        text: modelData.id
        color: isActive ? Theme.green : Theme.teal
        font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }

        MouseArea {
            anchors.fill: parent
            onClicked: Hyprland.dispatch("workspace " + modelData.id)
        }
    }
}
}
