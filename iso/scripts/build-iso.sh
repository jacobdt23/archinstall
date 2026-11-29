#!/usr/bin/env bash
set -euo pipefail

# Build the Orbit OS Live/Install ISO (Hyprland + Qtile, no COSMIC)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ISO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
WORK_DIR="${ISO_DIR}/work"
OUT_DIR="${ISO_DIR}/out"

if [[ $EUID -ne 0 ]]; then
    echo "Running mkarchiso via sudo..."
    exec sudo "$0" "$@"
fi

mkdir -p /repo/iso
ln -sfn "${ISO_DIR}/custom-repo" /repo/iso/custom-repo

rm -rf "${WORK_DIR}"
mkdir -p "${OUT_DIR}"

mkarchiso -v -w "${WORK_DIR}" -o "${OUT_DIR}" "${ISO_DIR}/configs/archiso-profile"
echo ""
echo "ISO built successfully in: ${OUT_DIR}"
ls -lh "${OUT_DIR}"/*.iso
