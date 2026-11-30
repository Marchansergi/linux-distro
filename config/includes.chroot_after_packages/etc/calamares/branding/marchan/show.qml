/* Presentación del instalador de Marchan Linux (Calamares, slideshow API 2) */
import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    function onActivate() { }
    function onLeave() { }

    Timer {
        interval: 10000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    // Fondo común: el mismo degradado azul noche que la pantalla de arranque
    component Fondo: Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#0f1a33" }
            GradientStop { position: 1.0; color: "#1d3b5c" }
        }
    }

    // Diapositiva con fila de iconos, título y texto
    component Tarjeta: Slide {
        property alias titulo: t.text
        property alias texto: d.text
        property var iconos: []
        Fondo { }
        Column {
            anchors.centerIn: parent
            spacing: 22
            width: parent.width * 0.8
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 28
                Repeater {
                    model: iconos
                    Image { source: modelData; width: 96; height: 96; smooth: true }
                }
            }
            Text {
                id: t
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                color: "#ffffff"
                font.pixelSize: 26
                font.bold: true
                wrapMode: Text.WordWrap
            }
            Text {
                id: d
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                color: "#c9d6e8"
                font.pixelSize: 16
                lineHeight: 1.25
                wrapMode: Text.WordWrap
            }
        }
    }

    Slide {
        Fondo { }
        Image {
            id: img1
            source: "slide1.png"
            width: 467; height: 280
            fillMode: Image.PreserveAspectFit
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -40
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: img1.bottom
            anchors.topMargin: 24
            width: parent.width * 0.8
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: "#ffffff"
            font.pixelSize: 18
            text: "<b>Bienvenido a Marchan Linux</b><br/><font color='#c9d6e8'>La instalación es automática y tardará unos minutos.</font>"
        }
    }

    Tarjeta {
        iconos: ["icon-firefox-esr.png", "icon-libreoffice-writer.png", "icon-vlc.png"]
        titulo: "Todo listo para usar"
        texto: "Navegador, ofimática, vídeo y música desde el primer minuto. Sin instalar nada más."
    }

    Tarjeta {
        iconos: ["icon-org.gnome.Software.png"]
        titulo: "Miles de aplicaciones"
        texto: "En la Tienda encontrarás Spotify, Steam, GIMP, Discord y mucho más, gratis y con un clic."
    }

    Tarjeta {
        iconos: ["icon-debian-logo.png", "icon-security-high.png", "icon-system-software-update.png"]
        titulo: "Estable y seguro"
        texto: "Basado en Debian 13. Las actualizaciones de seguridad se instalan solas."
    }

    Tarjeta {
        iconos: ["icon-timeshift.png"]
        titulo: "Vuelve atrás si algo falla"
        texto: "Timeshift guarda instantáneas del sistema para recuperarlo tal como estaba."
    }

    Tarjeta {
        iconos: ["icon-preferences-desktop-theme.png"]
        titulo: "A tu gusto"
        texto: "Cambia entre modo oscuro y claro, y elige fondo desde la ventana de Bienvenida."
    }
}
