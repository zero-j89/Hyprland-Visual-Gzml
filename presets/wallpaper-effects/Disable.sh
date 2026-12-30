```bash
#!/usr/bin/env bash
# Wallpaper EffectZ - Disable
# Restores the original wallpaper.

set -euo pipefail

QS_DIR="$HOME/.config/quickshell-noctalia"
CACHE_DIR="$HOME/.cache/gzml/wallpaper-effects"

monitor="$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name' | head -n1)"
original_file="$CACHE_DIR/original_${monitor}.txt"

if [[ ! -f "$original_file" ]]; then
    echo "ERROR: Original wallpaper backup not found."
    exit 1
fi

original="$(cat "$original_file")"

if [[ ! -f "$original" ]]; then
    echo "ERROR: Original wallpaper no longer exists: $original"
    exit 1
fi

# Noctalia v5
if command -v noctalia >/dev/null 2>&1 &&
   noctalia msg wallpaper-set "$monitor" "$original" 2>/dev/null; then
    backend="noctalia-v5"

# Noctalia v4
elif command -v qs >/dev/null 2>&1 &&
     qs -p "$QS_DIR" ipc call wallpaper set "$original" "$monitor" 2>/dev/null; then
    backend="noctalia-v4"

# AWWW
elif command -v awww >/dev/null 2>&1; then
    awww img --outputs "$monitor" "$original"
    backend="awww"

else
    echo "ERROR: No supported wallpaper backend found."
    exit 1
fi

if command -v wallust >/dev/null 2>&1; then
    wallust run "$original" -s
fi

rm -f "$original_file"

echo "Original wallpaper restored using $backend"
```