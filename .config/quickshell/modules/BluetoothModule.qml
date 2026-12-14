import Quickshell
import Quickshell.Bluetooth
import Quickshell.Io
import QtQuick
import ".."

Module {
    id: root
    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property bool on: adapter?.enabled ?? false
    readonly property var connected: adapter ? adapter.devices.values.filter(d => d.connected) : []
    property string address: ""

    visible: adapter !== null
    tooltip: connected.length > 0
        ? connected.map(d => d.name + "\t" + (d.batteryAvailable ? Math.round(d.battery * 100) : "") + "%").join("\n")
        : (adapter?.name ?? "") + "\t" + address + "\n" + connected.length + " connected"

    // 󰂯 on, 󰂲 off/disabled, 󰂱 connected
    BarText {
        icon: true
        text: String.fromCodePoint(!root.on ? 0xF00B2 : root.connected.length > 0 ? 0xF00B1 : 0xF00AF)
    }

    onClicked: Quickshell.execDetached(["kitty", "-e", "bluetoothctl"])

    Process {
        command: ["bluetoothctl", "show"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const m = text.match(/Controller ([0-9A-Fa-f:]{17})/);
                if (m) root.address = m[1];
            }
        }
    }
}
