#!/usr/bin/env bash
# Remove FormREC, its launcher and menu entry. Settings in the home folder are left untouched.
set -euo pipefail

rm -rf /opt/formrec
rm -f /usr/local/bin/formrec /usr/share/applications/formrec.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "FormREC removed."
