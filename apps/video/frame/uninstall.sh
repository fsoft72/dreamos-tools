#!/usr/bin/env bash
# Remove Frame, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/frame
rm -f /usr/local/bin/frame /usr/share/applications/frame.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "Frame removed."
