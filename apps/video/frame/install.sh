#!/usr/bin/env bash
# Install the latest Frame x86_64 build from GitHub Releases (SHA256 verified
# against the release SHA256SUMS) into /opt/frame, with a command in
# /usr/local/bin and a menu entry. Re-run it to update.
set -euo pipefail

readonly REPO="66HEX/frame"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/frame"
readonly BINARY="${APP_DIR}/bin/frame"
readonly ICON_FILE="${APP_DIR}/frame.png"
readonly LAUNCHER="/usr/local/bin/frame"
readonly DESKTOP_FILE="/usr/share/applications/frame.desktop"
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SELF_DIR

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing Frame dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils libxcb1 libxkbcommon0 \
	libxkbcommon-x11-0 libx11-6 libx11-xcb1 libwayland-client0 libfontconfig1 \
	libvulkan1 mesa-vulkan-drivers
# libasound2 is named libasound2t64 on recent releases
apt-get install -y libasound2t64 || apt-get install -y libasound2

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_URL="$(jq -r '[.assets[] | select(.name == "frame-linux-x86_64.tar.gz")] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
SUMS_URL="$(jq -r '[.assets[] | select(.name == "SHA256SUMS")] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
[ -n "$ASSET_URL" ] || die "no linux x86_64 archive found in the latest release"
[ -n "$SUMS_URL" ] || die "the release publishes no SHA256 checksums"
FILE="$(basename "$ASSET_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$ASSET_URL" -o "$TMP_DIR/$FILE" || die "download failed: $ASSET_URL"
curl -fsSL "$SUMS_URL" -o "$TMP_DIR/sums.txt" || die "download failed: $SUMS_URL"

echo "Verifying the SHA256 checksum..."
SHA256="$(awk -v f="$FILE" '{ n = $2; sub(/^\*/, "", n) } n == f { print $1 }' "$TMP_DIR/sums.txt")"
[ -n "$SHA256" ] || die "no checksum listed for $FILE"
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR"
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR"
cp -a "$TMP_DIR"/frame.app/. "$APP_DIR"/
chmod -R go+rX "$APP_DIR"
install -m 644 "$SELF_DIR/icon.png" "$ICON_FILE"
ln -sf "$BINARY" "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Frame
Comment=Convert video, audio, image, subtitle and metadata settings with FFmpeg
Exec=${LAUNCHER}
Icon=${ICON_FILE}
Terminal=false
Categories=AudioVideo;AudioVideoEditing;Video;Graphics;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "Frame installed."
