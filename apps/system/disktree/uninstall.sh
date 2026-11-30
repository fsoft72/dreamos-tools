#!/usr/bin/env bash
# Remove disktree, its menu entry and icon.
set -euo pipefail

rm -f /usr/local/bin/disktree \
	/usr/local/share/applications/disktree.desktop \
	/usr/local/share/icons/hicolor/scalable/apps/disktree.svg
update-desktop-database /usr/local/share/applications 2>/dev/null || true
echo "disktree removed."
