#!/usr/bin/env bash
set -euo pipefail

# Builds a stripped-down libvlc 4.0 + minimal runtime plugins for Vela Player.
# Usage:
#   ./scripts/build-libvlc.sh [install_prefix] [build_dir]

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PREFIX="${1:-${ROOT_DIR}/build-minimal/install}"
BUILD_DIR="${2:-${ROOT_DIR}/build-minimal}"

echo "==> Configuring minimal libvlc 4.0"
echo "    Source : ${ROOT_DIR}"
echo "    Build  : ${BUILD_DIR}"
echo "    Prefix : ${PREFIX}"

meson setup "${BUILD_DIR}" "${ROOT_DIR}" \
    --native-file "${ROOT_DIR}/scripts/meson-minimal.ini" \
    --prefix="${PREFIX}" \
    --libdir=lib \
    ${MESON_EXTRA_ARGS:-}

echo "==> Compiling minimal libvlc 4.0"
meson compile -C "${BUILD_DIR}"

echo "==> Installing to ${PREFIX}"
meson install -C "${BUILD_DIR}"

echo "==> Build summary"
ls -lh "${PREFIX}/lib"/libvlc*.so* 2>/dev/null || true
if [ -d "${PREFIX}/lib/vlc/plugins" ]; then
    echo "    Plugins count : $(find "${PREFIX}/lib/vlc/plugins" -name '*.so' | wc -l)"
    echo "    Plugins size  : $(du -sh "${PREFIX}/lib/vlc/plugins" | cut -f1)"
fi
