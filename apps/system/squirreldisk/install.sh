#!/usr/bin/env bash
# Install the latest SquirrelDisk x86_64 archive from GitHub Releases into
# /opt/squirreldisk, with a command in /usr/local/bin and a menu entry. The
# release publishes no checksum file, so the SHA256 digest GitHub records for
# the asset is used. Re-run it to update.
set -euo pipefail

readonly REPO="adileo/squirreldisk"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/squirreldisk"
readonly BINARY="${APP_DIR}/squirreldisk"
readonly ICON_FILE="${APP_DIR}/squirreldisk.png"
readonly LAUNCHER="/usr/local/bin/squirreldisk"
readonly DESKTOP_FILE="/usr/share/applications/squirreldisk.desktop"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Installing SquirrelDisk dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
# libasound2 is named libasound2t64 on recent releases
apt-get install -y curl jq desktop-file-utils libegl1 libgl1 libxkbcommon0 \
	libxkbcommon-x11-0 libwayland-client0 libxcursor1 libxi6
apt-get install -y libasound2t64 || apt-get install -y libasound2

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name == "SquirrelDisk-Linux-x86_64.tar.gz")] | first'
TAR_URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$TAR_URL" ] || die "no linux x86_64 archive found in the latest release"
[ -n "$SHA256" ] || die "GitHub records no SHA256 digest for the archive"
FILE="$(basename "$TAR_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$TAR_URL" -o "$TMP_DIR/$FILE" || die "download failed: $TAR_URL"

echo "Verifying the SHA256 checksum..."
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
mkdir "$TMP_DIR/extract"
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR/extract"
rm -rf "$APP_DIR"
install -d -m 755 "$APP_DIR"
install -m 755 "$TMP_DIR/extract/SquirrelDisk/squirreldisk" "$BINARY"
install -m 644 "$TMP_DIR/extract/SquirrelDisk/squirreldisk.png" "$ICON_FILE"
ln -sf "$BINARY" "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=SquirrelDisk
Comment=See what's using your disk space and clean it up
Exec=${LAUNCHER}
Icon=${ICON_FILE}
Terminal=false
Categories=Utility;System;FileTools;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "SquirrelDisk installed."
