import QtQuick
import ".."

Text {
    color: Theme.text
    font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
    verticalAlignment: Text.AlignVCenter
    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
}
