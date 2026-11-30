#!/usr/bin/env bash
# Remove SquirrelDisk, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/squirreldisk
rm -f /usr/local/bin/squirreldisk /usr/share/applications/squirreldisk.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "SquirrelDisk removed."
