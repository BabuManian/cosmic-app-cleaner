#!/usr/bin/env bash
# Install App Cleaner for the current user.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
install -Dm0755 "$here/app-cleaner" "$HOME/.local/bin/app-cleaner"
mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/app-cleaner.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=App Cleaner
Comment=Choose which apps show in the app menu
Exec=$HOME/.local/bin/app-cleaner
Icon=edit-clear-all
Terminal=false
Categories=Utility;System;
DESKTOP
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "Installed. Open \"App Cleaner\" from the app menu."
