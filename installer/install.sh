
#!/usr/bin/env bash

set -Eeuo pipefail

APP_NAME="GZML Visual Tools"
INSTALL_DIR="$HOME/.local/share/gzml-visual-tools"
CONFIG_DIR="$HOME/.config/gzml-visual-tools"
BIN_DIR="$HOME/.local/bin"

# This installer lives in the repository's scripts/ directory.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

NOCTALIA_REPO="https://github.com/noctalia-dev/noctalia.git"
HYPRIMATE_REPO="https://github.com/JustinBacher/hyprimate"
TEMP_BUILD_DIR=""

cleanup() {
    if [[ -n "$TEMP_BUILD_DIR" && -d "$TEMP_BUILD_DIR" ]]; then
        rm -rf "$TEMP_BUILD_DIR"
    fi
}
trap cleanup EXIT

say() { printf '\n%s\n' "$*"; }
fail() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

install_missing_packages() {
    local -a requested=("$@")
    local -a missing=()
    local pkg

    for pkg in "${requested[@]}"; do
        if ! pacman -Qq "$pkg" >/dev/null 2>&1; then
            missing+=("$pkg")
        fi
    done

    if (( ${#missing[@]} == 0 )); then
        echo "All requested packages are already installed."
        return 0
    fi

    echo "Installing missing packages:"
    printf '  - %s\n' "${missing[@]}"
    sudo pacman -S --needed "${missing[@]}"
}

prompt_yes_no() {
    local prompt="$1"
    local answer
    read -r -p "$prompt [y/N]: " answer
    [[ "$answer" =~ ^([yY]|[yY][eE][sS])$ ]]
}

install_noctalia_v5() {
    local build_root
    build_root="$(mktemp -d "${TMPDIR:-/tmp}/gzml-noctalia.XXXXXX")"
    TEMP_BUILD_DIR="$build_root"

    say "Installing Noctalia v5 from the official upstream repository..."

    local -a noctalia_packages=(
        meson just ninja
        wayland wayland-protocols
        libglvnd freetype2 fontconfig
        cairo pango harfbuzz
        libxkbcommon glib2
        libsecret libsodium
        sdbus-cpp libpipewire wireplumber polkit
        pam curl libwebp libjxl libsndfile librsvg
        libqalculate libxml2
        md4c tomlplusplus libical
        nlohmann-json stb jemalloc
    )
    install_missing_packages "${noctalia_packages[@]}"

    git clone --branch main "$NOCTALIA_REPO" "$build_root/noctalia"
    cd "$build_root/noctalia"

    # Upstream's default Meson prefix is /usr/local.
    just configure release
    just build release
    sudo just install release

    [[ -x /usr/local/bin/noctalia ]] || fail "Noctalia binary was not installed at /usr/local/bin/noctalia."
    [[ -d /usr/local/share/noctalia/assets ]] || fail "Noctalia runtime assets are missing from /usr/local/share/noctalia/assets."
    [[ -x /usr/local/libexec/noctalia/noctalia-pam-helper ]] || fail "Noctalia PAM helper is missing from /usr/local/libexec/noctalia/."

    say "Noctalia v5 build and system-wide installation verified."
    say "Installed executable: /usr/local/bin/noctalia"

    cd "$SCRIPT_DIR"
    rm -rf "$TEMP_BUILD_DIR"
    TEMP_BUILD_DIR=""
}

install_optional_wallpaper_tool() {
    local choice="$1"

    case "$choice" in
        imagemagick)
            install_missing_packages imagemagick
            command -v magick >/dev/null 2>&1 || fail "ImageMagick package installed, but the magick command was not found."
            ;;
        awww)
            install_missing_packages awww
            command -v awww >/dev/null 2>&1 || fail "awww package installed, but the awww command was not found."
            command -v awww-daemon >/dev/null 2>&1 || fail "awww package installed, but awww-daemon was not found."
            ;;
        *)
            fail "Internal error: unknown wallpaper package selection '$choice'."
            ;;
    esac
}

choose_wallpaper_tools() {
    local have_magick=0
    local have_awww=0
    local answer

    command -v magick >/dev/null 2>&1 && have_magick=1
    if command -v awww >/dev/null 2>&1 && command -v awww-daemon >/dev/null 2>&1; then
        have_awww=1
    fi

    if (( have_magick )); then
        echo "ImageMagick is already installed; it will not be reinstalled."
    fi
    if (( have_awww )); then
        echo "awww is already installed; it will not be reinstalled."
    fi

    if (( have_magick && have_awww )); then
        echo "Both optional wallpaper tools are already installed."
        return 0
    fi

    if (( ! have_magick && ! have_awww )); then
        say "Noctalia v5 was declined. Choose the optional wallpaper tool(s) to install:"
        echo "  1) ImageMagick only"
        echo "  2) awww only"
        echo "  3) Both"
        echo "  4) Neither"
        read -r -p "Selection [1-4]: " answer
        case "$answer" in
            1) install_optional_wallpaper_tool imagemagick ;;
            2) install_optional_wallpaper_tool awww ;;
            3)
                install_optional_wallpaper_tool imagemagick
                install_optional_wallpaper_tool awww
                ;;
            4) echo "No optional wallpaper tools selected." ;;
            *) fail "Invalid selection. Re-run the installer and choose 1, 2, 3, or 4." ;;
        esac
        return 0
    fi

    if (( ! have_magick )); then
        echo "ImageMagick is missing."
        if prompt_yes_no "Install ImageMagick?"; then
            install_optional_wallpaper_tool imagemagick
        fi
    fi

    if (( ! have_awww )); then
        echo "awww is missing."
        if prompt_yes_no "Install awww?"; then
            install_optional_wallpaper_tool awww
        fi
    fi
}

install_hyprimate() {
    local hyprland_version
    local gcc_version
    local minimum_version="0.57"
    local minimum_gcc="16"

    say "Preparing Hyprland Plugin Manager and Hyprimate..."

    local -a hyprimate_packages=(
        hyprpm git ninja pkgconf gcc libpng nlohmann-json
    )
    if ! install_missing_packages "${hyprimate_packages[@]}"; then
        echo "WARNING: Could not install the Hyprimate build dependencies."
        return 1
    fi

    command -v hyprpm >/dev/null 2>&1 || {
        echo "WARNING: hyprpm is still unavailable after installing the Arch hyprpm package."
        return 1
    }

    if ! hyprctl version >/dev/null 2>&1; then
        echo "WARNING: No active Hyprland session was detected. Hyprimate setup requires a running Hyprland session."
        return 1
    fi

    hyprland_version="$(hyprctl version 2>/dev/null | sed -n '1s/^Hyprland \([0-9][0-9.]*\).*/\1/p')"
    if [[ -z "$hyprland_version" ]] || [[ "$(printf '%s\n' "$minimum_version" "$hyprland_version" | sort -V | head -n1)" != "$minimum_version" ]]; then
        echo "WARNING: Hyprimate requires Hyprland 0.57 or newer; detected '${hyprland_version:-unknown}'."
        return 1
    fi

    gcc_version="$(g++ -dumpfullversion -dumpversion 2>/dev/null || true)"
    if [[ -z "$gcc_version" ]] || [[ "$(printf '%s\n' "$minimum_gcc" "$gcc_version" | sort -V | head -n1)" != "$minimum_gcc" ]]; then
        echo "WARNING: Hyprimate requires GCC 16 or newer; detected '${gcc_version:-unknown}'."
        return 1
    fi

    echo "Updating Hyprland headers and registered plugins before adding Hyprimate..."
    if ! hyprpm update; then
        echo "WARNING: Initial 'hyprpm update' failed; Hyprimate was not added."
        return 1
    fi

    if ! hyprpm list 2>/dev/null | grep -qi 'hyprimate'; then
        echo "Adding Hyprimate from its official upstream repository..."
        if ! hyprpm add "$HYPRIMATE_REPO"; then
            echo "WARNING: hyprpm could not add the Hyprimate repository."
            return 1
        fi
    else
        echo "Hyprimate is already registered with hyprpm."
    fi

    echo "Enabling Hyprimate..."
    if ! hyprpm enable hyprimate; then
        echo "WARNING: hyprpm could not enable Hyprimate."
        return 1
    fi

    # Run the updater again now that Hyprimate is registered/enabled, then load it.
    echo "Updating Hyprimate against the currently installed/running Hyprland build..."
    if ! hyprpm update; then
        echo "WARNING: The post-install 'hyprpm update' failed. Hyprimate may not be built for this Hyprland version."
        return 1
    fi

    echo "Reloading Hyprland plugins..."
    if ! hyprpm reload; then
        echo "WARNING: 'hyprpm reload' failed; Hyprimate may not be loaded in the current session."
        return 1
    fi

    if ! hyprpm list 2>/dev/null | grep -qi 'hyprimate'; then
        echo "WARNING: Hyprimate did not appear in 'hyprpm list' after installation."
        return 1
    fi

    say "Hyprimate repository, update, enable, and reload steps completed."
    return 0
}

say "Installing $APP_NAME..."

command -v pacman >/dev/null 2>&1 || fail "This installer currently supports Arch-based systems only."

[[ -d "$SCRIPT_DIR/assets" ]] || fail "Missing source directory: $SCRIPT_DIR/assets"
[[ -d "$SCRIPT_DIR/presets" ]] || fail "Missing source directory: $SCRIPT_DIR/presets"
[[ -f "$SCRIPT_DIR/gzml-tray.py" ]] || fail "Missing source file: $SCRIPT_DIR/gzml-tray.py"

INSTALL_NOCTALIA=0
if prompt_yes_no "Download, build, and install Noctalia v5 from the official upstream source into /usr/local?"; then
    INSTALL_NOCTALIA=1
fi

say "Installing GZML Visual Tools and Hyprimate dependencies..."

BASE_PACKAGES=(
    python python-gobject gtk3 libappindicator-gtk3 jq libnotify
)
install_missing_packages "${BASE_PACKAGES[@]}"

if ! install_hyprimate; then
    echo
    echo "WARNING: GZML Visual Tools can still be installed, but Hyprimate setup did not complete."
    echo "Review the message above, fix the reported requirement, then run:"
    echo "  hyprpm update"
    echo "  hyprpm enable hyprimate"
    echo "  hyprpm update"
    echo "  hyprpm reload"
fi

if (( INSTALL_NOCTALIA )); then
    # No ImageMagick or awww installation/check is performed on this branch.
    install_noctalia_v5
else
    choose_wallpaper_tools
fi

if ! command -v wallust >/dev/null 2>&1; then
    say "WARNING: wallust was not found. Wallpaper scripts that use Wallust may not fully update colors."
fi

say "Creating directories..."
mkdir -p "$INSTALL_DIR" "$CONFIG_DIR/hypr" "$BIN_DIR"

say "Copying application files..."
rm -rf "$INSTALL_DIR/assets" "$INSTALL_DIR/presets"
rm -f "$INSTALL_DIR/gzml-tray.py"
cp -a "$SCRIPT_DIR/assets" "$INSTALL_DIR/"
cp -a "$SCRIPT_DIR/presets" "$INSTALL_DIR/"
cp "$SCRIPT_DIR/gzml-tray.py" "$INSTALL_DIR/"

chmod +x "$INSTALL_DIR/gzml-tray.py"
find "$INSTALL_DIR/presets" -type f -name '*.sh' -exec chmod +x {} +

say "Creating launcher..."
cat > "$BIN_DIR/gzml-visual-tools" <<LAUNCHER
#!/usr/bin/env bash
exec "$INSTALL_DIR/gzml-tray.py" "\$@"
LAUNCHER
chmod +x "$BIN_DIR/gzml-visual-tools"

say "Creating generated Hyprland config files..."
if [[ ! -f "$CONFIG_DIR/hypr/animations.lua" ]]; then
    cat > "$CONFIG_DIR/hypr/animations.lua" <<'ANIMATIONS'
-- Generated/managed by GZML Visual Tools.
-- Animation presets selected from the tray will be copied here.
ANIMATIONS
fi

if [[ ! -f "$CONFIG_DIR/hypr/blur.lua" ]]; then
    cat > "$CONFIG_DIR/hypr/blur.lua" <<'BLUR'
-- Generated/managed by GZML Visual Tools.
-- Add this file after your normal Hyprland Lua decoration config:
-- dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")

hl.config({
  decoration = {
    blur = {
      enabled = false,
      size = 2,
      passes = 1,

      new_optimizations = true,
      xray = true,
      ignore_opacity = true,
      special = true,
      popups = true,
    },
  },
})
BLUR
fi

[[ -x "$INSTALL_DIR/gzml-tray.py" ]] || fail "Tray script verification failed."
[[ -x "$BIN_DIR/gzml-visual-tools" ]] || fail "Launcher verification failed."
[[ -d "$INSTALL_DIR/assets" && -d "$INSTALL_DIR/presets" ]] || fail "Copied assets or presets are missing."

say "Launching GZML Visual Tools..."
if pgrep -f '[g]zml-visual-tools' >/dev/null 2>&1; then
    echo "GZML Visual Tools already appears to be running."
else
    setsid -f "$BIN_DIR/gzml-visual-tools" >/dev/null 2>&1
fi

say "Installation complete."
echo "Application: $INSTALL_DIR"
echo "Config:      $CONFIG_DIR"
echo "Launcher:    $BIN_DIR/gzml-visual-tools"

echo
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *)
        echo "WARNING: ~/.local/bin is not currently in PATH."
        echo "Add it to your shell configuration if the launcher is not found."
        echo
        ;;
esac

echo "Add this after your Hyprland animation.lua config file:"
echo

echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/animations.lua")'
echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")'

echo
echo "Add this after your normal Hyprland decoration.lua if you keep it in a separate file:"
echo

echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/animations.lua")'
echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")'

echo
echo "Add this to your Hyprland startup config:"
echo

echo '  hl.exec_cmd("gzml-visual-tools")'

echo
echo "Launch manually with:"
echo

echo "  gzml-visual-tools"
