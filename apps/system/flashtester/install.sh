#!/usr/bin/env bash
# Install the latest FlashTester from GitHub Releases (SHA256 verified) into
# /opt/flashtester, with a command in /usr/local/bin and an application menu
# entry. Re-run it to update.
set -euo pipefail

readonly REPO="Dissimilis/FlashTester"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/flashtester"
readonly BINARY="${APP_DIR}/flashtester"
readonly ICON_FILE="${APP_DIR}/icon.png"
readonly LAUNCHER="/usr/local/bin/flashtester"
readonly DESKTOP_FILE="/usr/share/applications/flashtester.desktop"
readonly ASSET_NAME="flashtester-linux-x86_64"
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SELF_DIR

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Installing FlashTester dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

# The static build runs on any distribution; checksums are in SHA256SUMS
BIN_URL="$(jq -r --arg n "$ASSET_NAME" '[.assets[] | select(.name == $n)] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
SUMS_URL="$(jq -r '[.assets[] | select(.name == "SHA256SUMS")] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
[ -n "$BIN_URL" ] || die "no linux x86_64 build found in the latest release"
[ -n "$SUMS_URL" ] || die "the release publishes no SHA256 checksums"

echo "Downloading $ASSET_NAME ..."
curl -fL --progress-bar "$BIN_URL" -o "$TMP_DIR/$ASSET_NAME" || die "download failed: $BIN_URL"
curl -fsSL "$SUMS_URL" -o "$TMP_DIR/sums.txt" || die "download failed: $SUMS_URL"

echo "Verifying the SHA256 checksum..."
SHA256="$(awk -v f="$ASSET_NAME" '{ n = $2; sub(/^\*/, "", n) } n == f { print $1 }' "$TMP_DIR/sums.txt")"
[ -n "$SHA256" ] || die "no checksum listed for $ASSET_NAME"
echo "$SHA256  $TMP_DIR/$ASSET_NAME" | sha256sum -c - || die "checksum mismatch for $ASSET_NAME"

echo "Installing into $APP_DIR ..."
rm -rf "$APP_DIR"
install -d -m 755 "$APP_DIR"
install -m 755 "$TMP_DIR/$ASSET_NAME" "$BINARY"
install -m 644 "$SELF_DIR/icon.png" "$ICON_FILE"
ln -sf "$BINARY" "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=FlashTester
Comment=Test USB sticks, SD cards and disks for fake capacity
Exec=${LAUNCHER}
Icon=${ICON_FILE}
Terminal=false
Categories=System;Utility;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "FlashTester installed."
