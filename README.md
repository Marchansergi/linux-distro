# Marchan Linux

Distribución de escritorio basada en *Debian 13 "trixie"*, pensada para que
cualquiera la pueda usar sin conocimientos técnicos.

![Fondo de Marchan Linux](assets/marchan-noche-1080.jpg)

## Qué incluye

| Componente | Elección | Por qué |
|---|---|---|
| Base | Debian 13 "trixie" (stable) | Estable, con soporte de seguridad durante años |
| Servidor gráfico | Xorg | Es lo que mejor funciona en máquinas virtuales y en hardware antiguo o raro |
| Escritorio | Cinnamon | Se parece a Windows: barra inferior, menú de inicio y bandeja. No hay que aprender nada |
| Inicio de sesión | LightDM + Slick Greeter | Ligero y fiable |
| Instalador | Calamares (gráfico) | Instalación en pocos clics, con cifrado de disco opcional. Funciona **sin Internet**: todo lo necesario va en la ISO |
| Aspecto | Escritorio limpio: sin iconos, barra centrada (menú y ventanas en el centro), reloj corto. Tema Orchis oscuro o claro, iconos Papirus, cursor Bibata, fuente Inter | Moderno y sin ruido. Todo sale de los repositorios de Debian, así que se actualiza solo |
| Fondos | 7 fondos propios de Marchan en 4K: Aurora (por defecto), Código, Neón, Claro y tres de mar. Sin fondos de Debian ni de GNOME en el selector | Identidad propia |
| Bienvenida | App propia: instalar, actualizar, drivers, copias de seguridad, cambiar entre oscuro y claro | Lo que hace la pantalla de bienvenida de Linux Mint |
| Drivers | `marchan-drivers`: detecta NVIDIA e instala el driver propietario | El equivalente sencillo al gestor de drivers de Mint/Ubuntu |
| Aplicaciones | Firefox ESR, LibreOffice, VLC, visor de imágenes y de PDF, calculadora, terminal, GParted, Timeshift | Lo básico para el día a día |
| Multimedia | FFmpeg y GStreamer completos (good, bad, ugly, libav) | Reproduce cualquier formato de vídeo y audio |
| Tienda de aplicaciones | GNOME Software con **Flathub, Snap y Debian** + Synaptic | Las mismas aplicaciones que la tienda de Ubuntu (Snap) y que Flathub, en un solo sitio |
| Programas de Windows | Bottles (un clic desde la Bienvenida) | Ejecuta muchos `.exe`. No todos: ver limitaciones |
| Programación | De serie: git, gcc/g++/make, Python con venv, pip y cabeceras, fastfetch. Con un clic: **VS Code oficial** (.deb de Microsoft, se actualiza con el sistema), gdb, cmake, Node.js, Java, Podman, Distrobox, Meld | Lo pesado solo se descarga si lo necesitas |
| Gaming | De serie: GameMode, MangoHud, reglas para mandos (`steam-devices`) y `vm.max_map_count` alto (lo piden muchos juegos con Proton). Con un clic: Steam con Proton, Heroic (Epic/GOG), Lutris, ProtonUp-Qt, y juegos libres nativos (SuperTuxKart, SuperTux, Luanti, Pingus, Frozen Bubble) | Solo lo que funciona en Linux. Enlaces a ProtonDB y a la lista de juegos con antitrampas para no comprar algo que no va |
| Para quien viene de Windows | Barra y menú como Windows, Win+E, Win+D, Win+L, Ctrl+Mayús+Esc, fuentes compatibles con Calibri/Cambria y tabla de equivalencias en la Bienvenida | Para no perderse el primer día |
| Idioma | Español (España) por defecto | Se puede cambiar en el instalador |

### Hardware y virtualización

- **Arranque**: ISO híbrida que arranca en BIOS (isolinux) y UEFI (GRUB), y
  sirve igual grabada en un DVD que en un USB (`dd`, Ventoy, Rufus en modo DD,
  balenaEtcher).
- **Secure Boot**: usa el `shim` y el GRUB firmados por Debian, así que arranca
  con Secure Boot activado sin desactivar nada.
- **Firmware**: Wi‑Fi Intel/Realtek/Atheros/Broadcom/MediaTek, gráficas
  AMD/Intel/NVIDIA (driver libre `nouveau`), sonido Intel SOF y microcódigo de
  CPU Intel y AMD.
- **Máquinas virtuales**: agentes para QEMU/KVM/virt-manager/GNOME Boxes
  (`spice-vdagent`, `qemu-guest-agent`), VMware (`open-vm-tools-desktop`) y
  Hyper-V (`hyperv-daemons`). Con VirtualBox funciona con los drivers que ya
  trae el kernel (`vboxvideo`, `vboxguest`).
- **Poca RAM**: swap comprimido en memoria (zram) activado por defecto.

### Limitaciones (para ser claros)

- **Solo x86-64 (amd64).** No arranca en ARM: ni Raspberry Pi ni Mac con chip
  Apple. Una versión para arm64 sería otra compilación distinta.
- **NVIDIA**: por defecto se usa el driver libre `nouveau`. El propietario se
  instala con un clic desde la Bienvenida ("Drivers de la tarjeta gráfica"),
  con conexión a Internet.
- **Programas de Windows**: Bottles (Wine) ejecuta muchos programas, pero no
  todos. Suelen fallar los juegos con antitrampas (Valorant, Fortnite…), Adobe
  (Photoshop, Premiere) y Microsoft Office completo. Para Office hay
  LibreOffice o la versión web de Microsoft 365.
- **Los packs de la Bienvenida necesitan Internet**: no caben en la ISO (Wine,
  Java, Node.js y SuperTuxKart suman más de 2 GB).
- **VirtualBox**: el portapapeles compartido y las carpetas compartidas
  necesitan las *Guest Additions* de Oracle, que Debian no distribuye.
- **Menú de GRUB del sistema instalado**: pone "Debian GNU/Linux" y no "Marchan".
  Es a propósito: el GRUB firmado para Secure Boot solo busca su configuración
  en `/EFI/debian`. Si se cambiase el nombre, los equipos con Secure Boot no
  arrancarían tras la primera actualización de GRUB.
- **Instalador**: Calamares tiene un aspecto Qt claro que no casa del todo con
  el escritorio oscuro, y en el esquema de particiones la del sistema aparece
  como "Debian" (por el mismo motivo de Secure Boot).
- **Solo probado en máquinas virtuales** (QEMU con BIOS, UEFI y UEFI con
  Secure Boot). En hardware real puede haber problemas que aquí no se han visto.
- Un equipo con hardware muy nuevo puede necesitar un kernel más reciente
  (`linux-image-amd64` de `trixie-backports`).

## Comparación con Linux Mint

En [docs/COMPARACION.md](docs/COMPARACION.md) está la comparación con LMDE 7
en la misma máquina virtual, incluido lo que Mint hace mejor.

## Requisitos

- CPU de arquitectura x86-64 de 64 bits
- 2 GB de RAM (recomendado 4 GB para mejor rendimiento)
- 20 GB de disco recomendado para uso diario (80GB)
- USB de 4 GB o más para la imagen para mas seguridad pero el espacio minimo es menor.

## Probar e instalar

1. Descarga la ISO desde *Releases* o compílala tú (ver abajo).
2. Grábala en un USB:
   ```sh
   sudo dd if=marchan-linux-13-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress oflag=sync
   ```
   (cambia `/dev/sdX` por tu USB, no por tu disco). En Windows sirven Rufus en
   **modo DD** o balenaEtcher.
3. Arranca desde el USB. Entra directamente en el escritorio en vivo
   (usuario `marchan`, contraseña `live`).
4. Haz doble clic en **"Instalar Marchan Linux"** en el escritorio.

En el menú de arranque, **"Marchan Linux - modo seguro (gráficos básicos)"**
arranca con `nomodeset`. Es para cuando la pantalla se queda en negro con
gráficas problemáticas.

### En una máquina virtual

| Hipervisor | Ajustes recomendados |
|---|---|
| virt-manager / GNOME Boxes | Vídeo *Virtio* o *QXL*, 4 GB de RAM, firmware UEFI o BIOS |
| VirtualBox | Tipo "Debian (64-bit)", controlador gráfico *VMSVGA*, activar EFI opcional |
| VMware Workstation/Player | "Debian 12.x 64-bit" o posterior |
| Hyper-V | VM de **Generación 2**, con Secure Boot y la plantilla "Microsoft UEFI Certificate Authority" |

## Compilar la ISO

Con Docker (en cualquier Linux, incluido Ubuntu):

```sh
./build.sh
```

Sin Docker, en Debian 13:

```sh
sudo apt install live-build
sudo ./build.sh --native
```

La ISO queda en `out/marchan-linux-13-amd64.hybrid.iso`, junto a su `.sha256`.
Necesitas unos 25 GB libres y conexión a Internet. Tarda entre 20 y 60 minutos.

### Publicar la ISO en GitHub

La Action `.github/workflows/build-iso.yml` compila la ISO en los servidores de
GitHub y la publica como *release* (unos 45-60 minutos):

- En la pestaña **Actions** > **Compilar y publicar la ISO** > **Run workflow**,
  escribe la versión (por ejemplo `13.0`) y pulsa el botón verde.
- O desde la terminal: `git tag v13.0 && git push origin v13.0`.

El texto de la release está en `docs/RELEASE.md`.

## Estructura del proyecto

```
auto/config                       opciones de live-build (distribución, arranque, ISO)
config/package-lists/             paquetes del sistema
  *.list.chroot                   se instalan en el sistema
  installer-*.list.binary         van al repositorio interno de la ISO (GRUB, shim…)
                                  para que el instalador funcione sin Internet
config/includes.chroot_after_packages/
                                  ficheros que quedan copiados tal cual al sistema
                                  (tema, fondo, LightDM, Calamares, zram…)
config/hooks/normal/              scripts que se ejecutan durante la compilación
config/bootloaders/               imágenes del menú de arranque
assets/                           logo y fondos originales
```

## Licencia

Los scripts y la configuración de este repositorio son software libre bajo
GPL-3.0-or-later. Cada paquete de Debian incluido mantiene su propia licencia.
