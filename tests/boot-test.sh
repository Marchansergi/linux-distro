#!/bin/sh
# Arranca la ISO en QEMU y guarda capturas de pantalla periódicas.
#   tests/boot-test.sh <iso> <bios|uefi|secureboot> <dir-salida> [segundos]
# Usa KVM si existe; si no, emulación por software (mucho más lenta).
set -eu
ISO="$1"; MODE="$2"; OUT="$3"; SECS="${4:-600}"
mkdir -p "$OUT"
OVMF=/usr/share/OVMF
ACCEL="-accel tcg,thread=multi"
[ -e /dev/kvm ] && ACCEL="-accel kvm -cpu host"

FW=""
case "$MODE" in
	bios) ;;
	uefi)
		cp "$OVMF/OVMF_VARS_4M.fd" "$OUT/vars.fd"
		FW="-drive if=pflash,format=raw,readonly=on,file=$OVMF/OVMF_CODE_4M.fd -drive if=pflash,format=raw,file=$OUT/vars.fd" ;;
	secureboot)
		cp "$OVMF/OVMF_VARS_4M.ms.fd" "$OUT/vars.fd"
		FW="-machine q35,smm=on -global driver=cfi.pflash01,property=secure,value=on -drive if=pflash,format=raw,unit=0,readonly=on,file=$OVMF/OVMF_CODE_4M.secboot.fd -drive if=pflash,format=raw,unit=1,file=$OUT/vars.fd" ;;
	*) echo "modo desconocido: $MODE" >&2; exit 2 ;;
esac

MON="$OUT/monitor.sock"
rm -f "$MON"
# shellcheck disable=SC2086
qemu-system-x86_64 $ACCEL $FW -smp 4 -m 4096 \
	-cdrom "$ISO" -boot d -vga virtio -display none \
	-serial file:"$OUT/serial.log" \
	-monitor unix:"$MON",server,nowait -daemonize -pidfile "$OUT/qemu.pid"

i=0
while [ "$i" -lt "$SECS" ]; do
	sleep 30; i=$((i+30))
	printf 'screendump %s/shot-%04d.ppm\n' "$OUT" "$i" | socat - UNIX-CONNECT:"$MON" >/dev/null 2>&1 || break
done
kill "$(cat "$OUT/qemu.pid")" 2>/dev/null || true
