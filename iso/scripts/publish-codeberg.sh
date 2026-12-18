#!/usr/bin/env bash
set -euo pipefail

# Publish built Orbit OS ISOs from iso/out/ to a Codeberg Release
# Usage:
#   CODEBERG_TOKEN=<token> ./iso/scripts/publish-codeberg.sh [tag]
# Example:
#   CODEBERG_TOKEN=xxxx ./iso/scripts/publish-codeberg.sh v1.0.2

if [[ -z "${CODEBERG_TOKEN:-}" ]]; then
    echo "Error: CODEBERG_TOKEN is not set." >&2
    echo "Create one at https://codeberg.org/user/settings/applications (scope: write:repository)" >&2
    echo "Then run: CODEBERG_TOKEN=<your-token> $0 [tag]" >&2
    exit 1
fi

TAG="${1:-v1.0.2}"
REPO="jacobdt23/archinstall"
API_URL="https://codeberg.org/api/v1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="$(cd "${SCRIPT_DIR}/../out" && pwd)"

shopt -s nullglob
ISOS=("${OUT_DIR}"/*.iso)
if [[ ${#ISOS[@]} -eq 0 ]]; then
    echo "Error: No .iso files found in ${OUT_DIR}" >&2
    exit 1
fi

echo "Computing SHA-256 checksums..."
(cd "${OUT_DIR}" && sha256sum *.iso > SHA256SUMS)
SHA_LINES="$(cat "${OUT_DIR}/SHA256SUMS")"

# Check if release for TAG already exists; if so, reuse it, else create it
REL_ID=$(curl -s -H "Authorization: token ${CODEBERG_TOKEN}" \
    "${API_URL}/repos/${REPO}/releases/tags/${TAG}" | jq -r '.id // empty')

if [[ -z "${REL_ID}" ]]; then
    echo "Creating Codeberg release ${TAG}..."
    BODY=$(jq -n \
        --arg tag "${TAG}" \
        --arg name "Orbit OS ${TAG} (COSMIC + WM Editions)" \
        --arg body "Orbit OS Live/Install ISOs (CachyOS EACv2 + SDDM Wayland + Calamares + Timeshift Btrfs):\n- **COSMIC Edition** (\`orbit-os-cosmic\`)\n- **WM Edition** (\`orbit-os-wm\`: Hyprland + Qtile)\n\n### Checksums (SHA-256)\n\`\`\`\n${SHA_LINES}\n\`\`\`" \
        '{tag_name: $tag, target_commitish: "main", name: $name, body: $body, draft: false, prerelease: false}')

    REL_ID=$(curl -fsS -X POST \
        -H "Authorization: token ${CODEBERG_TOKEN}" \
        -H "Content-Type: application/json" \
        -d "${BODY}" \
        "${API_URL}/repos/${REPO}/releases" | jq -r '.id')
else
    echo "Using existing Codeberg release ${TAG} (id=${REL_ID})..."
fi

for ISO_PATH in "${ISOS[@]}"; do
    BASE="$(basename "${ISO_PATH}")"
    # Rename legacy orbit-os-1.0.0 filename to orbit-os-cosmic-1.0.0 on upload
    UPLOAD_NAME="${BASE/#orbit-os-1./orbit-os-cosmic-1.}"
    echo "Uploading ${BASE} as ${UPLOAD_NAME}..."
    curl --fail --progress-bar -X POST \
        -H "Authorization: token ${CODEBERG_TOKEN}" \
        -F "attachment=@${ISO_PATH}" \
        "${API_URL}/repos/${REPO}/releases/${REL_ID}/assets?name=${UPLOAD_NAME}" > /dev/null
    echo "Uploaded ${UPLOAD_NAME}"
done

echo "Uploading SHA256SUMS..."
curl -fsS -X POST \
    -H "Authorization: token ${CODEBERG_TOKEN}" \
    -F "attachment=@${OUT_DIR}/SHA256SUMS" \
    "${API_URL}/repos/${REPO}/releases/${REL_ID}/assets?name=SHA256SUMS" > /dev/null

echo ""
echo "Done! View release at: https://codeberg.org/${REPO}/releases/tag/${TAG}"
