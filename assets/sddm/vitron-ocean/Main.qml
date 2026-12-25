// =============================================================================
// VitrOn OS 24.04 LTS — Ultra-Lightweight Clean Deep Ocean SDDM Theme v4
// Pure QtQuick 2.12 + SddmComponents 2.0 (100% strict integer properties!)
// Features:
//   - 100% STATIC Deep Ocean Wave background (identical to Plymouth final frame!)
//   - ZERO continuous/idle animations (no moving waves, no motes, no orbiting dot!)
//   - Single crisp 450ms one-shot entrance transition from Plymouth -> SDDM,
//     then completely calm & 0% idle GPU/CPU!
// =============================================================================
import QtQuick 2.12
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#01091E"

    property int userIndex: userModel.lastIndex >= 0 ? userModel.lastIndex : 0
    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    property string errorText: ""
    property bool loggingIn: false

    // Native Repeaters to safely read SDDM's userModel & sessionModel roles
    Repeater {
        id: userRep
        model: userModel
        delegate: Item {
            visible: false
            property string loginName: model.name ? model.name : ""
            property string fullName: (model.realName && model.realName.length > 0) ? model.realName : (model.name ? model.name : "")
        }
    }

    Repeater {
        id: sessionRep
        model: sessionModel
        delegate: Item {
            visible: false
            property string sessionTitle: model.name ? model.name : "Plasma"
        }
    }

    function activeLoginName() {
        var it = userRep.itemAt(userIndex);
        if (it && it.loginName && it.loginName.length > 0) return it.loginName;
        return userModel.lastUser || "";
    }

    function activeDisplayName(idx) {
        var it = userRep.itemAt(idx);
        if (it && it.fullName && it.fullName.length > 0) return it.fullName;
        return userModel.lastUser || "VitrOn User";
    }

    function activeSessionTitle(idx) {
        var it = sessionRep.itemAt(idx);
        var raw = (it && it.sessionTitle && it.sessionTitle.length > 0) ? it.sessionTitle : "VitrOn Desktop (X11)";
        if (raw.indexOf("Plasma") !== -1) {
            return raw.replace("Plasma", "VitrOn Desktop");
        }
        return raw;
    }

    function doLogin() {
        if (loggingIn) return;
        errorText = "";
        loggingIn = true;
        sddm.login(activeLoginName(), passwordField.text, sessionIndex);
    }

    Connections {
        target: sddm
        onLoginFailed: {
            loggingIn = false;
            errorText = "Incorrect password — try again";
            passwordField.text = "";
            passwordField.forceActiveFocus();
            shakeAnim.start();
        }
        onLoginSucceeded: {
            exitAnim.start();
        }
    }

    // -------------------------------------------------------------------------
    // 1. 100% Static Byte-Identical Deep Ocean Wallpaper (Plymouth -> Xorg -> SDDM!)
    // -------------------------------------------------------------------------
    Image {
        id: wallpaper
        anchors.fill: parent
        source: "bg.png"
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    // -------------------------------------------------------------------------
    // 2. Foreground Login UI (One-Shot 450ms Entrance -> Then 100% Calm Static!)
    // -------------------------------------------------------------------------
    Item {
        id: uiLayer
        anchors.fill: parent
        opacity: 0.0

        transform: Translate { id: uiEnterSlide; y: 14 }

        // Single ultra-lightweight one-shot entrance transition from Plymouth
        ParallelAnimation {
            running: true
            NumberAnimation { target: uiLayer; property: "opacity"; from: 0.0; to: 1.0; duration: 450; easing.type: Easing.OutCubic }
            NumberAnimation { target: uiEnterSlide; property: "y"; from: 14; to: 0; duration: 450; easing.type: Easing.OutCubic }
        }

        // Clean quick fade-out into Desktop on unlock
        NumberAnimation {
            id: exitAnim
            target: uiLayer
            property: "opacity"
            to: 0.0
            duration: 220
            easing.type: Easing.OutCubic
        }

        // Top-Right Crisp VitrOn Logo
        Image {
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 22
            anchors.rightMargin: 28
            width: 42
            height: 42
            source: config.logo ? ("file://" + config.logo) : "file:///usr/share/icons/vitron/vitron-logo.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        // Center Content: Clock + Clean Cardless Double-Ring Avatar + Pill Password
        Column {
            id: centerCol
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -24
            spacing: 0
            width: 460

            // Live Clock
            Text {
                id: clockText
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatTime(new Date(), "HH:mm")
                color: "#FFFFFF"
                font.family: "Inter"
                font.pixelSize: 88
                font.weight: Font.Light
            }

            // Live Date
            Text {
                id: dateText
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatDate(new Date(), "dddd, d MMMM yyyy")
                color: "#B4CEE8"
                font.family: "Inter"
                font.pixelSize: 19
                font.weight: Font.Normal
            }

            Timer {
                interval: 1000; running: true; repeat: true
                onTriggered: {
                    var now = new Date();
                    clockText.text = Qt.formatTime(now, "HH:mm");
                    dateText.text = Qt.formatDate(now, "dddd, d MMMM yyyy");
                }
            }

            Item { width: 1; height: 48 }

            // Clean Static Double-Ring Cardless Deep Ocean Avatar (Zero Orbiting Dot!)
            Item {
                anchors.horizontalCenter: parent.horizontalCenter
                width: 136
                height: 136

                Rectangle {
                    anchors.centerIn: parent
                    width: 136
                    height: 136
                    radius: 68
                    color: "transparent"
                    border.color: "#5238BDF8"
                    border.width: 2
                }

                Rectangle {
                    anchors.centerIn: parent
                    width: 116
                    height: 116
                    radius: 58
                    color: "#B803112B"
                    border.color: "#CC5CEBFF"
                    border.width: 2

                    Item {
                        anchors.centerIn: parent
                        width: 56; height: 56
                        Rectangle {
                            width: 22; height: 22; radius: 11
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: 6
                            color: "transparent"
                            border.color: "#9BEBFF"
                            border.width: 3
                        }
                        Item {
                            width: 44; height: 22
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: 31
                            clip: true
                            Rectangle {
                                width: 44; height: 44; radius: 22
                                color: "transparent"
                                border.color: "#9BEBFF"
                                border.width: 3
                            }
                        }
                    }
                }
            }

            Item { width: 1; height: 18 }

            // User Switcher Row
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 16

                Text {
                    visible: userModel.count > 1
                    text: "‹"
                    color: prevMouse.containsMouse ? "#00E0FF" : "#7FA6CE"
                    font.pixelSize: 28
                    anchors.verticalCenter: parent.verticalCenter
                    MouseArea {
                        id: prevMouse
                        anchors.fill: parent
                        anchors.margins: -8
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: userIndex = (userIndex - 1 + userModel.count) % userModel.count
                    }
                }

                Column {
                    spacing: 2
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: activeDisplayName(userIndex)
                        color: "#FFFFFF"
                        font.family: "Inter"
                        font.pixelSize: 26
                        font.weight: Font.DemiBold
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "VitrOn Studio"
                        color: "#8EB8E0"
                        font.family: "Inter"
                        font.pixelSize: 14
                    }
                }

                Text {
                    visible: userModel.count > 1
                    text: "›"
                    color: nextMouse.containsMouse ? "#00E0FF" : "#7FA6CE"
                    font.pixelSize: 28
                    anchors.verticalCenter: parent.verticalCenter
                    MouseArea {
                        id: nextMouse
                        anchors.fill: parent
                        anchors.margins: -8
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: userIndex = (userIndex + 1) % userModel.count
                    }
                }
            }

            Item { width: 1; height: 24 }

            // Single-Piece Frosted Full-Pill Password Bar (#03112B + Cyan Unlock Button)
            Rectangle {
                id: passwordPill
                anchors.horizontalCenter: parent.horizontalCenter
                width: 332
                height: 50
                radius: 25
                color: "#C403112B"
                border.color: passwordField.activeFocus ? "#CC00D4FF" : "#6638BDF8"
                border.width: 2

                transform: Translate { id: shakeTranslate; x: 0 }

                SequentialAnimation {
                    id: shakeAnim
                    NumberAnimation { target: shakeTranslate; property: "x"; to: -10; duration: 55 }
                    NumberAnimation { target: shakeTranslate; property: "x"; to: 10;  duration: 55 }
                    NumberAnimation { target: shakeTranslate; property: "x"; to: -6;  duration: 50 }
                    NumberAnimation { target: shakeTranslate; property: "x"; to: 6;   duration: 50 }
                    NumberAnimation { target: shakeTranslate; property: "x"; to: 0;   duration: 45 }
                }

                Text {
                    anchors.left: parent.left
                    anchors.leftMargin: 22
                    anchors.verticalCenter: parent.verticalCenter
                    text: loggingIn ? "Unlocking..." : "Password"
                    color: "#7B9EC4"
                    font.family: "Inter"
                    font.pixelSize: 15
                    visible: passwordField.text.length === 0
                }

                TextInput {
                    id: passwordField
                    anchors.left: parent.left
                    anchors.leftMargin: 22
                    anchors.right: unlockBtn.left
                    anchors.rightMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    echoMode: TextInput.Password
                    passwordCharacter: "•"
                    color: "#EEF6FF"
                    selectionColor: "#0098EE"
                    font.family: "Inter"
                    font.pixelSize: 17
                    focus: true
                    clip: true

                    Keys.onReturnPressed: doLogin()
                    Keys.onEnterPressed: doLogin()
                }

                Rectangle {
                    id: unlockBtn
                    anchors.right: parent.right
                    anchors.rightMargin: 6
                    anchors.verticalCenter: parent.verticalCenter
                    width: 38
                    height: 38
                    radius: 19
                    color: unlockMouse.pressed ? "#0098EE" : (unlockMouse.containsMouse ? "#38ECFF" : "#00D4FF")

                    Text {
                        anchors.centerIn: parent
                        text: "→"
                        color: "#03112B"
                        font.family: "Inter"
                        font.pixelSize: 20
                        font.weight: Font.Bold
                    }

                    MouseArea {
                        id: unlockMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: doLogin()
                    }
                }
            }

            Item { width: 1; height: 12 }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: errorText.length > 0 ? errorText : (loggingIn ? "Welcome to VitrOn OS..." : "Press Enter to unlock")
                color: errorText.length > 0 ? "#FB7185" : "#7EA4CC"
                font.family: "Inter"
                font.pixelSize: 13
            }
        }

        // Bottom Floating Circular Power Actions (Sleep, Restart, Shut Down)
        Row {
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 42
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 44

            Repeater {
                model: [
                    { label: "Sleep",     glyph: "☾", action: "suspend" },
                    { label: "Restart",   glyph: "↻", action: "reboot"  },
                    { label: "Shut Down", glyph: "⏻", action: "poweroff" }
                ]
                delegate: Column {
                    spacing: 8
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: 48; height: 48; radius: 24
                        color: pwrMouse.containsMouse ? "#C80B4C73" : "#9E03112B"
                        border.color: pwrMouse.containsMouse ? "#CC00D4FF" : "#6638BDF8"
                        border.width: 1

                        Text {
                            anchors.centerIn: parent
                            text: modelData.glyph
                            color: pwrMouse.containsMouse ? "#FFFFFF" : "#C4DDF7"
                            font.pixelSize: 20
                        }

                        MouseArea {
                            id: pwrMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if (modelData.action === "suspend") sddm.suspend();
                                else if (modelData.action === "reboot") sddm.reboot();
                                else if (modelData.action === "poweroff") sddm.powerOff();
                            }
                        }
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: modelData.label
                        color: "#9AB8D8"
                        font.family: "Inter"
                        font.pixelSize: 13
                        font.weight: Font.Medium
                    }
                }
            }
        }
    }

    Component.onCompleted: passwordField.forceActiveFocus()
}
