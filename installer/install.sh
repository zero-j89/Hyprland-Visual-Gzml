#!/usr/bin/env bash

set -Eeuo pipefail

APP_NAME="GZML Visual Tools"

INSTALL_DIR="$HOME/.local/share/gzml-visual-tools"
CONFIG_DIR="$HOME/.config/gzml-visual-tools"
BIN_DIR="$HOME/.local/bin"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

HYPRIMATE_REPO="https://github.com/JustinBacher/hyprimate"
NOCTALIA_REPO="https://github.com/noctalia-dev/noctalia.git"
NOCTALIA_SOURCE="/mnt/zero_500gb/Projects/noctalia-gzml"

NOCTALIA_AVAILABLE=0

# ------------------------------------------------------------
# General helpers
# ------------------------------------------------------------

info() {
    printf '\n[INFO] %s\n' "$*"
}

warn() {
    printf '\n[WARNING] %s\n' "$*" >&2
}

error() {
    printf '\n[ERROR] %s\n' "$*" >&2
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

ask_yes_no() {
    local answer
    local prompt="$1"

    read -r -p "$prompt [y/N]: " answer

    [[ "$answer" =~ ^[Yy]([Ee][Ss])?$ ]]
}

get_command_version() {
    local command_name="$1"

    "$command_name" --version 2>/dev/null | head -n 1 || true
}

# ------------------------------------------------------------
# Package version checks
# ------------------------------------------------------------

get_installed_package_version() {
    pacman -Q "$1" 2>/dev/null | awk '{print $2}'
}

get_repository_package_info() {
    local package="$1"
    local output=""

    if output="$(pacman -Si "$package" 2>/dev/null)" &&
       [[ -n "$output" ]]; then
        printf 'official\n%s\n' "$output"
        return 0
    fi

    if command_exists yay &&
       output="$(yay -Si "$package" 2>/dev/null)" &&
       [[ -n "$output" ]]; then
        printf 'aur\n%s\n' "$output"
        return 0
    fi

    return 1
}

get_metadata_version() {
    awk -F ': *' '
        /^Version[[:space:]]*:/ {
            print $2
            exit
        }
    '
}

ensure_package() {
    local package="$1"
    local installed_version=""
    local metadata=""
    local source=""
    local repository_info=""
    local current_version=""

    installed_version="$(get_installed_package_version "$package" || true)"

    if ! metadata="$(get_repository_package_info "$package")"; then
        if [[ -n "$installed_version" ]]; then
            warn "$package is installed ($installed_version), but its current repository version could not be checked."
        else
            warn "$package is not installed, and its available repository version could not be verified."
        fi
        return 0
    fi

    source="${metadata%%$'\n'*}"
    repository_info="${metadata#*$'\n'}"
    current_version="$(printf '%s\n' "$repository_info" | get_metadata_version)"

    if [[ -z "$current_version" ]]; then
        warn "Could not determine the current version of $package. Leaving it unchanged."
        return 0
    fi

    if [[ -n "$installed_version" ]]; then
        if [[ "$installed_version" == "$current_version" ]]; then
            return 0
        fi

        info "$package has an available update."
        printf '  Installed: %s\n' "$installed_version"
        printf '  Available: %s\n' "$current_version"

        if ask_yes_no "Would you like to update $package?"; then
            if [[ "$source" == "aur" ]]; then
                yay -S --needed "$package"
            else
                sudo pacman -S --needed "$package"
            fi
        fi

        return 0
    fi

    info "$package is not installed."
    printf '  Available version: %s\n' "$current_version"

    if ask_yes_no "Would you like to install $package?"; then
        if [[ "$source" == "aur" ]]; then
            yay -S --needed "$package"
        else
            sudo pacman -S --needed "$package"
        fi
    fi
}

check_runtime_packages() {
    info "Checking required packages..."

    local packages=(
        python
        python-gobject
        gtk3
        libappindicator
        jq
        libnotify
    )

    local package

    for package in "${packages[@]}"; do
        ensure_package "$package"
    done
}

check_wallust() {
    info "Checking Wallust..."

    if ! command_exists wallust; then
        warn "Wallust is not installed. Wallpaper effects that depend on Wallust may not update colors."
        return 0
    fi

    ensure_package wallust
}

# ------------------------------------------------------------
# Noctalia v5 detection and update
# ------------------------------------------------------------

find_noctalia_executable() {
    local candidate

    if command_exists noctalia; then
        command -v noctalia
        return 0
    fi

    for candidate in /usr/local/bin/noctalia /usr/bin/noctalia; do
        if [[ -x "$candidate" ]]; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done

    return 1
}

get_noctalia_installed_commit() {
    local executable="$1"
    local version_output=""

    version_output="$("$executable" --version 2>/dev/null || true)"

    # Noctalia build versions include identifiers such as:
    # v5.5.0-62-ge56dee2cd4cd-dirty

    if [[ "$version_output" =~ ge([0-9a-fA-F]{7,40}) ]]; then
        printf '%s\n' "${BASH_REMATCH[1]}"
        return 0
    fi

    return 1
}

get_noctalia_upstream_commit() {
    git ls-remote "$NOCTALIA_REPO" refs/heads/main 2>/dev/null |
        awk 'NR == 1 {print $1}'
}

install_noctalia_from_upstream() {
    local preserve_source="${1:-0}"
    local build_dir=""
    local patch_file=""
    local installed_commit=""
    local source_commit=""

    if ! command_exists git || ! command_exists just; then
        warn "Noctalia v5 requires Git and just to build."
        warn "Install those tools before attempting the Noctalia build."
        return 1
    fi

    build_dir="$(mktemp -d "${TMPDIR:-/tmp}/gzml-noctalia-build.XXXXXX")"

    (
        trap 'rm -rf "$build_dir"' EXIT

        patch_file="$build_dir/gzml-branding.patch"

        if [[ "$preserve_source" == "1" ]]; then
            if [[ ! -d "$NOCTALIA_SOURCE/.git" ]]; then
                error "The customized Noctalia source checkout was not found."
                exit 1
            fi

            source_commit="$(git -C "$NOCTALIA_SOURCE" rev-parse HEAD)"

            installed_commit="$(get_noctalia_installed_commit "$(find_noctalia_executable)")" || {
                error "The installed Noctalia binary does not expose a verifiable Git commit."
                exit 1
            }

            if [[ "$source_commit" != "$installed_commit"* ]]; then
                error "The customized source checkout does not match the installed Noctalia build."
                error "Refusing to apply an unrelated source modification."
                exit 1
            fi

            git -C "$NOCTALIA_SOURCE" diff --binary HEAD > "$patch_file"
        else
            : > "$patch_file"
        fi

        info "Downloading the current Noctalia v5 source..."

        git clone --depth 1 --branch main "$NOCTALIA_REPO" "$build_dir/source"

        if [[ -s "$patch_file" ]]; then
            info "Checking whether the existing GZML branding change can be preserved..."

            if ! git -C "$build_dir/source" apply --check "$patch_file"; then
                error "The existing branding change does not apply cleanly to the current upstream source."
                error "Noctalia was not replaced."
                exit 1
            fi

            git -C "$build_dir/source" apply "$patch_file"
        fi

        cd "$build_dir/source"

        info "Configuring Noctalia v5..."
        just configure release

        info "Building Noctalia v5..."
        just build release

        info "Installing Noctalia v5..."
        sudo just install release
    )
}

check_noctalia() {
    local executable=""
    local installed_commit=""
    local upstream_commit=""

    info "Checking Noctalia v5..."

    if ! executable="$(find_noctalia_executable)"; then
        info "Noctalia v5 is not installed."

        if ask_yes_no "Would you like to install Noctalia v5?"; then
            if install_noctalia_from_upstream 0; then
                NOCTALIA_AVAILABLE=1
            else
                warn "Noctalia v5 installation did not complete."
            fi
        fi

        return 0
    fi

    NOCTALIA_AVAILABLE=1

    installed_commit="$(get_noctalia_installed_commit "$executable" || true)"

    if [[ -z "$installed_commit" ]]; then
        info "Noctalia is installed at $executable."
        warn "Its exact upstream build commit could not be verified. Leaving it unchanged."
        return 0
    fi

    upstream_commit="$(get_noctalia_upstream_commit || true)"

    if [[ -z "$upstream_commit" ]]; then
        info "Noctalia is installed."
        warn "The current upstream version could not be checked. Leaving it unchanged."
        return 0
    fi

    if [[ "$upstream_commit" == "$installed_commit"* ]]; then
        return 0
    fi

    info "A newer Noctalia v5 build is available."
    printf '  Installed commit: %s\n' "$installed_commit"
    printf '  Upstream commit:  %s\n' "$upstream_commit"

    if ask_yes_no "Would you like to update Noctalia v5?"; then
        if install_noctalia_from_upstream 1; then
            NOCTALIA_AVAILABLE=1
        else
            warn "Noctalia was left at its existing installed version."
        fi
    fi
}

# ------------------------------------------------------------
# Hyprimate detection and installation
# ------------------------------------------------------------

get_hyprpm_output() {
    if command_exists hyprpm; then
        hyprpm list 2>/dev/null || true
    fi
}

get_hyprctl_plugin_output() {
    if command_exists hyprctl; then
        hyprctl plugin list 2>/dev/null || true
    fi
}

get_hyprimate_repository_block() {
    local output="$1"

    awk '
        /Repository[[:space:]]+hyprimate/ {
            in_repo = 1
            print
            next
        }

        in_repo && /Repository[[:space:]]+/ {
            exit
        }

        in_repo {
            print
        }
    ' <<< "$output"
}

install_hyprimate() {
    if ! command_exists hyprpm; then
        warn "hyprpm is unavailable. Hyprimate cannot be installed through the plugin manager."
        return 1
    fi

    local hyprpm_output=""
    local repository_block=""

    hyprpm_output="$(get_hyprpm_output)"
    repository_block="$(get_hyprimate_repository_block "$hyprpm_output")"

    if [[ -z "$repository_block" ]]; then
        info "Registering the Hyprimate repository..."
        hyprpm add "$HYPRIMATE_REPO"
    fi

    info "Installing/updating the Hyprimate plugin..."
    hyprpm update
    hyprpm enable hyprimate
    hyprpm reload
}

check_hyprimate() {
    local hyprpm_output=""
    local plugin_output=""
    local repository_block=""

    info "Checking Hyprimate..."

    if ! command_exists hyprpm; then
        warn "hyprpm is unavailable. Hyprimate status cannot be checked."
        return 0
    fi

    hyprpm_output="$(get_hyprpm_output)"
    plugin_output="$(get_hyprctl_plugin_output)"

    repository_block="$(get_hyprimate_repository_block "$hyprpm_output")"

    # The live Hyprland plugin list is authoritative for a loaded plugin.
    # If Hyprimate is loaded, do not ask to enable or install it.
    if grep -Eiq 'Plugin[[:space:]]+hyprimate([[:space:]]|$)' <<< "$plugin_output"; then
        return 0
    fi

    # Check only the Hyprimate repository block.
    # Do not accidentally use another plugin's enabled state.
    if [[ -n "$repository_block" ]]; then

        if grep -Eiq 'Plugin[[:space:]]+hyprimate([[:space:]]|$)' <<< "$repository_block"; then

            # Explicitly enabled: leave it alone.
            if grep -Eiq 'enabled:[[:space:]]*true' <<< "$repository_block"; then
                return 0
            fi

            # Only ask to enable it when the output explicitly says false.
            if grep -Eiq 'enabled:[[:space:]]*false' <<< "$repository_block"; then
                if ask_yes_no "Hyprimate is installed but disabled. Would you like to enable it?"; then
                    hyprpm enable hyprimate
                    hyprpm reload
                fi

                return 0
            fi

            # Registered, but no reliable enabled state was returned.
            info "Hyprimate is registered, but its enabled state could not be verified. Leaving it unchanged."
            return 0
        fi

        info "A Hyprimate repository entry exists, but its plugin status could not be verified. Leaving it unchanged."
        return 0
    fi

    # No registration and no loaded plugin: only now offer installation.
    if ask_yes_no "Hyprimate is not installed. Would you like to install it?"; then
        install_hyprimate
    fi
}

# ------------------------------------------------------------
# Wallpaper backend
# ------------------------------------------------------------

check_wallpaper_backend() {
    info "Checking wallpaper support..."

    # Noctalia provides its own wallpaper functionality.
    # A declined Noctalia update does not make it unavailable.
    if (( NOCTALIA_AVAILABLE == 1 )); then
        info "Noctalia v5 is available. Using its wallpaper functionality."
        return 0
    fi

    local has_magick=0
    local has_awww=0

    command_exists magick && has_magick=1
    command_exists awww && has_awww=1

    if (( has_magick == 1 || has_awww == 1 )); then
        info "A wallpaper backend is already installed."
        return 0
    fi

    info "Neither ImageMagick nor awww was detected."
    info "GZML wallpaper effects need one of these tools when Noctalia is unavailable."

    printf '\nChoose a wallpaper backend:\n'
    printf '  1) ImageMagick\n'
    printf '  2) awww\n'
    printf '  3) Skip\n'

    local choice
    read -r -p "Selection [1-3]: " choice

    case "$choice" in
        1)
            ensure_package imagemagick
            ;;
        2)
            if command_exists yay; then
                if ask_yes_no "Would you like to install awww using yay?"; then
                    yay -S --needed awww
                fi
            else
                warn "yay was not found. Install awww manually if you want to use it."
            fi
            ;;
        *)
            info "Skipping optional wallpaper backend installation."
            ;;
    esac
}

# ------------------------------------------------------------
# Application files
# ------------------------------------------------------------

validate_source_files() {
    local missing=0

    for path in \
        "$SCRIPT_DIR/assets" \
        "$SCRIPT_DIR/presets/animations" \
        "$SCRIPT_DIR/presets/themes" \
        "$SCRIPT_DIR/presets/wallpaper-effects" \
        "$SCRIPT_DIR/presets/tools" \
        "$SCRIPT_DIR/presets/blur" \
        "$SCRIPT_DIR/gzml-tray.py"
    do
        if [[ ! -e "$path" ]]; then
            error "Required project file or directory not found: $path"
            missing=1
        fi
    done

    if (( missing == 1 )); then
        error "Run the installer from the GZML Visual Tools project."
        exit 1
    fi
}

install_application_files() {
    info "Creating installation directories..."

    mkdir -p "$INSTALL_DIR/assets"
    mkdir -p "$INSTALL_DIR/presets"/{animations,themes,wallpaper-effects,tools,blur}
    mkdir -p "$CONFIG_DIR/hypr"
    mkdir -p "$BIN_DIR"

    info "Copying GZML Visual Tools files..."

    # Merge files into the existing installation.
    # Existing additional presets and assets are not deleted.
    cp -a "$SCRIPT_DIR/assets/." "$INSTALL_DIR/assets/"
    cp -a "$SCRIPT_DIR/gzml-tray.py" "$INSTALL_DIR/"

    # Tools and Blur are installed separately and remain unconditional.
    cp -a "$SCRIPT_DIR/presets/tools/." "$INSTALL_DIR/presets/tools/"
    cp -a "$SCRIPT_DIR/presets/blur/." "$INSTALL_DIR/presets/blur/"

    # Optional preconfigured preset categories.
    # Their destination directories are always created above, even when skipped.
    if ask_yes_no "Would you like to install the provided Animation presets?"; then
        cp -a "$SCRIPT_DIR/presets/animations/." "$INSTALL_DIR/presets/animations/"
    else
        info "Skipping preconfigured Animation presets. The folder is ready for your own presets."
    fi

    if ask_yes_no "Would you like to install the provided Theme presets?"; then
        cp -a "$SCRIPT_DIR/presets/themes/." "$INSTALL_DIR/presets/themes/"
    else
        info "Skipping preconfigured Theme presets. The folder is ready for your own presets."
    fi

    if ask_yes_no "Would you like to install the provided Wallpaper Effects presets?"; then
        cp -a "$SCRIPT_DIR/presets/wallpaper-effects/." "$INSTALL_DIR/presets/wallpaper-effects/"
    else
        info "Skipping preconfigured Wallpaper Effects presets. The folder is ready for your own presets."
    fi

    chmod +x "$INSTALL_DIR/gzml-tray.py"

    find "$INSTALL_DIR/presets" -type f -name "*.sh" \
        -exec chmod +x {} \;

    info "Creating launcher..."

    cat > "$BIN_DIR/gzml-visual-tools" <<EOF
#!/usr/bin/env bash
exec "$INSTALL_DIR/gzml-tray.py" "\$@"
EOF

    chmod +x "$BIN_DIR/gzml-visual-tools"

    info "Checking generated Hyprland configuration..."

    if [[ ! -f "$CONFIG_DIR/hypr/animations.lua" ]]; then
        cat > "$CONFIG_DIR/hypr/animations.lua" <<'EOF'
-- Generated/managed by GZML Visual Tools.
-- Animation presets selected from the tray will be copied here.

EOF
    fi

    if [[ ! -f "$CONFIG_DIR/hypr/blur.lua" ]]; then
        cat > "$CONFIG_DIR/hypr/blur.lua" <<'EOF'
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
EOF
    fi
}

# ------------------------------------------------------------
# Running application detection and launch
# ------------------------------------------------------------

is_gzml_visual_tools_running() {
    pgrep -u "$UID" -f '[g]zml-tray.py' >/dev/null 2>&1
}

launch_prompt() {
    echo
    info "$APP_NAME installation files are ready."

    if is_gzml_visual_tools_running; then
        if ask_yes_no "GZML Visual Tools is already running. Would you like to restart it now?"; then
            pkill -u "$UID" -f '[g]zml-tray.py' || true
            sleep 1
            setsid -f "$BIN_DIR/gzml-visual-tools" >/dev/null 2>&1
            info "GZML Visual Tools has been restarted."
        else
            info "The running instance was left unchanged. Restart it when convenient."
        fi
    else
        if ask_yes_no "Would you like to launch GZML Visual Tools now?"; then
            setsid -f "$BIN_DIR/gzml-visual-tools" >/dev/null 2>&1
            info "GZML Visual Tools has been launched."
        fi
    fi
}

# ------------------------------------------------------------
# Final instructions
# ------------------------------------------------------------

print_final_instructions() {
    echo
    info "Installation checks completed."

    echo "Application: $INSTALL_DIR"
    echo "Configuration: $CONFIG_DIR"
    echo "Launcher: $BIN_DIR/gzml-visual-tools"

    echo

    case ":$PATH:" in
        *":$HOME/.local/bin:"*)
            ;;
        *)
            warn "$HOME/.local/bin is not currently in PATH."
            warn "Add it to your shell PATH if the launcher command is not found."
            ;;
    esac

    echo
    echo "Add these lines after your Hyprland animation.lua configuration:"
    echo
    echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/animations.lua")'
    echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")'

    echo
    echo "Add these lines after your normal Hyprland decoration.lua configuration if it is separate:"
    echo
    echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/animations.lua")'
    echo '  dofile(os.getenv("HOME") .. "/.config/gzml-visual-tools/hypr/blur.lua")'

    echo
    echo "Add this to your Hyprland startup configuration:"
    echo
    echo '  hl.exec_cmd("gzml-visual-tools")'

    echo
    echo "You can also launch it manually with:"
    echo
    echo "  gzml-visual-tools"
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------

main() {
    echo
    echo "======================================"
    echo "       $APP_NAME Installer"
    echo "======================================"

    if ! command_exists pacman; then
        error "This installer currently supports Arch-based systems only."
        exit 1
    fi

    validate_source_files

    check_runtime_packages
    check_wallust

    check_hyprimate
    check_noctalia
    check_wallpaper_backend

    install_application_files

    print_final_instructions
    launch_prompt
}

main "$@"