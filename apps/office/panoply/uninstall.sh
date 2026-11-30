#!/usr/bin/env bash
# Remove Panoply, its modules, menu entry and icons. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /usr/local/bin/panoply /usr/local/bin/panoply-desktop /usr/local/bin/modules \
	/usr/local/share/applications/panoply.desktop /usr/local/share/doc/panoply
find /usr/local/share/icons -name 'panoply.*' -delete 2>/dev/null || true
update-desktop-database /usr/local/share/applications 2>/dev/null || true
echo "Panoply removed."
