/* VitrOn OS 24.04 LTS — Calamares Installation Slideshow (Sub-Role 2A) */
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
        Image {
            anchors.fill: parent
            source: "slides/slide-1.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/slide-2.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/slide-3.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
    }

    Slide {
        Image {
            anchors.fill: parent
            source: "slides/slide-4.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
    }
}
