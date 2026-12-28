
#!/usr/bin/env bash

set -Eeuo pipefail

APP_NAME="GZML Visual Tools"
INSTALL_DIR="$HOME/.local/share/gzml-visual-tools"
CONFIG_DIR="$HOME/.config/gzml-visual-tools"
BIN_DIR="$HOME/.local/bin"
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

prompt_yes_no() {
    local prompt="$1" answer
    read -r -p "$prompt [y/N]: " answer
    [[ "$answer" =~ ^([yY]|[yY][eE][sS])$ ]]
}

# Compare installed Arch package versions with the currently synced repository.
# Existing/current packages are skipped. Missing or outdated packages are only
# installed/updated after the user explicitly agrees.
manage_arch_packages() {
    local purpose="$1"
    shift

    local -a requested=("$@")
    local -a missing=()
    local -a outdated=()
    local -a current=()
    local -a unknown=()
    local pkg installed available missing_skipped=0

    say "Checking $purpose..."

    for pkg in "${requested[@]}"; do
        if ! pacman -Qq "$pkg" >/dev/null 2>&1; then
            missing+=("$pkg")
            continue
        fi

        installed="$(pacman -Q "$pkg" 2>/dev/null | awk '{print $2}')"
        available="$(pacman -Si "$pkg" 2>/dev/null | awk -F ': ' '/^Version[[:space:]]*:/ {print $2; exit}')"

        if [[ -z "$available" ]]; then
            unknown+=("$pkg ($installed; repository version unavailable)")
        elif [[ "$installed" == "$available" ]]; then
            current+=("$pkg ($installed)")
        else
            outdated+=("$pkg ($installed -> $available)")
        fi
    done

    if (( ${#current[@]} )); then
        echo "Already installed and current; skipping:"
        printf '  - %s\n' "${current[@]}"
    fi

    if (( ${#unknown[@]} )); then
        echo "Installed, but repository version could not be checked; leaving unchanged:"
        printf '  - %s\n' "${unknown[@]}"
    fi

    if (( ${#missing[@]} )); then
        echo
        echo "Missing packages required for $purpose:"
        printf '  - %s\n' "${missing[@]}"

        if prompt_yes_no "Install these missing packages?"; then
            sudo pacman -S --needed "${missing[@]}"
        else
            echo "Skipped missing $purpose packages."
            missing_skipped=1
        fi
    fi

    if (( ${#outdated[@]} )); then
        echo
        echo "Installed packages with newer repository versions:"
        printf '  - %s\n' "${outdated[@]}"

        if prompt_yes_no "Update these packages now?"; then
            local -a update_names=()

            for pkg in "${requested[@]}"; do
                if pacman -Qq "$pkg" >/dev/null 2>&1; then
                    installed="$(pacman -Q "$pkg" 2>/dev/null | awk '{print $2}')"
                    available="$(pacman -Si "$pkg" 2>/dev/null | awk -F ': ' '/^Version[[:space:]]*:/ {print $2; exit}')"

                    [[ -n "$available" && "$installed" != "$available" ]] && update_names+=("$pkg")
                fi
            done

            if (( ${#update_names[@]} )); then
                echo "Arch Linux requires a full system sync/upgrade for safe package updates."
                echo "This may update additional system packages beyond the items listed above."
                sudo pacman -Syu --needed "${update_names[@]}"
            fi
        else
            echo "Skipped package updates. Existing installed versions will be kept."
        fi
    fi

    (( missing_skipped == 0 ))
}

install_noctalia_v5() {
    local build_root

    build_root="$(mktemp -d "${TMPDIR:-/tmp}/gzml-noctalia.XXXXXX")"
    TEMP_BUILD_DIR="$build_root"

    say "Preparing Noctalia v5, the optional desktop shell for your Hyprland session."
    echo "Noctalia provides desktop panels/bars, widgets, and desktop controls."
    echo "It complements Hyprland; it does not replace the compositor/window manager."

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

    if ! manage_arch_packages "Noctalia build dependencies" "${noctalia_packages[@]}"; then
        echo "Noctalia build skipped because required dependencies were declined."
        return 1
    fi

    git clone --branch main "$NOCTALIA_REPO" "$build_root/noctalia"
    cd "$build_root/noctalia"

    just configure release
    just build release
    sudo just install release

    [[ -x /usr/local/bin/noctalia ]] || fail "Noctalia binary was not installed at /usr/local/bin/noctalia."
    [[ -d /usr/local/share/noctalia/assets ]] || fail "Noctalia runtime assets are missing from /usr/local/share/noctalia/assets."
    [[ -x /usr/local/libexec/noctalia/noctalia-pam-helper ]] || fail "Noctalia PAM helper is missing from /usr/local/libexec/noctalia/."

    say "Noctalia v5 build and system-wide installation verified."
    echo "Installed executable: /usr/local/bin/noctalia"

    cd "$SCRIPT_DIR"
    rm -rf "$TEMP_BUILD_DIR"
    TEMP_BUILD_DIR=""
}

install_optional_wallpaper_tool() {
    local choice="$1"

    case "$choice" in
        imagemagick)
            manage_arch_packages "ImageMagick wallpaper effects" imagemagick || return 1
            command -v magick >/dev/null 2>&1 || echo "WARNING: magick is still unavailable."
            ;;
        awww)
            manage_arch_packages "awww wallpaper effects" awww || return 1
            command -v awww >/dev/null 2>&1 || echo "WARNING: awww is still unavailable."
            command -v awww-daemon >/dev/null 2>&1 || echo "WARNING: awww-daemon is still unavailable."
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

    (( have_magick )) && echo "ImageMagick is already available; skipping it."
    (( have_awww )) && echo "awww is already available; skipping it."

    if (( have_magick && have_awww )); then
        echo "Both optional wallpaper backends are available."
        return 0
    fi

    if (( ! have_magick && ! have_awww )); then
        say "Noctalia was not selected. Choose an optional wallpaper tool for scripts that use these backends:"
        echo "  1) ImageMagick"
        echo "  2) awww"
        echo "  3) Both"
        echo "  4) Neither"

        read -r -p "Selection [1-4]: " answer

        case "$answer" in
            1) install_optional_wallpaper_tool imagemagick || echo "ImageMagick setup was skipped or incomplete." ;;
            2) install_optional_wallpaper_tool awww || echo "awww setup was skipped or incomplete." ;;
            3)
                install_optional_wallpaper_tool imagemagick || echo "ImageMagick setup was skipped or incomplete."
                install_optional_wallpaper_tool awww || echo "awww setup was skipped or incomplete."
                ;;
            4) echo "No optional wallpaper tools selected." ;;
            *) echo "Invalid selection; skipping optional wallpaper tools." ;;
        esac

        return 0
    fi

    if (( ! have_magick )); then
        echo "ImageMagick is missing."
        if prompt_yes_no "Install ImageMagick for wallpaper effects?"; then
            install_optional_wallpaper_tool imagemagick || echo "ImageMagick setup was skipped or incomplete."
        fi
    fi

    if (( ! have_awww )); then
        echo "awww is missing."
        if prompt_yes_no "Install awww for wallpaper effects?"; then
            install_optional_wallpaper_tool awww || echo "awww setup was skipped or incomplete."
        fi
    fi
}

hyprimate_is_enabled() {
    hyprpm list 2>/dev/null | awk '
        /Plugin hyprimate/ { in_plugin=1; next }
        in_plugin && /Plugin / { in_plugin=0 }
        in_plugin && /enabled: true/ { found=1 }
        END { exit !found }
    '
}

hyprimate_is_loaded() {
    hyprctl plugin list 2>/dev/null | grep -qi 'hyprimate'
}

install_hyprimate() {
    local hyprland_version
    local gcc_version
    local hyprpm_output

    local minimum_version="0.57"
    local minimum_gcc="16"

    say "Checking the Hyprland plugin manager (hyprpm) and Hyprimate."

    local -a hyprimate_packages=(
        hyprpm git ninja pkgconf gcc libpng nlohmann-json
    )

    if ! manage_arch_packages "Hyprimate build requirements" "${hyprimate_packages[@]}"; then
        echo "Hyprimate setup skipped because required build packages were declined."
        return 1
    fi

    if ! command -v hyprpm >/dev/null 2>&1; then
        echo "hyprpm is unavailable; skipping Hyprimate setup."
        return 1
    fi

    if ! command -v hyprctl >/dev/null 2>&1 || ! hyprctl version >/dev/null 2>&1; then
        echo "No active Hyprland session was detected. Hyprimate setup needs a running Hyprland session."
        echo "Run the installer again from inside Hyprland to configure the plugin."
        return 1
    fi

    hyprland_version="$(hyprctl version 2>/dev/null | sed -n '1s/^Hyprland \([0-9][0-9.]*\).*/\1/p')"

    if [[ -z "$hyprland_version" ]] || [[ "$(printf '%s\n' "$minimum_version" "$hyprland_version" | sort -V | head -n1)" != "$minimum_version" ]]; then
        echo "Hyprimate requires Hyprland 0.57 or newer; detected '${hyprland_version:-unknown}'."
        return 1
    fi

    gcc_version="$(g++ -dumpfullversion -dumpversion 2>/dev/null || true)"

    if [[ -z "$gcc_version" ]] || [[ "$(printf '%s\n' "$minimum_gcc" "$gcc_version" | sort -V | head -n1)" != "$minimum_gcc" ]]; then
        echo "Hyprimate requires GCC 16 or newer; detected '${gcc_version:-unknown}'."
        return 1
    fi

    hyprpm_output="$(hyprpm list 2>/dev/null || true)"

    if ! grep -qi 'hyprimate' <<< "$hyprpm_output"; then
        say "Hyprimate is not registered with hyprpm."
        echo "The installer can register the official Hyprimate repository:"
        echo "$HYPRIMATE_REPO"

        if ! prompt_yes_no "Add Hyprimate to hyprpm?"; then
            echo "Hyprimate registration skipped."
            return 0
        fi

        echo "hyprpm update checks installed Hyprland headers and registered plugin repositories."

        if prompt_yes_no "Run hyprpm update before adding Hyprimate?"; then
            hyprpm update || {
                echo "WARNING: hyprpm update failed; not adding Hyprimate."
                return 1
            }
        fi

        hyprpm add "$HYPRIMATE_REPO" || {
            echo "WARNING: Could not add Hyprimate."
            return 1
        }

        echo "Hyprimate repository registered. It now needs an update/build check."

        if ! prompt_yes_no "Run hyprpm update to build/check the newly registered Hyprimate plugin?"; then
            echo "Hyprimate is registered but has not been built/enabled."
            echo "You can run 'hyprpm update' later."
            return 0
        fi

        hyprpm update || {
            echo "WARNING: hyprpm update failed while building Hyprimate."
            return 1
        }
    else
        echo "Hyprimate is already registered; keeping the existing registration."
        echo "The official hyprpm update command checks repositories and rebuilds plugins when needed."

        if prompt_yes_no "Check for Hyprimate/hyprpm plugin updates now?"; then
            hyprpm update || {
                echo "WARNING: hyprpm update failed."
                return 1
            }
        else
            echo "Plugin update check skipped; no repository changes were made."
        fi
    fi

    if ! hyprimate_is_enabled; then
        if prompt_yes_no "Enable the registered Hyprimate plugin?"; then
            hyprpm enable hyprimate || {
                echo "WARNING: Could not enable Hyprimate."
                return 1
            }
        else
            echo "Hyprimate remains registered but disabled."
            return 0
        fi
    else
        echo "Hyprimate is already enabled; skipping enable step."
    fi

    if hyprimate_is_loaded; then
        echo "Hyprimate is already loaded in the current Hyprland session; skipping reload."
    elif prompt_yes_no "Reload Hyprland plugins now so the current session can load Hyprimate?"; then
        hyprpm reload || {
            echo "WARNING: hyprpm reload failed; a Hyprland restart may be required."
            return 1
        }
    else
        echo "Plugin reload skipped. The change may take effect after a later reload/restart."
    fi

    say "Hyprimate check completed."
    return 0
}

relaunch_tray() {
    local -a pids=()
    local pid

    mapfile -t pids < <(pgrep -f -- "$INSTALL_DIR/gzml-tray.py" || true)

    if (( ${#pids[@]} )); then
        echo "GZML Visual Tools appears to be running (PID(s): ${pids[*]})."

        if prompt_yes_no "Restart GZML Visual Tools now to load the newly installed files?"; then
            for pid in "${pids[@]}"; do
                [[ "$pid" == "$$" ]] || kill "$pid" 2>/dev/null || true
            done

            sleep 1
            setsid -f "$BIN_DIR/gzml-visual-tools" >/dev/null 2>&1
            echo "GZML Visual Tools restart requested."
        else
            echo "Leaving the running GZML Visual Tools instance unchanged."
        fi
    else
        if prompt_yes_no "Launch GZML Visual Tools now?"; then
            setsid -f "$BIN_DIR/gzml-visual-tools" >/dev/null 2>&1
            echo "GZML Visual Tools launch requested."
        else
            echo "Launch skipped. Start it later with: gzml-visual-tools"
        fi
    fi
}

say "Installing $APP_NAME..."

command -v pacman >/dev/null 2>&1 || fail "This installer currently supports Arch-based systems only."

[[ -d "$SCRIPT_DIR/assets" ]] || fail "Missing source directory: $SCRIPT_DIR/assets"
[[ -d "$SCRIPT_DIR/presets" ]] || fail "Missing source directory: $SCRIPT_DIR/presets"
[[ -f "$SCRIPT_DIR/gzml-tray.py" ]] || fail "Missing source file: $SCRIPT_DIR/gzml-tray.py"

# Hyprland is deliberately the first dependency checked.
manage_arch_packages "the Hyprland desktop compositor" hyprland || \
    echo "Hyprland installation was declined or incomplete; continuing with the remaining GZML setup."

if ! command -v hyprctl >/dev/null 2>&1; then
    echo "Hyprland's command-line tools are not available. Hyprimate setup may be skipped until Hyprland is installed and running."
fi

say "Optional desktop experience"

echo "Noctalia v5 is a desktop shell for Hyprland."
echo "It provides desktop panels/bars, widgets, and desktop controls."
echo "It works alongside Hyprland; it is not a replacement for Hyprland."

INSTALL_NOCTALIA=0

if command -v noctalia >/dev/null 2>&1 || [[ -x /usr/local/bin/noctalia ]]; then
    echo "Noctalia is already installed; the installer will not rebuild it automatically."

    if prompt_yes_no "Rebuild/update Noctalia from the official upstream source?"; then
        INSTALL_NOCTALIA=1
    fi
else
    if prompt_yes_no "Download, build, and install Noctalia v5 from official upstream into /usr/local?"; then
        INSTALL_NOCTALIA=1
    fi
fi

local_base_packages=(
    python python-gobject gtk3 libappindicator-gtk3 jq libnotify
)

manage_arch_packages "GZML Visual Tools runtime dependencies" "${local_base_packages[@]}" || \
    echo "WARNING: Some GZML Visual Tools runtime dependencies were declined; the tray may not start."

if ! install_hyprimate; then
    echo
    echo "WARNING: GZML Visual Tools can still be installed, but Hyprimate setup did not fully complete."
    echo "You can rerun this installer later, or manage the plugin with:"
    echo "  hyprpm list"
    echo "  hyprpm update"
    echo "  hyprpm reload"
fi

if (( INSTALL_NOCTALIA )); then
    install_noctalia_v5 || echo "WARNING: Noctalia was not installed/updated. Review the messages above."
else
    choose_wallpaper_tools
fi

if ! command -v wallust >/dev/null 2>&1; then
    say "WARNING: wallust was not found. Wallpaper scripts that use Wallust may not fully update colors."
fi

say "Creating directories..."
mkdir -p "$INSTALL_DIR" "$CONFIG_DIR/hypr" "$BIN_DIR"

say "Copying application files (including every theme and preset)..."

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

[[ -d "$INSTALL_DIR/presets/themes" ]] || \
    echo "WARNING: No presets/themes directory was found in the installed presets."

relaunch_tray

say "Installation complete."

echo "Application: $INSTALL_DIR"
echo "Config:      $CONFIG_DIR"
echo "Launcher:    $BIN_DIR/gzml-visual-tools"

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *)
        echo "WARNING: ~/.local/bin is not currently in PATH."
        echo "Add it to your shell configuration if the launcher is not found."
        ;;
esac

echo
echo "Add these after your Hyprland animation.lua config file:"
echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/animations.lua")'
echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")'

echo
echo "Add this to your Hyprland startup config if you want the tray to start with the session:"
echo '  hl.exec_cmd("gzml-visual-tools")'

echo
echo "You can also launch it manually with: gzml-visual-tools"
