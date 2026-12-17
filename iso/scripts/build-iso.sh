#!/usr/bin/env bash
set -euo pipefail

# Build Orbit OS Live/Install ISOs
# Usage: build-iso.sh [cosmic|wm|all]   (default: all)
EDITION="${1:-all}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ISO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
BASE_PROFILE="${ISO_DIR}/configs/archiso-profile"
WM_OVERLAY="${ISO_DIR}/configs/wm-overlay"
OUT_DIR="${ISO_DIR}/out"

if [[ $EUID -ne 0 ]]; then
    echo "Running mkarchiso via sudo..."
    exec sudo "$0" "$@"
fi

mkdir -p /repo/iso "${OUT_DIR}"
ln -sfn "${ISO_DIR}/custom-repo" /repo/iso/custom-repo

build_edition() {
    local name="$1"
    local work_dir="${ISO_DIR}/work-${name}"
    local stage_dir="${ISO_DIR}/stage-${name}"

    echo "=========================================="
    echo " Building Orbit OS (${name} edition)"
    echo "=========================================="

    rm -rf "${work_dir}" "${stage_dir}"
    cp -a "${BASE_PROFILE}" "${stage_dir}"

    if [[ "${name}" == "wm" ]]; then
        cp -a "${WM_OVERLAY}/." "${stage_dir}/"
    fi

    mkarchiso -v -w "${work_dir}" -o "${OUT_DIR}" "${stage_dir}"
    rm -rf "${work_dir}" "${stage_dir}"
}

case "${EDITION}" in
    cosmic)
        build_edition cosmic
        ;;
    wm)
        build_edition wm
        ;;
    all)
        build_edition cosmic
        build_edition wm
        ;;
    *)
        echo "Usage: $0 [cosmic|wm|all]" >&2
        exit 1
        ;;
esac

echo ""
echo "ISO(s) built successfully in: ${OUT_DIR}"
ls -lh "${OUT_DIR}"/*.iso
