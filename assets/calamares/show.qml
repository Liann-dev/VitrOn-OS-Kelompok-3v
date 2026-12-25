/* VitrOn OS 26.04 LTS — Calamares Installation Slideshow (Sub-Role 2A) */
import QtQuick 2.0
import calamares.slideshow 1.0

Presentation {
    id: presentation

    function nextSlide() {
        presentation.goToNextSlide();
    }

    Timer {
        id: advanceTimer
        interval: 8000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: nextSlide()
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#01091E"
            Image {
                anchors.fill: parent
                source: "slides/slide-1.png"
                fillMode: Image.PreserveAspectCrop
                smooth: true
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#01091E"
            Image {
                anchors.fill: parent
                source: "slides/slide-2.png"
                fillMode: Image.PreserveAspectCrop
                smooth: true
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#01091E"
            Image {
                anchors.fill: parent
                source: "slides/slide-3.png"
                fillMode: Image.PreserveAspectCrop
                smooth: true
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#01091E"
            Image {
                anchors.fill: parent
                source: "slides/slide-4.png"
                fillMode: Image.PreserveAspectCrop
                smooth: true
            }
        }
    }
}
