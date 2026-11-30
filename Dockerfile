# Entorno de compilación reproducible para Marchan Linux.
FROM debian:trixie

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      live-build debootstrap xorriso squashfs-tools mtools dosfstools \
      grub-efi-amd64-bin grub-pc-bin ca-certificates zstd xz-utils \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /build
ENTRYPOINT ["/build/build.sh", "--native"]
