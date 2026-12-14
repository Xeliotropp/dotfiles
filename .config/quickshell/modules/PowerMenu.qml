import Quickshell
import QtQuick
import ".."

Module {
    color: Theme.background
    tooltip: "Power Menu"
    onClicked: ShellState.sessionOpen = !ShellState.sessionOpen

    BarText { icon: true; text: "⏻"; color: Theme.red }
}
