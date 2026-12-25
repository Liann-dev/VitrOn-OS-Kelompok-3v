import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasma5support as Plasma5Support
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root
    Plasmoid.backgroundHints: PlasmaCore.Types.DefaultBackground

    property bool wifiOn: true
    property bool btOn: false
    property bool focusOn: false
    property int brightnessVal: 100
    property int volumeVal: 70

    Plasma5Support.DataSource {
        id: exec
        engine: "executable"
        connectedSources: []
        onNewData: function(sourceName, data) {
            var out = (data && data["stdout"]) ? String(data["stdout"]).trim() : ""
            if (sourceName === "vitron-ctl status" && out.length > 0) {
                var parts = out.split("|")
                if (parts.length >= 4) {
                    root.wifiOn = (parts[0] === "1")
                    root.btOn = (parts[1] === "1")
                    var b = parseInt(parts[2], 10)
                    if (!isNaN(b) && b >= 20 && b <= 100) {
                        root.brightnessVal = b
                    }
                    var v = parseInt(parts[3], 10)
                    if (!isNaN(v) && v >= 0 && v <= 100) {
                        root.volumeVal = v
                    }
                }
            }
            disconnectSource(sourceName)
        }
        function run(cmd) {
            connectSource(cmd)
        }
        function runAndClose(cmd) {
            root.expanded = false
            connectSource(cmd)
        }
    }

    Timer {
        id: brightnessTimer
        interval: 60
        repeat: false
        onTriggered: exec.run("vitron-ctl brightness " + root.brightnessVal)
    }

    Timer {
        id: volumeTimer
        interval: 60
        repeat: false
        onTriggered: exec.run("vitron-ctl volume " + root.volumeVal)
    }

    // Compact Top-Bar Icon (2-toggle pill)
    compactRepresentation: MouseArea {
        implicitWidth: 30
        implicitHeight: 24
        hoverEnabled: true
        onClicked: {
            if (!root.expanded) {
                exec.run("vitron-ctl status")
            }
            root.expanded = !root.expanded
        }

        Rectangle {
            anchors.centerIn: parent
            width: 26
            height: 20
            radius: 6
            color: parent.containsMouse || root.expanded ? "#337CF5FF" : "transparent"

            Column {
                anchors.centerIn: parent
                spacing: 3
                Rectangle {
                    width: 16
                    height: 6
                    radius: 3
                    color: "transparent"
                    border.color: "#E8F4FF"
                    border.width: 1
                    Rectangle { width: 4; height: 4; radius: 2; color: "#7CF5FF"; x: 2; y: 1 }
                }
                Rectangle {
                    width: 16
                    height: 6
                    radius: 3
                    color: "transparent"
                    border.color: "#E8F4FF"
                    border.width: 1
                    Rectangle { width: 4; height: 4; radius: 2; color: "#E8F4FF"; x: 10; y: 1 }
                }
            }
        }
    }

    // Full Popup Representation (VitrOn Deep Ocean Control Center)
    fullRepresentation: Rectangle {
        Layout.minimumWidth: 336
        Layout.minimumHeight: 406
        Layout.preferredWidth: 336
        Layout.preferredHeight: 406
        implicitWidth: 336
        implicitHeight: 406
        color: "#F003112B"
        radius: 18
        border.color: "#557CF5FF"
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10

            // ROW 1: Connectivity (left) + Focus & Quick Tiles (right)
            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 136
                spacing: 10

                // Left Card: Wi-Fi & Bluetooth
                Rectangle {
                    Layout.preferredWidth: 152
                    Layout.fillHeight: true
                    radius: 14
                    color: "#CC081C3E"
                    border.color: "#334CC9FF"
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        // Wi-Fi Row
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 10

                            Rectangle {
                                Layout.preferredWidth: 34
                                Layout.preferredHeight: 34
                                radius: 17
                                color: root.wifiOn ? "#00A8FF" : "#163461"

                                Kirigami.Icon {
                                    anchors.centerIn: parent
                                    width: 18
                                    height: 18
                                    source: "network-wireless"
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        root.wifiOn = !root.wifiOn
                                        exec.run("vitron-ctl wifi " + (root.wifiOn ? "on" : "off"))
                                    }
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 1
                                Text { text: "Wi-Fi"; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
                                Text { text: root.wifiOn ? "Connected" : "Off"; color: root.wifiOn ? "#7CF5FF" : "#7F9EC2"; font.pixelSize: 11 }
                            }
                        }

                        // Bluetooth Row
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 10

                            Rectangle {
                                Layout.preferredWidth: 34
                                Layout.preferredHeight: 34
                                radius: 17
                                color: root.btOn ? "#00A8FF" : "#163461"

                                Kirigami.Icon {
                                    anchors.centerIn: parent
                                    width: 18
                                    height: 18
                                    source: "network-bluetooth"
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        root.btOn = !root.btOn
                                        exec.run("vitron-ctl bluetooth " + (root.btOn ? "on" : "off"))
                                    }
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 1
                                Text { text: "Bluetooth"; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
                                Text { text: root.btOn ? "On" : "Off"; color: root.btOn ? "#7CF5FF" : "#7F9EC2"; font.pixelSize: 11 }
                            }
                        }
                    }
                }

                // Right Column: Focus + 2 Quick Tiles
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    spacing: 10

                    // Focus (Do Not Disturb)
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 62
                        radius: 14
                        color: root.focusOn ? "#CC0E3A73" : "#CC081C3E"
                        border.color: root.focusOn ? "#887CF5FF" : "#334CC9FF"
                        border.width: 1

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            Rectangle {
                                Layout.preferredWidth: 32
                                Layout.preferredHeight: 32
                                radius: 16
                                color: root.focusOn ? "#00A8FF" : "#163461"
                                Kirigami.Icon {
                                    anchors.centerIn: parent
                                    width: 16
                                    height: 16
                                    source: "notifications-disabled"
                                }
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 1
                                Text { text: "Focus"; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
                                Text { text: root.focusOn ? "Do Not Disturb" : "Off"; color: root.focusOn ? "#7CF5FF" : "#7F9EC2"; font.pixelSize: 10 }
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.focusOn = !root.focusOn
                                exec.run("vitron-ctl focus " + (root.focusOn ? "on" : "off"))
                            }
                        }
                    }

                    // 2 Square Tiles: Overview & Display
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        spacing: 10

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 14
                            color: ovMa.containsMouse ? "#CC0E3366" : "#CC081C3E"
                            border.color: "#334CC9FF"
                            border.width: 1

                            Column {
                                anchors.centerIn: parent
                                spacing: 4
                                Kirigami.Icon {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    width: 20
                                    height: 20
                                    source: "view-grid"
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: "Overview"
                                    color: "#CBE0F7"
                                    font.pixelSize: 11
                                }
                            }

                            MouseArea {
                                id: ovMa
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: exec.runAndClose("vitron-ctl overview")
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 14
                            color: dpMa.containsMouse ? "#CC0E3366" : "#CC081C3E"
                            border.color: "#334CC9FF"
                            border.width: 1

                            Column {
                                anchors.centerIn: parent
                                spacing: 4
                                Kirigami.Icon {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    width: 20
                                    height: 20
                                    source: "video-display"
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: "Display"
                                    color: "#CBE0F7"
                                    font.pixelSize: 11
                                }
                            }

                            MouseArea {
                                id: dpMa
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: exec.runAndClose("kcmshell6 kcm_kscreen")
                            }
                        }
                    }
                }
            }

            // ROW 2: Display Brightness Liquid-Glass Slider
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 72
                radius: 14
                color: "#CC081C3E"
                border.color: "#334CC9FF"
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 11
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Display"; color: "#FFFFFF"; font.pixelSize: 12; font.bold: true }
                        Item { Layout.fillWidth: true }
                        Text { text: root.brightnessVal + "%"; color: "#7CF5FF"; font.pixelSize: 11; font.bold: true }
                    }

                    Rectangle {
                        id: dispTrack
                        Layout.fillWidth: true
                        Layout.preferredHeight: 24
                        radius: 12
                        color: "#0E2954"
                        border.color: "#334CC9FF"
                        border.width: 1

                        Rectangle {
                            width: Math.max(24, Math.min(parent.width, Math.round(parent.width * ((root.brightnessVal - 20) / 80.0))))
                            height: parent.height
                            radius: 12
                            gradient: Gradient {
                                GradientStop { position: 0.0; color: "#9CF7FF" }
                                GradientStop { position: 1.0; color: "#00A8FF" }
                            }

                            Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: "#FFFFFF"
                                anchors.right: parent.right
                                anchors.rightMargin: 2
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        Kirigami.Icon {
                            x: 5
                            anchors.verticalCenter: parent.verticalCenter
                            width: 14
                            height: 14
                            source: "display-brightness"
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            function updateBrightness(mx) {
                                if (width <= 0) return
                                var ratio = Math.max(0.0, Math.min(1.0, mx / width))
                                root.brightnessVal = Math.round(20 + ratio * 80)
                                brightnessTimer.restart()
                            }
                            onPressed: { updateBrightness(mouse.x) }
                            onPositionChanged: { if (pressed) { updateBrightness(mouse.x) } }
                        }
                    }
                }
            }

            // ROW 3: Sound Volume Liquid-Glass Slider
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 72
                radius: 14
                color: "#CC081C3E"
                border.color: "#334CC9FF"
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 11
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: "Sound"; color: "#FFFFFF"; font.pixelSize: 12; font.bold: true }
                        Item { Layout.fillWidth: true }
                        Text { text: root.volumeVal + "%"; color: "#7CF5FF"; font.pixelSize: 11; font.bold: true }
                    }

                    Rectangle {
                        id: volTrack
                        Layout.fillWidth: true
                        Layout.preferredHeight: 24
                        radius: 12
                        color: "#0E2954"
                        border.color: "#334CC9FF"
                        border.width: 1

                        Rectangle {
                            width: Math.max(24, Math.min(parent.width, Math.round(parent.width * (root.volumeVal / 100.0))))
                            height: parent.height
                            radius: 12
                            gradient: Gradient {
                                GradientStop { position: 0.0; color: "#9CF7FF" }
                                GradientStop { position: 1.0; color: "#00A8FF" }
                            }

                            Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: "#FFFFFF"
                                anchors.right: parent.right
                                anchors.rightMargin: 2
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        Kirigami.Icon {
                            x: 5
                            anchors.verticalCenter: parent.verticalCenter
                            width: 14
                            height: 14
                            source: root.volumeVal === 0 ? "audio-volume-muted" : "audio-volume-high"
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            function updateVolume(mx) {
                                if (width <= 0) return
                                var ratio = Math.max(0.0, Math.min(1.0, mx / width))
                                root.volumeVal = Math.round(ratio * 100)
                                volumeTimer.restart()
                            }
                            onPressed: { updateVolume(mouse.x) }
                            onPositionChanged: { if (pressed) { updateVolume(mouse.x) } }
                        }
                    }
                }
            }

            // ROW 4: Media Controls Card
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 68
                radius: 14
                color: "#CC081C3E"
                border.color: "#334CC9FF"
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 11
                    spacing: 12

                    Rectangle {
                        Layout.preferredWidth: 44
                        Layout.preferredHeight: 44
                        radius: 10
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: "#00D4FF" }
                            GradientStop { position: 1.0; color: "#03112B" }
                        }
                        Kirigami.Icon {
                            anchors.centerIn: parent
                            width: 22
                            height: 22
                            source: "audio-x-generic"
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2
                        Text { text: "VitrOn Media"; color: "#FFFFFF"; font.pixelSize: 13; font.bold: true }
                        Text { text: "Audio Controls"; color: "#8FAACA"; font.pixelSize: 11 }
                    }

                    Rectangle {
                        Layout.preferredWidth: 30
                        Layout.preferredHeight: 30
                        radius: 8
                        color: playMa.containsMouse ? "#337CF5FF" : "transparent"
                        Kirigami.Icon {
                            anchors.centerIn: parent
                            width: 18
                            height: 18
                            source: "media-playback-start"
                        }
                        MouseArea {
                            id: playMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: exec.run("vitron-ctl media play-pause")
                        }
                    }

                    Rectangle {
                        Layout.preferredWidth: 30
                        Layout.preferredHeight: 30
                        radius: 8
                        color: nextMa.containsMouse ? "#337CF5FF" : "transparent"
                        Kirigami.Icon {
                            anchors.centerIn: parent
                            width: 18
                            height: 18
                            source: "media-skip-forward"
                        }
                        MouseArea {
                            id: nextMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: exec.run("vitron-ctl media next")
                        }
                    }
                }
            }
        }
    }
}
