import Quickshell
import QtQuick
import ".."

// custom/power-menu
Module {
    color: Theme.background
    tooltip: "Power Menu"
    onClicked: Quickshell.execDetached(["wlogout"])

    BarText { text: " ⏻ "; color: Theme.red }
}
