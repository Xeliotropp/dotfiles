import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications
import ".."

// One notification: icon, app name + time, summary, body. Used by toasts and the center.
Rectangle {
    id: card
    property string summary: ""
    property string body: ""
    property string appName: ""
    property string icon: ""
    property int urgency: NotificationUrgency.Normal
    property var time: null
    property bool closable: true

    signal clicked()
    signal closeClicked()

    implicitHeight: layout.implicitHeight + 20
    radius: 8
    color: hover.containsMouse ? Qt.lighter(Theme.backgroundShade, 1.4) : Theme.backgroundShade
    border.width: 1
    border.color: urgency === NotificationUrgency.Critical ? Theme.red : Theme.textAlt

    MouseArea {
        id: hover
        anchors.fill: parent
        hoverEnabled: true
        onClicked: card.clicked()
    }

    RowLayout {
        id: layout
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 10 }
        spacing: 10

        Image {
            Layout.preferredWidth: 36
            Layout.preferredHeight: 36
            Layout.alignment: Qt.AlignTop
            source: card.icon
            sourceSize { width: 72; height: 72 }
            fillMode: Image.PreserveAspectFit
            visible: card.icon !== "" && status === Image.Ready
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            RowLayout {
                Layout.fillWidth: true
                Text {
                    Layout.fillWidth: true
                    text: card.appName
                    elide: Text.ElideRight
                    color: Theme.textAlt
                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 3; bold: true }
                }
                Text {
                    visible: card.time !== null
                    text: card.time ? Qt.formatDateTime(card.time, "HH:mm") : ""
                    color: Theme.textAlt
                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 3 }
                }
                Text {
                    visible: card.closable
                    text: "✕"
                    color: closeArea.containsMouse ? Theme.red : Theme.textAlt
                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 2; bold: true }
                    MouseArea {
                        id: closeArea
                        anchors.fill: parent
                        anchors.margins: -4
                        hoverEnabled: true
                        onClicked: card.closeClicked()
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                text: card.summary
                elide: Text.ElideRight
                color: card.urgency === NotificationUrgency.Critical ? Theme.red : Theme.rose
                font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
            }

            Text {
                Layout.fillWidth: true
                visible: card.body !== ""
                text: card.body
                textFormat: Text.StyledText
                wrapMode: Text.Wrap
                maximumLineCount: 4
                elide: Text.ElideRight
                color: Theme.text
                font { family: Theme.fontFamily; pixelSize: Theme.fontSize - 1 }
                onLinkActivated: link => Qt.openUrlExternally(link)
            }
        }
    }
}
