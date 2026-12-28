
#!/usr/bin/env bash

set -Eeuo pipefail

APP_NAME="GZML Visual Tools"

INSTALL_DIR="$HOME/.local/share/gzml-visual-tools"
CONFIG_DIR="$HOME/.config/gzml-visual-tools"
BIN_DIR="$HOME/.local/bin"

NOCTALIA_URL="https://github.com/noctalia-dev/noctalia.git"
HYPRIMATE_URL="https://github.com/JustinBacher/hyprimate"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

NOCTALIA_INSTALLED=0

# ------------------------------------------------------------
# General helpers
# ------------------------------------------------------------

info() {
    printf '\n%s\n' "$1"
}

warn() {
    printf '\nNOTICE: %s\n' "$1"
}

ask_yes_no() {
    local answer

    while true; do
        read -r -p "$1 [y/N]: " answer || return 1

        case "${answer,,}" in
            y|yes) return 0 ;;
            n|no|"") return 1 ;;
            *) echo "Please answer y or n." ;;
        esac
    done
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# ------------------------------------------------------------
# Package version checks
#
# Uses existing synchronized Pacman databases.
# Does not run pacman -Sy or update the whole system.
# Supports official repository and AUR packages.
# ------------------------------------------------------------

get_installed_package_version() {
    pacman -Q "$1" 2>/dev/null | awk '{print $2}'
}

get_pacman_version() {
    pacman -Si "$1" 2>/dev/null |
        awk -F ': +' '/^Version[[:space:]]*:/ {print $2; exit}'
}

get_aur_version() {
    if ! command_exists yay; then
        return 1
    fi

    yay -Si "$1" 2>/dev/null |
        awk -F ': +' '/^Version[[:space:]]*:/ {print $2; exit}'
}

get_available_package_version() {
    local package="$1"
    local version

    version="$(get_pacman_version "$package" || true)"

    if [[ -n "$version" ]]; then
        printf '%s\n' "$version"
        return 0
    fi

    version="$(get_aur_version "$package" || true)"

    if [[ -n "$version" ]]; then
        printf '%s\n' "$version"
        return 0
    fi

    return 1
}

install_or_update_package() {
    local package="$1"

    if [[ -n "$(get_pacman_version "$package" || true)" ]]; then
        sudo pacman -S --needed "$package"
        return $?
    fi

    if command_exists yay && [[ -n "$(get_aur_version "$package" || true)" ]]; then
        yay -S --needed "$package"
        return $?
    fi

    return 1
}

ensure_package() {
    local package="$1"
    local description="${2:-$1}"
    local installed_version
    local available_version

    installed_version="$(get_installed_package_version "$package" || true)"
    available_version="$(get_available_package_version "$package" || true)"

    # Missing package
    if [[ -z "$installed_version" ]]; then
        echo
        echo "$description is not installed."

        if [[ -z "$available_version" ]]; then
            warn "No available package version could be found for $description."
            echo "Check your package sources and try again."
            return 1
        fi

        echo "Available version: $available_version"

        if ask_yes_no "Would you like to install $description?"; then
            install_or_update_package "$package"
            return $?
        fi

        echo "Skipping $description."
        return 1
    fi

    # Installed, but no repository metadata available
    if [[ -z "$available_version" ]]; then
        warn "The installed version of $description could not be compared with an available package version."
        echo "Installed version: $installed_version"
        echo "Your installation will remain unchanged."
        return 1
    fi

    # Current package
    if [[ "$installed_version" == "$available_version" ]]; then
        return 0
    fi

    # Outdated package
    echo
    echo "An update is available for $description."
    echo "Installed version: $installed_version"
    echo "Available version: $available_version"

    if ask_yes_no "Would you like to update $description?"; then
        install_or_update_package "$package"
        return $?
    fi

    echo "Keeping the installed version of $description."
    return 1
}

# ------------------------------------------------------------
# Git upstream checks
# ------------------------------------------------------------

get_upstream_commit() {
    local repository="$1"

    git ls-remote "$repository" HEAD 2>/dev/null |
        awk 'NR == 1 {print $1}'
}

# ------------------------------------------------------------
# Required runtime packages
# ------------------------------------------------------------

check_runtime_packages() {
    info "Checking required runtime packages..."

    ensure_package python "Python" || true
    ensure_package python-gobject "Python GObject bindings" || true
    ensure_package gtk3 "GTK3" || true
    ensure_package libappindicator "AppIndicator support" || true
    ensure_package jq "jq" || true
    ensure_package libnotify "libnotify" || true

    echo
    echo "Runtime dependency checks complete."
}

# ------------------------------------------------------------
# Wallust
# ------------------------------------------------------------

check_wallust() {
    info "Checking wallust..."

    ensure_package wallust "Wallust" || true
}

# ------------------------------------------------------------
# Noctalia v5
#
# Supports existing installations in /usr/bin and
# /usr/local/bin.
#
# Existing GZML source modifications are carried into a
# temporary upstream checkout before building.
#
# The user's original source checkout is never modified.
# ------------------------------------------------------------

find_noctalia_executables() {
    local found=0
    local path

    for path in /usr/local/bin/noctalia /usr/bin/noctalia; do
        if [[ -x "$path" ]]; then
            printf '%s\n' "$path"
            found=1
        fi
    done

    return 0
}

get_noctalia_version() {
    local executable="$1"

    "$executable" --version 2>/dev/null | head -n 1
}

get_noctalia_commit_from_version() {
    local version="$1"

    if [[ "$version" =~ ge([0-9a-fA-F]{7,40}) ]]; then
        printf '%s\n' "${BASH_REMATCH[1]}"
        return 0
    fi

    return 1
}

check_noctalia() {
    local upstream_commit
    local executable
    local version
    local installed_commit
    local found=0

    info "Checking Noctalia v5..."

    executable="$(find_noctalia_executables)"

    if [[ -z "$executable" ]]; then
        echo
        echo "Noctalia v5 is not installed."
        echo "It provides desktop panels, widgets, controls, and wallpaper functionality alongside Hyprland."

        if ask_yes_no "Would you like to install Noctalia v5?"; then
            if install_noctalia; then
                NOCTALIA_INSTALLED=1
                return 0
            fi
            return 1
        fi

        echo "Noctalia will not be installed."
        return 1
    fi

    NOCTALIA_INSTALLED=1

    echo "Detected Noctalia installation:"
    while IFS= read -r path; do
        [[ -n "$path" ]] || continue
        version="$(get_noctalia_version "$path" || true)"
        printf '  %s' "$path"
        [[ -n "$version" ]] && printf ' (%s)' "$version"
        echo
        found=1
    done <<< "$executable"

    if (( found == 0 )); then
        return 0
    fi

    # Use the first executable in PATH order for version checks.
    executable="$(command -v noctalia 2>/dev/null || true)"

    if [[ -z "$executable" ]]; then
        executable="$(printf '%s\n' "$executable" | head -n 1)"
    fi

    version="$(get_noctalia_version "$executable" || true)"

    if [[ ! "$version" =~ (^|[[:space:]])v?5\. ]]; then
        warn "The detected Noctalia executable does not identify itself as Noctalia v5."
        echo "Detected version: ${version:-Unknown}"
        echo "Noctalia will be left unchanged."
        return 1
    fi

    installed_commit="$(get_noctalia_commit_from_version "$version" || true)"
    upstream_commit="$(get_upstream_commit "$NOCTALIA_URL" || true)"

    if [[ -z "$upstream_commit" ]]; then
        warn "The latest Noctalia v5 version could not be checked."
        echo "Installed version: $version"
        echo "Your installation will remain unchanged."
        return 1
    fi

    if [[ -z "$installed_commit" ]]; then
        warn "The installed Noctalia build does not expose a verifiable source commit."
        echo "Installed version: $version"
        echo "Your installation will remain unchanged."
        return 1
    fi

    if [[ "${installed_commit,,}" == "${upstream_commit,,}" ]]; then
        return 0
    fi

    echo
    echo "A newer Noctalia v5 build is available."
    echo "Installed version: $version"
    echo "Installed commit:  $installed_commit"
    echo "Latest upstream:   $upstream_commit"

    if ask_yes_no "Would you like to update Noctalia v5?"; then
        install_noctalia
        return $?
    fi

    echo "Keeping your current Noctalia installation."
    return 1
}

install_noctalia() (
    set -Eeuo pipefail

    local build_dir
    local upstream_commit
    local local_source="/mnt/zero_500gb/Projects/noctalia-gzml"
    local source_commit=""
    local source_patch=""
    local installed_version=""
    local installed_commit=""
    local executable=""

    info "Preparing Noctalia v5..."

    if ! command_exists git; then
        ensure_package git "Git" || true
    fi

    if ! command_exists just; then
        ensure_package just "Just command runner" || true
    fi

    if ! command_exists git || ! command_exists just; then
        warn "Git and Just are required to build Noctalia."
        return 1
    fi

    upstream_commit="$(get_upstream_commit "$NOCTALIA_URL" || true)"

    if [[ -z "$upstream_commit" ]]; then
        warn "Could not retrieve the latest Noctalia upstream version."
        return 1
    fi

    # Preserve a local customization only when its source
    # commit matches the currently installed binary.
    executable="$(command -v noctalia 2>/dev/null || true)"

    if [[ -n "$executable" ]]; then
        installed_version="$(get_noctalia_version "$executable" || true)"
        installed_commit="$(get_noctalia_commit_from_version "$installed_version" || true)"
    fi

    if [[ -d "$local_source/.git" ]]; then
        source_commit="$(git -C "$local_source" rev-parse HEAD 2>/dev/null || true)"

        if [[ -n "$installed_commit" &&
              -n "$source_commit" &&
              "$source_commit" == "$installed_commit" ]]; then

            source_patch="$(mktemp)"

            if ! git -C "$local_source" diff --binary HEAD > "$source_patch"; then
                warn "Could not safely prepare your Noctalia customization."
                rm -f "$source_patch"
                return 1
            fi

            if [[ -s "$source_patch" ]]; then
                echo "A local Noctalia customization was detected."
                echo "It will be carried into the temporary update build."
            fi
        elif [[ -n "$installed_commit" ]]; then
            warn "The installed Noctalia build does not match the available local source checkout."
            echo "The update cannot safely preserve your local customization."
            return 1
        fi
    fi

    build_dir="$(mktemp -d)"

    cleanup_noctalia() {
        rm -rf "$build_dir"
        [[ -n "$source_patch" ]] && rm -f "$source_patch"
    }

    trap cleanup_noctalia EXIT

    echo
    echo "Downloading the official Noctalia v5 source..."
    echo "Repository: $NOCTALIA_URL"
    echo "Branch: main"

    if ! git clone --depth 1 --branch main "$NOCTALIA_URL" "$build_dir/noctalia"; then
        warn "Could not download Noctalia."
        return 1
    fi

    local_build_commit="$(git -C "$build_dir/noctalia" rev-parse HEAD)"

    if [[ "$local_build_commit" != "$upstream_commit" ]]; then
        warn "The downloaded source changed during the version check."
        echo "Expected: $upstream_commit"
        echo "Downloaded: $local_build_commit"
        return 1
    fi

    # Apply the user's local changes to the temporary checkout.
    if [[ -n "$source_patch" && -s "$source_patch" ]]; then
        echo
        echo "Applying your existing Noctalia customization..."

        if ! git -C "$build_dir/noctalia" apply --check "$source_patch"; then
            warn "Your Noctalia customization conflicts with the latest upstream source."
            echo "Noctalia was not installed or replaced."
            return 1
        fi

        if ! git -C "$build_dir/noctalia" apply "$source_patch"; then
            warn "Could not apply your Noctalia customization."
            return 1
        fi
    fi

    cd "$build_dir/noctalia"

    echo
    echo "Configuring Noctalia v5..."

    if ! just configure release; then
        warn "Noctalia configuration failed."
        return 1
    fi

    echo
    echo "Building Noctalia v5..."

    if ! just build release; then
        warn "Noctalia build failed."
        return 1
    fi

    echo
    echo "Installing Noctalia using its default installation prefix..."

    if ! sudo just install release; then
        warn "Noctalia installation failed."
        return 1
    fi

    echo
    echo "Noctalia v5 was installed successfully."
    echo "Source commit: $local_build_commit"
)

# ------------------------------------------------------------
# Hyprimate
#
# Uses hyprpm's own registered plugin information.
# A registered/enabled plugin is not treated as missing.
#
# An update is offered only if the actual installed Git
# checkout can be located and compared.
# ------------------------------------------------------------

get_hyprpm_list() {
    hyprpm list 2>/dev/null || true
}

hyprimate_is_registered() {
    local listing="$1"

    grep -qiE 'Repository[[:space:]]+hyprimate|Plugin[[:space:]]+hyprimate' <<< "$listing"
}

hyprimate_is_enabled() {
    local listing="$1"

    grep -A 5 -iE 'Repository[[:space:]]+hyprimate' <<< "$listing" |
        grep -qi 'enabled:[[:space:]]*true'
}

find_hyprimate_repository() {
    local base
    local candidate
    local remote

    local search_dirs=(
        "$HOME/.cache/hyprpm"
        "$HOME/.local/share/hyprpm"
        "$HOME/.config/hyprpm"
        "$HOME/.cache/hyprland"
        "$HOME/.local/share/hyprland"
    )

    for base in "${search_dirs[@]}"; do
        [[ -d "$base" ]] || continue

        while IFS= read -r -d '' git_dir; do
            candidate="$(dirname "$git_dir")"
            remote="$(git -C "$candidate" remote get-url origin 2>/dev/null || true)"

            if [[ "$remote" == "$HYPRIMATE_URL" ||
                  "$remote" == "${HYPRIMATE_URL}.git" ||
                  "$remote" == "git@github.com:JustinBacher/hyprimate.git" ]]; then
                printf '%s\n' "$candidate"
                return 0
            fi
        done < <(find "$base" -type d -name .git -prune -print0 2>/dev/null)
    done

    return 1
}

check_hyprimate() {
    local listing
    local repo
    local installed_commit
    local upstream_commit

    info "Checking Hyprimate..."

    if ! command_exists hyprpm; then
        echo
        echo "Hyprpm is not available."
        echo "Hyprimate requires a Hyprland installation with plugin management."

        if ask_yes_no "Would you like to install Hyprimate's plugin management dependencies?"; then
            check_hyprimate_build_packages
        fi

        return 1
    fi

    listing="$(get_hyprpm_list)"

    if ! hyprimate_is_registered "$listing"; then
        echo
        echo "Hyprimate is not registered with Hyprpm."
        echo "It provides additional workspace transition effects for Hyprland."

        if ask_yes_no "Would you like to install Hyprimate?"; then
            install_hyprimate
            return $?
        fi

        echo "Hyprimate will not be installed."
        return 1
    fi

    # The repository/plugin exists in hyprpm.
    if ! hyprimate_is_enabled "$listing"; then
        echo
        echo "Hyprimate is registered but is not enabled."

        if ask_yes_no "Would you like to enable Hyprimate?"; then
            hyprpm enable hyprimate && hyprpm reload
            return $?
        fi

        echo "Hyprimate will remain disabled."
        return 1
    fi

    repo="$(find_hyprimate_repository || true)"
    upstream_commit="$(get_upstream_commit "$HYPRIMATE_URL" || true)"

    if [[ -z "$repo" ]]; then
        echo "Hyprimate is registered and enabled."
        echo "Its installed build is managed by Hyprpm."

        if command_exists hyprctl; then
            if hyprctl plugin list 2>/dev/null | grep -qi hyprimate; then
                echo "Hyprland confirms that Hyprimate is loaded."
            fi
        fi

        echo "The installed source commit is not exposed by Hyprpm."
        echo "No update will be suggested without a reliable version comparison."
        return 0
    fi

    installed_commit="$(git -C "$repo" rev-parse HEAD 2>/dev/null || true)"

    if [[ -z "$installed_commit" || -z "$upstream_commit" ]]; then
        echo "Hyprimate is installed and enabled."
        echo "Its latest version could not be verified."
        return 0
    fi

    if [[ "$installed_commit" == "$upstream_commit" ]]; then
        return 0
    fi

    echo
    echo "A newer Hyprimate source version is available."
    echo "Installed commit: $installed_commit"
    echo "Latest upstream:  $upstream_commit"

    if ask_yes_no "Would you like to update Hyprimate?"; then
        update_hyprimate
        return $?
    fi

    echo "Keeping the installed Hyprimate version."
    return 1
}

check_hyprimate_build_packages() {
    info "Checking Hyprimate build dependencies..."

    ensure_package git "Git" || true
    ensure_package ninja "Ninja" || true
    ensure_package pkgconf "pkgconf" || true
    ensure_package gcc "GCC" || true
    ensure_package libpng "libpng" || true
    ensure_package nlohmann-json "nlohmann-json" || true
}

install_hyprimate() {
    info "Installing Hyprimate..."

    check_hyprimate_build_packages

    if ! command_exists hyprpm; then
        warn "Hyprpm is unavailable. Install or update Hyprland first."
        return 1
    fi

    if ! hyprpm add "$HYPRIMATE_URL"; then
        warn "Could not add the Hyprimate repository."
        return 1
    fi

    if ! hyprpm enable hyprimate; then
        warn "Could not enable Hyprimate."
        return 1
    fi

    if ! hyprpm reload; then
        warn "Hyprimate was added, but Hyprpm could not reload plugins."
        return 1
    fi

    echo "Hyprimate installation completed."
}

update_hyprimate() {
    info "Updating Hyprimate..."

    if ! command_exists hyprpm; then
        warn "Hyprpm is unavailable."
        return 1
    fi

    echo "Hyprpm will update registered plugin repositories."

    if ! hyprpm update; then
        warn "Hyprimate update failed."
        return 1
    fi

    if ! hyprpm enable hyprimate; then
        warn "Could not enable Hyprimate after updating."
        return 1
    fi

    if ! hyprpm reload; then
        warn "Hyprimate was updated, but plugin reload failed."
        return 1
    fi

    echo "Hyprimate update completed."
}

# ------------------------------------------------------------
# Wallpaper backend
#
# Noctalia handles wallpaper functionality when installed
# and selected.
#
# Existing wallpaper scripts are not modified.
# ------------------------------------------------------------

check_wallpaper_backend() {
    local imagemagick_installed=0
    local awww_installed=0

    info "Checking optional wallpaper backends..."

    if command_exists magick; then
        imagemagick_installed=1
    fi

    if command_exists awww; then
        awww_installed=1
    fi

    if (( imagemagick_installed == 1 || awww_installed == 1 )); then
        return 0
    fi

    echo
    echo "No supported wallpaper backend was found."
    echo "ImageMagick and awww can provide wallpaper processing functionality."

    if ask_yes_no "Would you like to install ImageMagick?"; then
        ensure_package imagemagick "ImageMagick" || true

        if command_exists magick; then
            return 0
        fi
    fi

    if ask_yes_no "Would you like to install awww instead?"; then
        ensure_package awww "awww" || true

        if command_exists awww; then
            return 0
        fi

        echo "Install awww through your preferred package source and run the installer again."
        return 1
    fi

    echo "No wallpaper backend was selected."
    return 1
}

# ------------------------------------------------------------
# Install application files
# ------------------------------------------------------------

install_application_files() {
    info "Creating application directories..."

    mkdir -p "$INSTALL_DIR"
    mkdir -p "$CONFIG_DIR/hypr"
    mkdir -p "$BIN_DIR"

    info "Copying GZML Visual Tools files..."

    rm -rf "$INSTALL_DIR/assets"
    rm -rf "$INSTALL_DIR/presets"
    rm -f "$INSTALL_DIR/gzml-tray.py"

    cp -a "$SCRIPT_DIR/assets" "$INSTALL_DIR/"
    cp -a "$SCRIPT_DIR/presets" "$INSTALL_DIR/"
    cp "$SCRIPT_DIR/gzml-tray.py" "$INSTALL_DIR/"

    chmod +x "$INSTALL_DIR/gzml-tray.py"

    find "$INSTALL_DIR/presets" -type f -name "*.sh" \
        -exec chmod +x {} \;

    info "Creating launcher..."

    cat > "$BIN_DIR/gzml-visual-tools" << EOF
#!/usr/bin/env bash
exec "$INSTALL_DIR/gzml-tray.py" "\$@"
EOF

    chmod +x "$BIN_DIR/gzml-visual-tools"

    info "Creating generated Hyprland config files..."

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
# Running application detection
# ------------------------------------------------------------

is_gzml_visual_tools_running() {
    pgrep -f '[g]zml-tray.py' >/dev/null 2>&1
}

launch_prompt() {
    echo
    echo "$APP_NAME has been installed."
    echo "Application: $INSTALL_DIR"
    echo "Configuration: $CONFIG_DIR"
    echo "Launcher: $BIN_DIR/gzml-visual-tools"

    if is_gzml_visual_tools_running; then
        echo
        echo "GZML Visual Tools is already running."

        if ask_yes_no "Would you like to restart it now?"; then
            pkill -f '[g]zml-tray.py' || true
            sleep 1
            "$BIN_DIR/gzml-visual-tools" &
        fi

        return
    fi

    echo

    if ask_yes_no "Would you like to launch GZML Visual Tools now?"; then
        "$BIN_DIR/gzml-visual-tools" &
    else
        echo "Launch later with: gzml-visual-tools"
    fi
}

# ------------------------------------------------------------
# Main installer
# ------------------------------------------------------------

main() {
    if ! command_exists pacman; then
        echo "This installer currently supports Arch-based systems only."
        exit 1
    fi

    if [[ ! -d "$SCRIPT_DIR/assets" ||
          ! -d "$SCRIPT_DIR/presets" ||
          ! -f "$SCRIPT_DIR/gzml-tray.py" ]]; then
        echo "The GZML Visual Tools source files are incomplete."
        echo "Expected project root: $SCRIPT_DIR"
        exit 1
    fi

    echo "======================================"
    echo "       $APP_NAME Installer"
    echo "======================================"

    check_runtime_packages
    check_wallust

    echo
    echo "Optional desktop shell:"
    echo "Noctalia v5 provides panels, widgets, desktop controls,"
    echo "and wallpaper functionality alongside Hyprland."
    echo "It does not replace Hyprland."

    check_noctalia || true

    echo
    echo "Optional Hyprland plugin:"
    echo "Hyprimate provides additional workspace transition effects."

    check_hyprimate || true

    if (( NOCTALIA_INSTALLED == 0 )); then
        check_wallpaper_backend || true
    fi

    install_application_files
    launch_prompt
}

main "$@"
