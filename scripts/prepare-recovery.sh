#!/bin/bash

set -euo pipefail

ROOT="${1:?Recovery root directory required}"

SYSTEM_VINTF="$ROOT/system/etc/vintf/manifest"
VENDOR_VINTF="$ROOT/vendor/etc/vintf/manifest"

mkdir -p "$VENDOR_VINTF"

for fragment in \
    boot-service.qti.xml \
    android.hardware.health-service.example.xml
do
    if [ -f "$SYSTEM_VINTF/$fragment" ]; then
        mv -f "$SYSTEM_VINTF/$fragment" \
              "$VENDOR_VINTF/$fragment"
    elif [ ! -f "$VENDOR_VINTF/$fragment" ]; then
        echo "ERROR: Missing VINTF fragment: $fragment" >&2
        exit 1
    fi
done

echo "roadstr: Recovery VINTF fragments prepared"

# Synchronize combined SELinux contexts after ramdisk preparation.
CONTEXTS_TEXT="${2:?Combined text contexts required}"
CONTEXTS_BIN="${3:?Combined binary contexts required}"

install -m 0644 "$CONTEXTS_TEXT" "$ROOT/file_contexts"
install -m 0644 "$CONTEXTS_BIN" "$ROOT/file_contexts.bin"

cmp "$CONTEXTS_TEXT" "$ROOT/file_contexts"
cmp "$CONTEXTS_BIN" "$ROOT/file_contexts.bin"

echo "roadstr: Recovery SELinux contexts synchronized"

# Package the audited Qualcomm crypto HAL diagnostic payload.
bash "$(dirname "$0")/stage-crypto-hal.sh" "$ROOT"
