import QtQuick
import QtQuick.Layouts
import ".."

// One waybar module. `pill` = the rounded @background box from style.css.
Rectangle {
    id: m
    property bool pill: false
    property int padding: pill ? 10 : 4
    property int margin: pill ? 0 : 4
    property string tooltip: ""
    property int tooltipFormat: Text.PlainText
    readonly property alias hovered: mouse.containsMouse
    default property alias content: row.data

    signal clicked(var mouse)
    signal wheel(var wheel)
    signal exited()

    Layout.fillHeight: true
    Layout.leftMargin: margin
    Layout.rightMargin: margin
    implicitWidth: row.implicitWidth + padding * 2
    color: pill ? Theme.background : "transparent"
    radius: pill ? 16 : 0

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: e => m.clicked(e)
        onWheel: e => m.wheel(e)
        onExited: m.exited()
    }

    Row {
        id: row
        anchors.centerIn: parent
        height: parent.height
    }

    Tooltip {
        target: m
        show: m.hovered
        text: m.tooltip
        textFormat: m.tooltipFormat
    }
}
