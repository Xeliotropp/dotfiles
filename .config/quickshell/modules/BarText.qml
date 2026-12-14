import QtQuick
import ".."

Text {
    property bool icon: false   // render with Theme.iconFont
    color: Theme.text
    font { family: icon ? Theme.iconFont : Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
    verticalAlignment: Text.AlignVCenter
    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
}
