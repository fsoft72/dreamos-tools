#!/usr/bin/env bash
# Remove Gridvana, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/gridvana
rm -f /usr/local/bin/gridvana /usr/share/applications/gridvana.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "Gridvana removed."
