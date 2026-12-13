import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import ".."

Module {
    id: root
    pill: true
    visible: SystemTray.items.values.length > 0

    Row {
        anchors.verticalCenter: parent.verticalCenter
        spacing: 10

        Repeater {
            model: SystemTray.items

            Item {
                id: entry
                required property var modelData
                width: 16
                height: 16
                anchors.verticalCenter: parent.verticalCenter

                IconImage {
                    anchors.fill: parent
                    source: entry.modelData.icon
                    implicitSize: 16
                }

                MouseArea {
                    id: mouse
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                    onClicked: e => {
                        const item = entry.modelData;
                        if (e.button === Qt.MiddleButton) item.secondaryActivate();
                        else if (e.button === Qt.RightButton || item.onlyMenu) {
                            if (item.hasMenu) menu.open();
                        } else item.activate();
                    }
                    onWheel: e => entry.modelData.scroll(e.angleDelta.y, false)
                }

                QsMenuAnchor {
                    id: menu
                    menu: entry.modelData.menu
                    anchor.item: entry
                    anchor.rect.y: entry.height + 8
                }

                Tooltip {
                    target: entry
                    show: mouse.containsMouse
                    text: entry.modelData.tooltipTitle || entry.modelData.title
                }
            }
        }
    }
}
