import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Shapes
import Qt.labs.folderlistmodel

ShellRoot {
    PanelWindow {
        id: win
        anchors { top: true; bottom: true; left: true; right: true }
        color: "#CC1a1b26"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

        FolderListModel {
            id: folderModel
            folder: "file://" + Quickshell.env("HOME") + "/Pictures/Wallpapers"
            nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp"]
            showDirs: false
        }

        ListView {
            id: view
            anchors.centerIn: parent
            width: parent.width
            height: 440
            orientation: ListView.Horizontal
            model: folderModel
            spacing: -65
            highlightRangeMode: ListView.StrictlyEnforceRange
            preferredHighlightBegin: width / 2 - 170
            preferredHighlightEnd: width / 2 + 170
            highlightMoveDuration: 220
            focus: true

            Keys.onLeftPressed: decrementCurrentIndex()
            Keys.onRightPressed: incrementCurrentIndex()
            Keys.onEscapePressed: Qt.quit()
            Keys.onReturnPressed: {
                var path = folderModel.get(currentIndex, "filePath")
                if (path) {
                    Quickshell.execDetached(["sh", "-c", "printf \"%s\n\" \"$1\" > ~/.cache/current_wallpaper && cp -f \"$1\" ~/.cache/lock_bg.png && pkill -x swaybg; swaybg -i \"$1\" -m fill >/dev/null 2>&1 &", "sh", path])
                }
                Qt.quit()
            }

            delegate: Item {
                id: card
                width: 340
                height: 420
                property bool isCurrent: ListView.isCurrentItem
                property real skew: 95
                z: isCurrent ? 10 : 1
                scale: isCurrent ? 1.12 : 0.92
                opacity: isCurrent ? 1.0 : 0.42
                Behavior on scale { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
                Behavior on opacity { NumberAnimation { duration: 200 } }

                Image {
                    id: img
                    anchors.fill: parent
                    source: fileUrl
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    visible: false
                }

                Shape {
                    anchors.fill: parent
                    antialiasing: true
                    preferredRendererType: Shape.CurveRenderer
                    ShapePath {
                        strokeWidth: card.isCurrent ? 2 : 0
                        strokeColor: "#7aa2f7"
                        fillItem: img
                        startX: card.skew; startY: 0
                        PathLine { x: card.width; y: 0 }
                        PathLine { x: card.width - card.skew; y: card.height }
                        PathLine { x: 0; y: card.height }
                        PathLine { x: card.skew; y: 0 }
                    }
                }
            }
        }
    }
}
