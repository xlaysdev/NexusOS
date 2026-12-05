#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo: sudo ./scripts/build-iso.sh" >&2
  exit 1
fi
lb config \
  --mode debian \
  --distribution trixie \
  --mirror-bootstrap "http://deb.debian.org/debian/" \
  --mirror-chroot "http://deb.debian.org/debian/" \
  --mirror-chroot-security "https://security.debian.org/debian-security/" \
  --mirror-binary "http://deb.debian.org/debian/" \
  --mirror-binary-security "https://security.debian.org/debian-security/" \
  --security false \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --bootappend-live "boot=live components quiet splash" \
  --firmware-chroot true \
  --firmware-binary true \
  --apt-recommends true \
  --iso-application "NexusOS" \
  --iso-publisher "NexusOS Project" \
  --iso-volume "NEXUSOS_TRIXIE"
lb build
ISO="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
if [[ -z "$ISO" ]]; then
  echo "live-build finished but no ISO was found in the repository root." >&2
  exit 2
fi
sha256sum "$ISO" > SHA256SUMS
echo "Built: $ISO"
cat SHA256SUMS
