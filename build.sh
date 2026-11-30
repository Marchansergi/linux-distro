#!/bin/sh
# Compila la ISO de Marchan Linux.
#
#   ./build.sh            -> usa Docker si está disponible (recomendado)
#   sudo ./build.sh --native  -> compila directamente (requiere Debian 13 con live-build)
#   ./build.sh --clean    -> borra los restos de compilaciones anteriores
#
# Resultado: out/marchan-linux-13-amd64.hybrid.iso (+ .sha256)
set -eu

cd "$(dirname "$0")"
ROOT="$(pwd)"

# Borra restos de compilaciones anteriores. Conserva cache/ (paquetes ya
# descargados) salvo que se pida --clean.
clean() {
	lb clean >/dev/null 2>&1 || true
	rm -rf chroot binary .build local build.log *.iso *.contents *.files *.packages
	rm -f config/binary config/bootstrap config/chroot config/common config/source
	if [ "${1:-}" = "all" ]; then
		lb clean --purge >/dev/null 2>&1 || true
		rm -rf cache out
	fi
}

native() {
	if [ "$(id -u)" -ne 0 ]; then
		echo "Error: la compilación nativa necesita root (sudo ./build.sh --native)." >&2
		exit 1
	fi
	command -v lb >/dev/null 2>&1 || { echo "Error: falta live-build (apt install live-build)." >&2; exit 1; }

	clean
	lb config
	lb build 2>&1 | tee build.log

	ISO="$(ls -1 marchan-linux-13-amd64.hybrid.iso 2>/dev/null || true)"
	if [ -z "$ISO" ]; then
		echo "Error: no se generó la ISO; revisa build.log" >&2
		exit 1
	fi
	mkdir -p out
	mv "$ISO" out/
	(cd out && sha256sum "$ISO" > "$ISO.sha256")
	echo
	echo "ISO lista: $ROOT/out/$ISO"
	cat "out/$ISO.sha256"
}

case "${1:-}" in
	--native) native ;;
	--clean)  clean all ;;
	"")
		if command -v docker >/dev/null 2>&1; then
			docker build -t marchan-builder .
			docker run --rm --privileged -v "$ROOT":/build marchan-builder
		else
			echo "Docker no está disponible. Usa: sudo ./build.sh --native (en Debian 13)" >&2
			exit 1
		fi
		;;
	*) echo "Uso: $0 [--native|--clean]" >&2; exit 2 ;;
esac
