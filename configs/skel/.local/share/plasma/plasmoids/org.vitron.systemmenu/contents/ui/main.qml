import QtQuick 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root
    Plasmoid.backgroundHints: PlasmaCore.Types.DefaultBackground

    PlasmaCore.DataSource {
        id: exec
        engine: "executable"
        connectedSources: []
        onNewData: disconnectSource(sourceName)
        function run(cmd) {
            plasmoid.expanded = false
            connectSource(cmd)
        }
    }

    Plasmoid.compactRepresentation: MouseArea {
        implicitWidth: 32
        implicitHeight: 24
        hoverEnabled: true
        onClicked: plasmoid.expanded = !plasmoid.expanded

        Rectangle {
            anchors.centerIn: parent
            width: 28; height: 22; radius: 6
            color: parent.containsMouse || plasmoid.expanded ? "#337CF5FF" : "transparent"
            Image {
                anchors.centerIn: parent
                width: 18; height: 18
                source: "file:///usr/share/icons/vitron/vitron-launcher-mono-white.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
        }
    }

    Plasmoid.fullRepresentation: Rectangle {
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
                    { label: "About VitrOn OS",    cmd: "kcmshell5 kcm_about-distro" },
                    { sep: true },
                    { label: "System Settings...", cmd: "systemsettings" },
                    { label: "App Store...",       cmd: "plasma-discover" },
                    { sep: true },
                    { label: "Sleep",              cmd: "systemctl suspend" },
                    { label: "Restart...",         cmd: "qdbus org.kde.ksmserver /KSMServer logout 0 1 0" },
                    { label: "Shut Down...",       cmd: "qdbus org.kde.ksmserver /KSMServer logout 0 2 0" },
                    { sep: true },
                    { label: "Lock Screen",        cmd: "loginctl lock-session" },
                    { label: "Log Out...",         cmd: "qdbus org.kde.ksmserver /KSMServer logout 0 0 0" }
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
