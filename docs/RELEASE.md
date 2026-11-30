Primera versión de **Marchan Linux**, basada en Debian 13 "trixie", con escritorio Cinnamon en español.

## Descarga

`marchan-linux-13-amd64.hybrid.iso` (≈2 GB). Compruébala con el fichero `.sha256`:

```sh
sha256sum -c marchan-linux-13-amd64.hybrid.iso.sha256
```

Grábala en un USB de 4 GB o más con **balenaEtcher** o **Rufus en modo DD** (Windows), o con `dd` (Linux). Arranca desde el USB: entra en el escritorio de prueba (usuario `marchan`, contraseña `live`) y haz doble clic en **"Instalar Marchan Linux"**.

## Qué trae

- Arranque en BIOS y UEFI, también con **Secure Boot** activado.
- Instalador gráfico que funciona **sin Internet**.
- Escritorio limpio (barra centrada, sin iconos) y fondos propios de Marchan en 4K.
- Firefox, LibreOffice, VLC, códecs, Timeshift, git, gcc/g++, Python, GameMode y MangoHud.
- Tienda de aplicaciones con **Flathub y Snap** (las mismas apps que la de Ubuntu).
- Bienvenida con packs de un clic: programación (VS Code oficial, Node.js, Java, Podman, Distrobox), gaming (Steam con Proton, Heroic, Lutris, ProtonUp-Qt), juegos libres nativos y programas de Windows (Bottles).
- Atajos y equivalencias para quien viene de Windows.
- `fastfetch` (y `neofetch`) con el logo de Marchan.

## Limitaciones

- Solo PC de 64 bits (amd64). No vale para ARM (Raspberry Pi, Mac con chip Apple).
- **Solo se ha probado en máquinas virtuales** (QEMU, BIOS/UEFI/Secure Boot). En hardware real puede haber problemas.
- No todos los programas de Windows funcionan con Bottles (antitrampas, Adobe, Office completo suelen fallar).
- El menú de GRUB del sistema instalado pone "Debian": es obligatorio para que Secure Boot siga funcionando.

Más detalles en el [README](../../blob/ccr-4cd539a5-8r9lo1/README.md) y en la [comparación con Linux Mint](../../blob/ccr-4cd539a5-8r9lo1/docs/COMPARACION.md).
