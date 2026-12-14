pragma Singleton
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick

// Shared UI state that bar modules and top-level windows both need.
Singleton {
    id: root
    property bool sessionOpen: false

    signal toggleNotifications(string screenName)

    IpcHandler {
        target: "notifications"
        function toggle(): void { root.toggleNotifications(Hyprland.focusedMonitor?.name ?? ""); }
    }
}
