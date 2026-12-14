import Quickshell
import QtQuick
import ".."

// clock: " {%a %d},  {%R}", calendar tooltip, scroll shifts month,
// click toggles the notification center
Module {
    id: root
    pill: true
    property date now: new Date()
    property int monthShift: 0


    tooltipFormat: Text.RichText
    tooltip: center.open ? "" : calendar(monthShift, now)
    onClicked: center.open = !center.open
    onWheel: e => monthShift += e.angleDelta.y > 0 ? 1 : -1
    onExited: monthShift = 0

    BarText { icon: true; text: "\uf073" }
    BarText { text: " " + Qt.formatDateTime(root.now, "ddd dd") + ", " }
    BarText { icon: true; text: "\uf017" }
    BarText { text: " " + Qt.formatDateTime(root.now, "HH:mm") }

    // notification bell: always shown, highlighted with a count when unread
    BarText {
        icon: true
        text: "  \uf0f3"
        color: Notifs.unread > 0 ? Theme.rose : Theme.textAlt
    }
    BarText {
        visible: Notifs.unread > 0
        text: " " + Notifs.unread
        color: Theme.rose
    }

    // `qs ipc call notifications toggle` opens it on the focused monitor
    Connections {
        target: ShellState
        function onToggleNotifications(screenName) {
            if (root.QsWindow.window?.screen?.name === screenName) center.open = !center.open;
        }
    }

    NotificationCenter {
        id: center
        target: root
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.now = new Date()
    }

    function pad(s, n) { s = String(s); while (s.length < n) s = " " + s; return s; }

    function calendar(shift, today) {
        const loc = Qt.locale();
        const d = new Date(today.getFullYear(), today.getMonth() + shift, 1);
        const y = d.getFullYear(), m = d.getMonth();
        const first = loc.firstDayOfWeek % 7;            // 0 = Sunday
        const days = new Date(y, m + 1, 0).getDate();
        const isThisMonth = y === today.getFullYear() && m === today.getMonth();

        const header = loc.standaloneMonthName(m) + " " + y;
        const left = Math.floor((20 - header.length) / 2);
        const lines = ["<b>" + " ".repeat(Math.max(0, left)) + header + "</b>"];

        const wd = [];
        for (let i = 0; i < 7; i++)
            wd.push(loc.dayName((first + i) % 7, Locale.ShortFormat).slice(0, 2));
        lines.push("<b>" + wd.join(" ") + "</b>");

        let cells = [];
        const offset = (new Date(y, m, 1).getDay() - first + 7) % 7;
        for (let i = 0; i < offset; i++) cells.push("  ");
        for (let day = 1; day <= days; day++) {
            const c = pad(day, 2);
            cells.push(isThisMonth && day === today.getDate() ? "<b><u>" + c + "</u></b>" : c);
            if (cells.length === 7) { lines.push(cells.join(" ")); cells = []; }
        }
        if (cells.length) lines.push(cells.join(" "));

        const big = "font-size:" + Math.round(Theme.fontSize * 1.2) + "px;";
        return "<div style='" + big + "'>" + y + " " + loc.standaloneMonthName(m) + "</div>"
             + "<pre style='font-family:monospace;" + big + "'>" + lines.join("\n") + "</pre>";
    }
}
