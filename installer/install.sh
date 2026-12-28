
#!/usr/bin/env bash

set -Eeuo pipefail

APP_NAME="GZML Visual Tools"

INSTALL_DIR="$HOME/.local/share/gzml-visual-tools"
CONFIG_DIR="$HOME/.config/gzml-visual-tools"
BIN_DIR="$HOME/.local/bin"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/gzml-visual-tools"

NOCTALIA_URL="https://github.com/noctalia-dev/noctalia.git"
HYPRIMATE_URL="https://github.com/JustinBacher/hyprimate"

NOCTALIA_COMMIT_FILE="$STATE_DIR/noctalia-installed-commit"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ------------------------------------------------------------
# General helpers
# ------------------------------------------------------------

info() {
    printf '\n%s\n' "$1"
}

warn() {
    printf '\nWARNING: %s\n' "$1"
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
# Arch package checks
#
# Installed package versions are compared with the versions
# in the locally synced Pacman repository databases.
#
# This deliberately does NOT run pacman -Sy.
# ------------------------------------------------------------

get_installed_package_version() {
    pacman -Q "$1" 2>/dev/null | awk '{print $2}'
}

get_repo_package_version() {
    pacman -Si "$1" 2>/dev/null |
        awk -F ': ' '/^Version[[:space:]]*:/ {print $2; exit}'
}

ensure_package() {
    local package="$1"
    local description="${2:-$1}"
    local installed_version
    local repo_version

    installed_version="$(get_installed_package_version "$package" || true)"
    repo_version="$(get_repo_package_version "$package" || true)"

    if [[ -z "$installed_version" ]]; then
        echo
        echo "$description is not installed."

        if [[ -z "$repo_version" ]]; then
            warn "The package is not available in the locally synced Pacman databases."
            echo "Refresh your package databases manually and run the installer again."
            return 1
        fi

        echo "Available repository version: $repo_version"

        if ask_yes_no "Would you like to install $description?"; then
            sudo pacman -S --needed "$package"
            return $?
        fi

        echo "Skipping $description."
        return 1
    fi

    if [[ -z "$repo_version" ]]; then
        warn "Could not verify the current repository version of $description."
        echo "Installed version: $installed_version"
        echo "The package will be left unchanged."

        return 1
    fi

    if [[ "$installed_version" == "$repo_version" ]]; then
        return 0
    fi

    echo
    echo "$description does not match the current synced repository version."
    echo "Installed version: $installed_version"
    echo "Repository version: $repo_version"

    if ask_yes_no "Would you like to update $description?"; then
        sudo pacman -S --needed "$package"
        return $?
    fi

    echo "Leaving $description unchanged."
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
    ensure_package libappindicator-gtk3 "AppIndicator support" || true
    ensure_package jq "jq" || true
    ensure_package libnotify "libnotify" || true

    echo
    echo "Runtime package checks complete."
}

# ------------------------------------------------------------
# Wallust
# ------------------------------------------------------------

check_wallust() {
    info "Checking wallust..."

    ensure_package wallust "wallust" || true
}

# ------------------------------------------------------------
# Noctalia
#
# Source is cloned into a temporary directory.
# No permanent GZML-specific Noctalia source directory is made.
#
# Installation uses Noctalia's normal upstream install flow
# and default installation prefix.
# ------------------------------------------------------------

find_noctalia_executable() {
    local executable

    executable="$(command -v noctalia 2>/dev/null || true)"

    if [[ -n "$executable" ]]; then
        readlink -f "$executable"
        return 0
    fi

    return 1
}

check_noctalia() {
    local upstream_commit
    local installed_commit
    local executable

    info "Checking Noctalia..."

    executable="$(find_noctalia_executable || true)"
    upstream_commit="$(get_upstream_commit "$NOCTALIA_URL" || true)"

    if [[ -z "$executable" ]]; then
        echo
        echo "Noctalia is not installed."

        if ask_yes_no "Would you like to install Noctalia?"; then
            install_noctalia
            return $?
        fi

        echo "Noctalia will not be installed."
        return 1
    fi

    if [[ -z "$upstream_commit" ]]; then
        warn "Could not retrieve the current Noctalia upstream commit."
        echo "Installed executable: $executable"
        echo "Noctalia will be left unchanged."
        return 1
    fi

    if [[ ! -f "$NOCTALIA_COMMIT_FILE" ]]; then
        echo
        echo "Noctalia is installed, but its installed build commit cannot be verified."
        echo "Installed executable: $executable"
        echo "Current upstream commit: $upstream_commit"
        echo
        echo "This installation does not have the commit record created by this installer."

        if ask_yes_no "Would you like to rebuild and install the current upstream version?"; then
            install_noctalia
            return $?
        fi

        echo "Leaving Noctalia unchanged."
        return 1
    fi

    installed_commit="$(cat "$NOCTALIA_COMMIT_FILE")"

    if [[ "$installed_commit" == "$upstream_commit" ]]; then
        return 0
    fi

    echo
    echo "Your Noctalia installation does not match the current upstream commit."
    echo "Installed commit: $installed_commit"
    echo "Current upstream: $upstream_commit"

    if ask_yes_no "Would you like to update Noctalia?"; then
        install_noctalia
        return $?
    fi

    echo "Leaving Noctalia unchanged."
    return 1
}

install_noctalia() {
    local build_dir
    local upstream_commit

    info "Preparing the Noctalia upstream build..."

    if ! command_exists git || ! command_exists just; then
        echo "Noctalia requires git and just to build."

        ensure_package git "Git" || true
        ensure_package just "Just command runner" || true
    fi

    if ! command_exists git || ! command_exists just; then
        warn "Git or just is still unavailable. Noctalia cannot be built."
        return 1
    fi

    upstream_commit="$(get_upstream_commit "$NOCTALIA_URL" || true)"

    if [[ -z "$upstream_commit" ]]; then
        warn "Could not retrieve the current Noctalia upstream commit."
        return 1
    fi

    build_dir="$(mktemp -d)"

    cleanup_noctalia_build() {
        rm -rf "$build_dir"
    }

    trap cleanup_noctalia_build RETURN

    echo "Cloning official Noctalia upstream..."
    echo "Repository: $NOCTALIA_URL"
    echo "Branch: main"

    if ! git clone --depth 1 --branch main "$NOCTALIA_URL" "$build_dir/noctalia"; then
        warn "Could not clone Noctalia."
        return 1
    fi

    local_build_commit="$(git -C "$build_dir/noctalia" rev-parse HEAD)"

    if [[ "$local_build_commit" != "$upstream_commit" ]]; then
        warn "The cloned Noctalia commit does not match the upstream commit checked earlier."
        echo "Expected: $upstream_commit"
        echo "Cloned:   $local_build_commit"
        return 1
    fi

    cd "$build_dir/noctalia"

    echo
    echo "Configuring Noctalia..."
    if ! just configure release; then
        warn "Noctalia configuration failed."
        return 1
    fi

    echo
    echo "Building Noctalia..."
    if ! just build release; then
        warn "Noctalia build failed."
        return 1
    fi

    echo
    echo "Installing Noctalia using its default installation prefix..."
    echo "This uses the upstream install target, not a GZML-specific location."

    if ! sudo just install release; then
        warn "Noctalia installation failed."
        return 1
    fi

    mkdir -p "$STATE_DIR"
    printf '%s\n' "$local_build_commit" > "$NOCTALIA_COMMIT_FILE"

    echo
    echo "Noctalia installed successfully."
    echo "Installed upstream commit: $local_build_commit"
}

# ------------------------------------------------------------
# Hyprimate
#
# Checks the actual local Git checkout against upstream HEAD.
# Does not run hyprpm update just to check the version.
# ------------------------------------------------------------

find_hyprimate_repository() {
    local base="$HOME/.local/share/hyprpm"
    local candidate
    local remote

    [[ -d "$base" ]] || return 1

    while IFS= read -r -d '' candidate; do
        remote="$(git -C "$candidate" remote get-url origin 2>/dev/null || true)"

        if [[ "$remote" == "$HYPRIMATE_URL" ||
              "$remote" == "git@github.com:JustinBacher/hyprimate.git" ]]; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done < <(find "$base" -type d -name .git -prune -print0 2>/dev/null |
        while IFS= read -r -d '' git_dir; do
            printf '%s\0' "$(dirname "$git_dir")"
        done)

    return 1
}

check_hyprimate() {
    local repo
    local installed_commit
    local upstream_commit

    info "Checking Hyprimate..."

    repo="$(find_hyprimate_repository || true)"
    upstream_commit="$(get_upstream_commit "$HYPRIMATE_URL" || true)"

    if [[ -z "$repo" ]]; then
        echo
        echo "Hyprimate is not installed in the detected hyprpm repositories."

        if [[ -z "$upstream_commit" ]]; then
            warn "Could not verify the current Hyprimate upstream commit."
            return 1
        fi

        echo "Current upstream commit: $upstream_commit"

        if ask_yes_no "Would you like to install Hyprimate?"; then
            install_hyprimate
            return $?
        fi

        echo "Hyprimate will not be installed."
        return 1
    fi

    if [[ -z "$upstream_commit" ]]; then
        warn "Could not retrieve the current Hyprimate upstream commit."
        echo "Installed repository: $repo"
        return 1
    fi

    installed_commit="$(git -C "$repo" rev-parse HEAD 2>/dev/null || true)"

    if [[ -z "$installed_commit" ]]; then
        warn "Could not determine the installed Hyprimate commit."
        return 1
    fi

    if [[ "$installed_commit" == "$upstream_commit" ]]; then
        return 0
    fi

    echo
    echo "Your Hyprimate installation does not match the current upstream commit."
    echo "Installed commit: $installed_commit"
    echo "Current upstream: $upstream_commit"

    if ask_yes_no "Would you like to update Hyprimate?"; then
        update_hyprimate
        return $?
    fi

    echo "Leaving Hyprimate unchanged."
    return 1
}

check_hyprimate_build_packages() {
    info "Checking Hyprimate build dependencies..."

    ensure_package hyprpm "hyprpm" || true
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
        warn "hyprpm is not available. Install or update Hyprland first."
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
        warn "Hyprimate was added, but hyprpm reload failed."
        return 1
    fi

    echo "Hyprimate installation commands completed."
}

update_hyprimate() {
    info "Updating Hyprimate..."

    if ! command_exists hyprpm; then
        warn "hyprpm is not available."
        return 1
    fi

    echo "hyprpm update can update registered plugin repositories."
    echo "It will only be run because you approved the Hyprimate update."

    if ! hyprpm update; then
        warn "hyprpm update failed."
        return 1
    fi

    if ! hyprpm enable hyprimate; then
        warn "Could not enable Hyprimate after updating."
        return 1
    fi

    hyprpm reload || warn "Hyprimate updated, but plugin reload failed."
}

# ------------------------------------------------------------
# Wallpaper backend
#
# Noctalia handles wallpaper functionality when selected.
# ImageMagick or awww are only offered when Noctalia is not
# selected.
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
    echo "Neither ImageMagick nor awww is installed."
    echo "Choose a wallpaper backend for GZML Visual Tools."

    if ask_yes_no "Would you like to install ImageMagick?"; then
        ensure_package imagemagick "ImageMagick" || true
        return 0
    fi

    if ask_yes_no "Would you like to install awww instead?"; then
        echo "awww is not assumed to be available in the official repositories."
        echo "Install it using your preferred package source, then run the installer again."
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
    echo "Noctalia provides panels, bars, widgets, desktop controls,"
    echo "and wallpaper functionality alongside Hyprland."
    echo "It does not replace Hyprland."

    local noctalia_selected=0

    if check_noctalia; then
        noctalia_selected=1
    elif command_exists noctalia; then
        # An existing installation was declined or could not
        # be verified. Do not assume it is safe to select it.
        if [[ -f "$NOCTALIA_COMMIT_FILE" ]]; then
            noctalia_selected=1
        fi
    fi

    echo
    echo "Optional Hyprland plugin:"
    echo "Hyprimate provides additional workspace transition features."

    check_hyprimate || true

    if (( noctalia_selected == 0 )); then
        check_wallpaper_backend || true
    fi

    install_application_files
    launch_prompt
}

main "$@"
