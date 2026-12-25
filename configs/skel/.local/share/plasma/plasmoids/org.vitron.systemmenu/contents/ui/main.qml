import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasma5support as Plasma5Support

PlasmoidItem {
    id: root
    Plasmoid.backgroundHints: PlasmaCore.Types.DefaultBackground

    Plasma5Support.DataSource {
        id: exec
        engine: "executable"
        connectedSources: []
        onNewData: function(sourceName, data) {
            disconnectSource(sourceName)
        }
        function run(cmd) {
            root.expanded = false
            connectSource(cmd)
        }
    }

    compactRepresentation: MouseArea {
        implicitWidth: 32
        implicitHeight: 24
        hoverEnabled: true
        onClicked: root.expanded = !root.expanded

        Rectangle {
            anchors.centerIn: parent
            width: 28; height: 22; radius: 6
            color: parent.containsMouse || root.expanded ? "#337CF5FF" : "transparent"
            Image {
                anchors.centerIn: parent
                width: 18; height: 18
                source: "file:///usr/share/icons/vitron/vitron-launcher-mono-white.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
        }
    }

    fullRepresentation: Rectangle {
        Layout.minimumWidth: 240
        Layout.minimumHeight: 278
        Layout.preferredWidth: 240
        Layout.preferredHeight: 278
        implicitWidth: 240
        implicitHeight: 278
        color: "#EC03112B"
        radius: 14
        border.color: "#447CF5FF"
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 2

            Repeater {
                model: [
                    { label: "About VitrOn OS",    cmd: "kcmshell6 kcm_about-distro" },
                    { sep: true },
                    { label: "System Settings...", cmd: "systemsettings" },
                    { label: "App Store...",       cmd: "plasma-discover" },
                    { sep: true },
                    { label: "Sleep",              cmd: "systemctl suspend" },
                    { label: "Restart...",         cmd: "sh -c 'qdbus6 org.kde.Shutdown /Shutdown logoutAndReboot 2>/dev/null || systemctl reboot'" },
                    { label: "Shut Down...",       cmd: "sh -c 'qdbus6 org.kde.Shutdown /Shutdown logoutAndShutdown 2>/dev/null || systemctl poweroff'" },
                    { sep: true },
                    { label: "Lock Screen",        cmd: "loginctl lock-session" },
                    { label: "Log Out...",         cmd: "sh -c 'qdbus6 org.kde.Shutdown /Shutdown logout 2>/dev/null || loginctl terminate-session \"$XDG_SESSION_ID\"'" }
                ]

                delegate: Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: modelData.sep ? 9 : 28

                    Rectangle {
                        visible: !!modelData.sep
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.leftMargin: 8
                        anchors.rightMargin: 8
                        height: 1
                        color: "#227CF5FF"
                    }

                    Rectangle {
                        visible: !modelData.sep
                        anchors.fill: parent
                        radius: 7
                        color: ma.containsMouse ? "#3300D4FF" : "transparent"

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 10
                            text: modelData.label || ""
                            color: ma.containsMouse ? "#FFFFFF" : "#DCEBFF"
                            font.pixelSize: 13
                        }

                        MouseArea {
                            id: ma
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: exec.run(modelData.cmd)
                        }
                    }
                }
            }
        }
    }
}
