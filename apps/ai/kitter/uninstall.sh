#!/usr/bin/env bash
# Remove Kitter, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/kitter
rm -f /usr/local/bin/kitter /usr/share/applications/kitter.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "Kitter removed."
