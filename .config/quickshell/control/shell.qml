import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick

ShellRoot {
    PanelWindow {
        id: win
        anchors { top: true; bottom: true; left: true; right: true }
        color: "transparent"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

        property bool wifiOn: true
        property bool btOn: false
        property bool muted: false
        property bool playing: false
        property real volLevel: 0.77
        property real brightLevel: 1.0
        property string trackTitle: "Not Playing"
        property string trackArtist: "MPD / rmpc"

        Process {
            id: initProc
            command: ["sh", "-c", "nmcli radio wifi 2>/dev/null || echo enabled; bluetoothctl show 2>/dev/null | grep -q \"Powered: yes\" && echo on || echo off; wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || echo \"Volume: 0.77\"; cur=$(cat /sys/class/backlight/*/brightness 2>/dev/null | head -n1); max=$(cat /sys/class/backlight/*/max_brightness 2>/dev/null | head -n1); [ -n \"$cur\" ] && [ -n \"$max\" ] && echo $((cur * 100 / max)) || echo 100; t=$(mpc current -f \"%title%\" 2>/dev/null); [ -n \"$t\" ] && echo \"$t\" || echo \"Not Playing\"; a=$(mpc current -f \"%artist%\" 2>/dev/null); [ -n \"$a\" ] && echo \"$a\" || echo \"MPD / rmpc\"; mpc status 2>/dev/null | grep -q \"\[playing\]\" && echo playing || echo paused"]
            running: true
            stdout: SplitParser {
                property int lineIdx: 0
                onRead: data => {
                    var t = data.trim()
                    if (lineIdx === 0) win.wifiOn = (t === "enabled")
                    else if (lineIdx === 1) win.btOn = (t === "on")
                    else if (lineIdx === 2) {
                        win.muted = t.indexOf("MUTED") !== -1
                        var m = t.match(/([0-9.]+)/)
                        if (m) win.volLevel = Math.min(1.0, parseFloat(m[1]))
                    } else if (lineIdx === 3 && !isNaN(parseInt(t))) {
                        win.brightLevel = Math.max(0.05, Math.min(1.0, parseInt(t) / 100.0))
                    } else if (lineIdx === 4 && t !== "") {
                        win.trackTitle = t
                    } else if (lineIdx === 5 && t !== "") {
                        win.trackArtist = t
                    } else if (lineIdx === 6) {
                        win.playing = (t === "playing")
                    }
                    lineIdx++
                }
            }
        }

        MouseArea { anchors.fill: parent; onClicked: Qt.quit() }

        Rectangle { anchors.top: parent.top; anchors.right: parent.right; anchors.topMargin: 10; anchors.rightMargin: 6; width: 324; height: 364; color: "#15161e" }

        Rectangle {
            anchors.top: parent.top; anchors.right: parent.right; anchors.topMargin: 6; anchors.rightMargin: 10
            width: 324; height: 364
            color: "#f51a1b26"
            border.width: 2; border.color: "#7aa2f7"
            focus: true
            Keys.onEscapePressed: Qt.quit()
            MouseArea { anchors.fill: parent }

            Column {
                anchors.fill: parent; anchors.margins: 12; spacing: 10

                Row {
                    width: parent.width; height: 108; spacing: 10

                    Rectangle {
                        width: (parent.width - 10) / 2; height: 108; color: "#24283b"
                        Column {
                            anchors.fill: parent; anchors.margins: 10; spacing: 10
                            Row {
                                width: parent.width; height: 39; spacing: 10
                                Rectangle {
                                    width: 34; height: 34; anchors.verticalCenter: parent.verticalCenter
                                    color: win.wifiOn ? "#7aa2f7" : "#16161e"
                                    Text { anchors.centerIn: parent; text: "\uf1eb"; color: win.wifiOn ? "#1a1b26" : "#565f89"; font.family: "MapleMono NF"; font.pixelSize: 15 }
                                }
                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    Text { text: "Wi-Fi"; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 11 }
                                    Text { text: win.wifiOn ? "Online" : "Off"; color: win.wifiOn ? "#7dcfff" : "#565f89"; font.family: "MapleMono NF"; font.pixelSize: 9 }
                                }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { win.wifiOn = !win.wifiOn; Quickshell.execDetached(["nmcli", "radio", "wifi", win.wifiOn ? "on" : "off"]) } }
                            }
                            Row {
                                width: parent.width; height: 39; spacing: 10
                                Rectangle {
                                    width: 34; height: 34; anchors.verticalCenter: parent.verticalCenter
                                    color: win.btOn ? "#bb9af7" : "#16161e"
                                    Text { anchors.centerIn: parent; text: "\uf293"; color: win.btOn ? "#1a1b26" : "#565f89"; font.family: "MapleMono NF"; font.pixelSize: 15 }
                                }
                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    Text { text: "Bluetooth"; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 11 }
                                    Text { text: win.btOn ? "On" : "Off"; color: win.btOn ? "#bb9af7" : "#565f89"; font.family: "MapleMono NF"; font.pixelSize: 9 }
                                }
                                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { win.btOn = !win.btOn; Quickshell.execDetached(["bluetoothctl", "power", win.btOn ? "on" : "off"]) } }
                            }
                        }
                    }

                    Rectangle {
                        width: (parent.width - 10) / 2; height: 108; color: "#24283b"
                        Column {
                            anchors.fill: parent; anchors.margins: 10; spacing: 8
                            Row {
                                width: parent.width; spacing: 8
                                Rectangle {
                                    width: 34; height: 34; color: "#16161e"
                                    Text { anchors.fill: parent; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: "\uf001"; color: "#bb9af7"; font.family: "MapleMono NF"; font.pixelSize: 15 }
                                }
                                Column {
                                    width: parent.width - 42; anchors.verticalCenter: parent.verticalCenter
                                    Text { width: parent.width; text: win.trackTitle; elide: Text.ElideRight; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                                    Text { width: parent.width; text: win.trackArtist; elide: Text.ElideRight; color: "#565f89"; font.family: "MapleMono NF"; font.pixelSize: 9 }
                                }
                            }
                            Rectangle { width: parent.width; height: 2; color: "#1a1b26" }
                            Row {
                                width: parent.width; height: 22
                                Text { width: parent.width / 3; height: 22; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: "\uf048"; color: "#a9b1d6"; font.family: "MapleMono NF"; font.pixelSize: 14; MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: Quickshell.execDetached(["mpc", "prev"]) } }
                                Text { width: parent.width / 3; height: 22; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: win.playing ? "\uf04c" : "\uf04b"; color: "#7dcfff"; font.family: "MapleMono NF"; font.pixelSize: 14; MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { win.playing = !win.playing; Quickshell.execDetached(["mpc", "toggle"]) } } }
                                Text { width: parent.width / 3; height: 22; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: "\uf051"; color: "#a9b1d6"; font.family: "MapleMono NF"; font.pixelSize: 14; MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: Quickshell.execDetached(["mpc", "next"]) } }
                            }
                        }
                    }
                }

                Row {
                    width: parent.width; height: 42; spacing: 10
                    Rectangle {
                        width: (parent.width - 10) / 2; height: 42; color: "#24283b"
                        Text { anchors.fill: parent; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: "\uf03e  Wallpapers"; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { Quickshell.execDetached(["quickshell", "-p", "/home/niri/.config/quickshell/wallpaper/shell.qml"]); Qt.quit() } }
                    }
                    Rectangle {
                        width: (parent.width - 10) / 2; height: 42; color: win.muted ? "#f7768e" : "#24283b"
                        Text { anchors.fill: parent; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: win.muted ? "\uf026  Muted" : "\uf028  Mute Audio"; color: win.muted ? "#1a1b26" : "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { win.muted = !win.muted; Quickshell.execDetached(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle"]) } }
                    }
                }

                Rectangle {
                    width: parent.width; height: 60; color: "#24283b"
                    Column {
                        anchors.fill: parent; anchors.margins: 10; spacing: 6
                        Row {
                            width: parent.width
                            Text { width: parent.width - 36; text: "\uf185  Display"; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                            Text { text: Math.round(win.brightLevel * 100) + "%"; color: "#7dcfff"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                        }
                        Rectangle {
                            width: parent.width; height: 16; color: "#16161e"
                            Rectangle { width: parent.width * win.brightLevel; height: parent.height; color: "#7dcfff" }
                            MouseArea {
                                anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                function setB(mx) { win.brightLevel = Math.max(0.05, Math.min(1, mx / width)); Quickshell.execDetached(["sh", "-c", "brightnessctl set " + Math.round(win.brightLevel * 100) + "% 2>/dev/null || true"]) }
                                onPressed: mouse => setB(mouse.x)
                                onPositionChanged: mouse => { if (pressed) setB(mouse.x) }
                            }
                        }
                    }
                }

                Rectangle {
                    width: parent.width; height: 60; color: "#24283b"
                    Column {
                        anchors.fill: parent; anchors.margins: 10; spacing: 6
                        Row {
                            width: parent.width
                            Text { width: parent.width - 36; text: "\uf028  Sound"; color: "#c0caf5"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                            Text { text: Math.round(win.volLevel * 100) + "%"; color: "#7aa2f7"; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                        }
                        Rectangle {
                            width: parent.width; height: 16; color: "#16161e"
                            Rectangle { width: parent.width * win.volLevel; height: parent.height; color: "#7aa2f7" }
                            MouseArea {
                                anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                function setV(mx) { win.volLevel = Math.max(0, Math.min(1, mx / width)); Quickshell.execDetached(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", Math.round(win.volLevel * 100) + "%"]) }
                                onPressed: mouse => setV(mouse.x)
                                onPositionChanged: mouse => { if (pressed) setV(mouse.x) }
                            }
                        }
                    }
                }

                Row {
                    width: parent.width; spacing: 8
                    Repeater {
                        model: [
                            { text: "\uf023 Lock", col: "#7dcfff", cmd: ["hyprlock"] },
                            { text: "\uf186 Sleep", col: "#9ece6a", cmd: ["systemctl", "suspend"] },
                            { text: "\uf01e Reboot", col: "#e0af68", cmd: ["systemctl", "reboot"] },
                            { text: "\uf011 Off", col: "#f7768e", cmd: ["systemctl", "poweroff"] }
                        ]
                        Rectangle {
                            width: (parent.width - 24) / 4; height: 36; color: "#24283b"
                            Text { anchors.fill: parent; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; text: modelData.text; color: modelData.col; font.family: "MapleMono NF"; font.bold: true; font.pixelSize: 10 }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { Quickshell.execDetached(modelData.cmd); Qt.quit() } }
                        }
                    }
                }
            }
        }
    }
}
