#!/bin/bash
set -euo pipefail

ROOT="${1:?Recovery root directory required}"
DEVICE="$(cd "$(dirname "$0")/.." && pwd)"
PAYLOAD="$DEVICE/prebuilt/crypto-hal-local"
MANIFEST="$DEVICE/crypto-hal-files.sha256"

# Validate every file before changing the recovery staging root.
(cd "$PAYLOAD" && sha256sum -c "$MANIFEST")

while read -r hash rel; do
    case "$rel" in
        vendor/bin/*) mode=0755 ;;
        vendor/lib64/*.so|vendor/lib64/hw/*.so|vendor/lib64/roadstr-crypto/libc++.so) mode=0644 ;;
        *) echo "Unexpected crypto payload path: $rel" >&2; exit 1 ;;
    esac
    if [[ "$rel" == *..* || ! -f "$PAYLOAD/$rel" ]]; then
        echo "Invalid crypto payload path: $rel" >&2; exit 1
    fi
    if [[ -e "$ROOT/$rel" || -L "$ROOT/$rel" ]]; then
        if [[ -L "$ROOT/$rel" ]] || ! cmp -s "$PAYLOAD/$rel" "$ROOT/$rel"; then
            echo "Refusing to overwrite unrelated recovery file: $rel" >&2
            exit 1
        fi
    fi
done < "$MANIFEST"

while read -r hash rel; do
    case "$rel" in vendor/bin/*) mode=0755 ;; *) mode=0644 ;; esac
    install -D -m "$mode" "$PAYLOAD/$rel" "$ROOT/$rel"
done < "$MANIFEST"

echo "roadstr: Verified Qualcomm crypto diagnostic payload installed"
