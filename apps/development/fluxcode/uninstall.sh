#!/usr/bin/env bash
# Remove FluxCode, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/fluxcode
rm -f /usr/local/bin/fluxcode /usr/share/applications/fluxcode.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "FluxCode removed."
