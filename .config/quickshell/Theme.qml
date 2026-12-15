pragma Singleton
import Quickshell
import QtQuick

Singleton {
    readonly property color rose: "#ebbcba"
    readonly property color purple: "#c4a7e7"
    readonly property color red: "#eb6f92"
    readonly property color burgundy: "#eb6f92"
    readonly property color yellow: "#f6c177"
    readonly property color green: "#31748f"
    readonly property color teal: "#9ccfd8"
    readonly property color textAlt: "#6e6a86"
    readonly property color text: "#ffffff"
    readonly property color background: "#191724"
    readonly property color backgroundShade: "#121118"
    readonly property color urgent: "#eb4d4b"

    readonly property string fontFamily: "Berkeley Mono"
    // Berkeley Mono has no Nerd Font glyphs; the fontconfig fallback is the
    // Mono variant, which squeezes icons into one cell. Use Propo for icons.
    readonly property string iconFont: "Iosevka NFP"
    readonly property int fontSize: 14

    // matches hyprland's window rounding
    readonly property int rounding: 8

    readonly property int barHeight: 32
    readonly property int barWidth: 1024;
    readonly property int spacing: 8
}
