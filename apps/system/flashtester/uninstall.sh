#!/usr/bin/env bash
# Remove FlashTester, its launcher and menu entry.
set -euo pipefail

rm -rf /opt/flashtester
rm -f /usr/local/bin/flashtester /usr/share/applications/flashtester.desktop
update-desktop-database /usr/share/applications 2>/dev/null || true
echo "flashtester removed."
