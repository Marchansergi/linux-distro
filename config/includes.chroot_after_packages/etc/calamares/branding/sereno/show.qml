/* Presentación del instalador de Sereno Linux (Calamares, slideshow API 2) */
import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    function onActivate() { }
    function onLeave() { }

    Timer {
        interval: 12000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        Image {
            id: img1
            source: "slide1.png"
            width: 467; height: 280
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: parent
        }
        Text {
            anchors.horizontalCenter: img1.horizontalCenter
            anchors.top: img1.bottom
            anchors.topMargin: 16
            text: "Bienvenido a Sereno Linux.<br/>La instalación es automática y tardará unos minutos."
            wrapMode: Text.WordWrap
            width: 600
            horizontalAlignment: Text.Center
        }
    }

    Slide {
        Text {
            anchors.centerIn: parent
            text: "<b>Todo listo para usar</b><br/><br/>Firefox, LibreOffice, VLC y una tienda de aplicaciones<br/>con miles de programas (Debian + Flathub)."
            wrapMode: Text.WordWrap
            width: 600
            horizontalAlignment: Text.Center
        }
    }

    Slide {
        Text {
            anchors.centerIn: parent
            text: "<b>Estable y seguro</b><br/><br/>Basado en Debian 13. Las actualizaciones de seguridad<br/>se instalan automáticamente."
            wrapMode: Text.WordWrap
            width: 600
            horizontalAlignment: Text.Center
        }
    }

    Slide {
        Text {
            anchors.centerIn: parent
            text: "<b>Copias de seguridad</b><br/><br/>Usa Timeshift para crear instantáneas del sistema<br/>y volver atrás si algo sale mal."
            wrapMode: Text.WordWrap
            width: 600
            horizontalAlignment: Text.Center
        }
    }
}
