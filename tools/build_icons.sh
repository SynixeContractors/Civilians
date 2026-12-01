#!/usr/bin/env bash
# Converts tools/icons/*.svg to addons/maps/ui/icon_<name>_ca.paa (64x64, white on transparent).
# Needs rsvg-convert and hemtt.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/addons/maps/ui"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$out"
for svg in "$root"/tools/icons/*.svg; do
    name="$(basename "$svg" .svg)"
    rsvg-convert -w 64 -h 64 "$svg" -o "$tmp/$name.png"
    rm -f "$out/icon_${name}_ca.paa"
    hemtt utils paa convert "$tmp/$name.png" "$out/icon_${name}_ca.paa"
    echo "icon_${name}_ca.paa"
done
