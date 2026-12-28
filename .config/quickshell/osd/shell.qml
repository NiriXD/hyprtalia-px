import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick

ShellRoot {
    PanelWindow {
        id: win
        anchors { bottom: true }
        margins { bottom: 48 }
        implicitWidth: 274
        implicitHeight: 52
        color: "transparent"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.exclusionMode: ExclusionMode.Ignore

        property string mode: Quickshell.env("OSD_MODE") || "vol"
        property real level: 0.75
        property bool muted: false

        Process {
            id: readProc
            command: ["sh", "-c", "if [ \"$OSD_MODE\" = \"brt\" ]; then cur=$(cat /sys/class/backlight/*/brightness 2>/dev/null | head -n1); max=$(cat /sys/class/backlight/*/max_brightness 2>/dev/null | head -n1); [ -n \"$cur\" ] && [ -n \"$max\" ] && echo $((cur * 100 / max)) || echo 80; else wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || echo \"Volume: 0.75\"; fi"]
            running: true
            stdout: SplitParser {
                onRead: data => {
                    var t = data.trim()
                    if (win.mode === "brt") {
                        var b = parseInt(t)
                        if (!isNaN(b)) win.level = Math.max(0.0, Math.min(1.0, b / 100.0))
                    } else {
                        win.muted = t.indexOf("MUTED") !== -1
                        var m = t.match(/([0-9.]+)/)
                        if (m) win.level = Math.min(1.0, parseFloat(m[1]))
                    }
                }
            }
        }

        Timer { interval: 1400; running: true; onTriggered: Qt.quit() }

        Rectangle { x: 4; y: 4; width: 270; height: 48; color: "#15161e" }

        Rectangle {
            x: 0; y: 0; width: 270; height: 48
            color: "#f51a1b26"
            border.width: 2
            border.color: win.muted ? "#f7768e" : (win.mode === "brt" ? "#e0af68" : "#7aa2f7")

            Row {
                anchors.fill: parent; anchors.margins: 12; spacing: 10
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: win.mode === "brt" ? "\uf185" : (win.muted ? "\uf026" : "\uf028")
                    color: win.muted ? "#f7768e" : (win.mode === "brt" ? "#e0af68" : "#7aa2f7")
                    font.family: "MapleMono NF"; font.pixelSize: 15
                }
                Row {
                    anchors.verticalCenter: parent.verticalCenter; spacing: 3
                    Repeater {
                        model: 20
                        Rectangle {
                            width: 6; height: 14
                            property bool active: (index / 20.0) < win.level
                            color: !active ? "#24283b" : (win.muted ? "#f7768e" : (win.mode === "brt" ? "#e0af68" : "#7aa2f7"))
                        }
                    }
                }
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: win.muted ? "MUTE" : (Math.round(win.level * 100) + "%")
                    color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 11
                }
            }
        }
    }
}
