#!/usr/bin/env bash
# Wallpaper EffectZ - Vignette Black
# Supports Noctalia v4, Noctalia v5, AWWW and standalone ImageMagick.

set -euo pipefail

QS_DIR="$HOME/.config/quickshell-noctalia"
IDIR="$HOME/.config/swaync/images"
CACHE_DIR="$HOME/.cache/gzml/wallpaper-effects"

mkdir -p "$CACHE_DIR"

notify() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u normal -i "$IDIR/ja.png" "Wallpaper EffectZ" "$1"
    fi
}

backend=""
monitor=""

if command -v hyprctl >/dev/null 2>&1; then
    monitor="$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name' | head -n1)"
fi

# Noctalia v5
if command -v noctalia >/dev/null 2>&1 && [[ -n "$monitor" ]]; then
    if original="$(noctalia msg wallpaper-get "$monitor" 2>/dev/null)" &&
       [[ -f "$original" ]]; then
        backend="noctalia-v5"
    fi
fi

# Noctalia v4
if [[ -z "$backend" ]] && command -v qs >/dev/null 2>&1 && [[ -n "$monitor" ]]; then
    if original="$(qs -p "$QS_DIR" ipc call wallpaper get "$monitor" 2>/dev/null | tail -n1)" &&
       [[ -f "$original" ]]; then
        backend="noctalia-v4"
    fi
fi

# AWWW
if [[ -z "$backend" ]] && command -v awww >/dev/null 2>&1; then
    echo "AWWW detected, but its original wallpaper path cannot be reliably retrieved."
    echo "Use an explicit input image with standalone mode."
    exit 1
fi

# Standalone ImageMagick
if [[ -z "$backend" ]]; then
    if [[ $# -lt 1 || ! -f "$1" ]]; then
        echo "Usage: VignetteBlack.sh ORIGINAL_IMAGE"
        exit 1
    fi
    original="$1"
    backend="standalone"
fi

original_file="$CACHE_DIR/original_${monitor:-standalone}.txt"
output="$CACHE_DIR/vignette_black_${monitor:-standalone}.png"

if [[ "$original" != "$CACHE_DIR/"* ]]; then
    printf '%s\n' "$original" > "$original_file"
fi

magick "$original" -background black -vignette 0x35 "$output"

[[ -s "$output" ]] || {
    notify "Failed to create Vignette Black effect"
    exit 1
}

case "$backend" in
    noctalia-v5)
        noctalia msg wallpaper-set "$monitor" "$output"
        ;;
    noctalia-v4)
        qs -p "$QS_DIR" ipc call wallpaper set "$output" "$monitor"
        ;;
    standalone)
        echo "Created: $output"
        ;;
esac

if command -v wallust >/dev/null 2>&1; then
    wallust run "$output" -s
fi

notify "Vignette Black applied"
echo "Vignette Black applied using $backend"
