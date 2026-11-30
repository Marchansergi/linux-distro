# Marchan Linux 13 frente a LMDE 7

Comparación hecha en la **misma máquina virtual** para las dos: QEMU sin
aceleración por hardware (emulación TCG), 4 núcleos, 4 GB de RAM, UEFI con
Secure Boot activado y las claves de Microsoft. Las dos se basan en Debian 13 y
usan Cinnamon, así que la comparación es directa.

LMDE 7 es la edición de Linux Mint basada en Debian. Lo justo era compararse
con ella y no con Ubuntu: misma base y mismo escritorio.

## Números

| Medida | Marchan Linux 13 | LMDE 7 | Comentario |
|---|---|---|---|
| Tamaño de la ISO | **1,91 GiB** | 2,76 GiB | Marchan cabe en el límite de 2 GiB de GitHub Releases |
| Sistema comprimido (squashfs) | 1,8 GB | 2,3 GB | |
| Paquetes instalados | 1729 | 1931 | |
| Aplicaciones en el menú | 120 | 143 | Mint trae más utilidades propias |
| Arranque hasta el escritorio (en vivo, emulado) | 2 min 07 s | 2 min 01 s | Prácticamente igual. En hardware real son segundos |
| RAM en reposo, sesión en vivo | 1,46 GB¹ | **0,92 GB** | **Mint gana** (ver abajo) |
| RAM en reposo, sistema instalado | 1,28 GB¹ | no medido | |
| Swap | zram de 1,9 GB activado | ninguna | Ayuda mucho en equipos con poca RAM |
| Secure Boot | Funciona (shim firmado por Debian) | Funciona | Comprobado en las dos |
| Disco usado tras instalar | 5,0 GB | no medido | |

¹ Con la ventana de Bienvenida abierta, que ocupa unos 120 MB. En el sistema
instalado también había una terminal abierta.

## Dónde está Mint por delante (sin maquillaje)

- **Memoria.** Mint usa unos 500 MB menos en reposo. La diferencia está en
  `blueman-applet` (~125 MB; Mint usa su propio Blueberry), el indicador de
  actualizaciones (~75 MB; Mint usa mintUpdate) y en que el proceso de Cinnamon
  pesa unos 80 MB más con el tema y los efectos de Marchan. En un equipo de 4 GB
  no se nota; en uno de 2 GB sí.
- **Herramientas propias maduras.** Mint tiene gestor de actualizaciones con
  niveles de riesgo, gestor de drivers con lista de dispositivos, gestor de
  software propio, herramienta de copias de seguridad y de formateo de USB…
  Marchan usa GNOME Software y un script sencillo de drivers que solo cubre
  NVIDIA.
- **Años de uso real.** Mint lo usan millones de personas en hardware de todo
  tipo. Marchan solo se ha probado en máquinas virtuales (QEMU BIOS, UEFI y
  UEFI con Secure Boot). Es probable que en hardware real aparezcan problemas
  que aquí no se han visto.
- **Soporte.** Mint tiene foros, documentación y un equipo detrás.
- **Instalador.** LMDE usa su propio instalador GTK, que encaja con su
  escritorio. Marchan usa Calamares (el mismo que Debian), que funciona bien pero
  tiene un aspecto Qt claro que no casa del todo con el escritorio oscuro.

## Dónde está Marchan por delante

- **ISO más pequeña** (unos 760 MB menos, 2,00 GiB frente a 2,76) aunque
  trae Snap, compiladores (gcc/g++), git y herramientas de gaming.
- **Tienda con Snap y Flathub a la vez**. Linux Mint bloquea Snap a propósito;
  Marchan lo trae activado, así que tiene el catálogo de la tienda de Ubuntu
  además del de Flathub. Comprobado: instala aplicaciones de la Snap Store.
- **Enfocada a programar y jugar**: gcc/g++, git, Python, GameMode, MangoHud y
  reglas para mandos de serie, y packs de un clic para programación (VS Code
  oficial, Node.js, Java, Podman, Distrobox), gaming (Steam con Proton, Heroic,
  Lutris, ProtonUp-Qt), juegos libres nativos y programas de Windows (Bottles).
  En Mint todo eso se busca a mano en la tienda. Comprobados en una VM: Bottles,
  el pack de juegos (SuperTuxKart arranca en español) y la parte de Debian del
  de programación (Podman, Distrobox, Node.js 20, Java 21). **Sin probar**: la
  descarga de VS Code y el pack de gaming.
- **zram activado de serie**: el sistema aguanta mejor cuando se queda sin
  memoria.
- **Aspecto propio y coherente**: tema oscuro Orchis, iconos Papirus, cursor
  Bibata, fuente Inter, fondos y pantalla de arranque propios, y paso de oscuro
  a claro con un clic desde la Bienvenida. Esto es cuestión de gusto.
- **Instalación sin Internet**: GRUB y shim se instalan desde la propia ISO.
  Comprobado instalando en una VM sin tarjeta de red: termina bien, arranca con
  Secure Boot y deja Europa/Madrid y español de España.
- **Todo lo que viene en la ISO sale de los repositorios de Debian**: no hay
  repositorios de terceros, así que se actualiza con Debian. Lo de los packs
  viene de Debian y de Flathub.

## Conclusión

Marchan es una distribución completa y usable: arranca en BIOS y UEFI, también
con Secure Boot, se instala en pocos clics y deja un escritorio en español,
bonito y listo para usar. **No es tan buena como Linux Mint**, y decir lo
contrario sería mentir. Le faltan las herramientas propias de Mint, usa más
memoria y nadie la ha probado en hardware real a escala. Como base sobre la que
seguir mejorando está bien encaminada.
