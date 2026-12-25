// =============================================================================
// VitrOn OS 24.04 LTS — Custom Post-Login Splash Screen (org.vitron.deepocean)
// Replaces KDE Plasma Breeze gear splash 100%!
// Pure QtQuick 2.15 (zero KDE/Plasma logos, seamless bg.png handoff from SDDM!)
// =============================================================================
import QtQuick 2.15

Rectangle {
    id: root
    color: "#01091E"

    // Automatically incremented by ksplashqml (0 -> 6) as session starts
    property int stage: 0

    // Byte-identical Deep Ocean Wave background from Plymouth & SDDM
    Image {
        anchors.fill: parent
        source: "images/bg.png"
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    // Centered VitrOn Logo + Custom Tech-Prism Wordmark + Deep Ocean Glass Bar
    Item {
        id: content
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -18
        width: 320
        height: 330
        opacity: 0.0

        transform: Translate { id: enterShift; y: 12 }

        ParallelAnimation {
            running: true
            NumberAnimation { target: content; property: "opacity"; from: 0.0; to: 1.0; duration: 280; easing.type: Easing.OutCubic }
            NumberAnimation { target: enterShift; property: "y"; from: 12; to: 0; duration: 280; easing.type: Easing.OutCubic }
        }

        // Crisp VitrOn Fierce Octopus Prism Logo (zero glow halo)
        Image {
            id: logoImg
            anchors.horizontalCenter: parent.horizontalCenter
            y: 0
            width: 176
            height: 176
            source: "images/logo.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        // Custom Tech-Prism VitrOn Wordmark (matching Plymouth 1:1!)
        Item {
            id: wordRow
            anchors.horizontalCenter: parent.horizontalCenter
            y: 188
            width: 185
            height: 74

            Image {
                x: -10
                y: 0
                width: 117
                height: 74
                source: "images/word-vitr.png"
                smooth: true
            }
            Image {
                x: 93
                y: 0
                width: 110
                height: 74
                source: "images/word-on-bright.png"
                smooth: true
            }
        }

        // Sleek Deep Ocean Liquid-Glass Progress Capsule
        Rectangle {
            id: barTrack
            anchors.horizontalCenter: parent.horizontalCenter
            y: 286
            width: 248
            height: 10
            radius: 5
            color: "#DF031330"
            border.color: "#5C38BDF8"
            border.width: 1
            clip: true

            Rectangle {
                id: barFill
                x: 1
                y: 1
                height: 8
                radius: 4
                width: Math.max(24, Math.min(246, Math.round(246 * Math.min(1.0, (root.stage + 1) / 6.0))))

                Behavior on width {
                    NumberAnimation { duration: 260; easing.type: Easing.OutCubic }
                }

                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#073B8C" }
                    GradientStop { position: 0.48; color: "#0088EB" }
                    GradientStop { position: 0.88; color: "#00D4FF" }
                    GradientStop { position: 1.0; color: "#9EF9FF" }
                }
            }
        }
    }
}
