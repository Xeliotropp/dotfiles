pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

// Notification daemon (replaces dunst). Owns org.freedesktop.Notifications.
//   history : newest-first plain-data copies, shown in the clock's notification center
//   popups  : live Notification objects currently shown as toasts
Singleton {
    id: root

    property var history: []
    property var popups: []
    property int unread: 0
    property bool centerOpen: false
    property bool dnd: false
    readonly property int maxHistory: 50

    onCenterOpenChanged: if (centerOpen) unread = 0

    function iconFor(n) {
        if (n.image) return n.image;
        const i = n.appIcon ?? "";
        if (i === "") return "";
        if (i.startsWith("/")) return "file://" + i;
        if (i.includes("://")) return i;
        return Quickshell.iconPath(i, true);
    }

    function remove(entry) {
        history = history.filter(h => h !== entry);
    }

    function clear() {
        history = [];
        unread = 0;
    }

    NotificationServer {
        keepOnReload: false
        bodySupported: true
        bodyMarkupSupported: true
        bodyHyperlinksSupported: true
        actionsSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => {
            n.tracked = true;

            if (!n.transient) {
                root.history = [{
                    summary: n.summary,
                    body: n.body,
                    appName: n.appName,
                    icon: root.iconFor(n),
                    urgency: n.urgency,
                    time: new Date()
                }, ...root.history].slice(0, root.maxHistory);
                if (!root.centerOpen) root.unread++;
            }

            if (!root.dnd || n.urgency === NotificationUrgency.Critical)
                root.popups = [n, ...root.popups];

            n.closed.connect(() => root.popups = root.popups.filter(p => p !== n));
        }
    }
}
