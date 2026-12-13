import QtQuick
import ".."

// clock: " {%a %d},  {%R}", calendar tooltip, scroll shifts month
Module {
    id: root
    pill: true
    property date now: new Date()
    property int monthShift: 0


    tooltipFormat: Text.RichText
    tooltip: calendar(monthShift, now)
    onWheel: e => monthShift += e.angleDelta.y > 0 ? 1 : -1
    onExited: monthShift = 0

    BarText {
        verticalAlignment: Text.AlignVCenter
        text: " " + Qt.formatDateTime(root.now, "ddd dd") + ",  " + Qt.formatDateTime(root.now, "HH:mm")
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
