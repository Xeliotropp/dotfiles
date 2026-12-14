import Quickshell
import QtQuick
import ".."

// GTK-style hover tooltip anchored under `target`.
PopupWindow {
    id: tip
    required property Item target
    property bool show: false
    property string text: ""
    property int textFormat: Text.PlainText

    anchor.item: target
    anchor.rect.x: (target.width - width) / 2
    anchor.rect.y: target.height + 6
    implicitWidth: label.implicitWidth + 16
    implicitHeight: label.implicitHeight + 12
    color: "transparent"
    visible: false

    Timer {
        id: delay
        interval: 500
        onTriggered: tip.visible = true
    }
    onTextChanged: if (text === "") { delay.stop(); visible = false; }
    onShowChanged: {
        if (show && text !== "") delay.restart();
        else { delay.stop(); visible = false; }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        border.color: Theme.textAlt
        border.width: 1
        radius: 6

        Text {
            id: label
            anchors.centerIn: parent
            text: tip.text
            textFormat: tip.textFormat
            color: Theme.text
            font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
        }
    }
}
