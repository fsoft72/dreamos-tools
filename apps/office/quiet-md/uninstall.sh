#!/usr/bin/env bash
# Remove Quiet.md, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/quiet-md
rm -f /usr/local/bin/quiet-md /usr/share/applications/quiet-md.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "Quiet.md removed."
