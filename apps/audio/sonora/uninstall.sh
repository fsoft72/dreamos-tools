#!/usr/bin/env bash
# Remove Sonora, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/sonora
rm -f /usr/local/bin/sonora /usr/share/applications/sonora.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "Sonora removed."
