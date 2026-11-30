#!/usr/bin/env bash
# Install the latest Kitter desktop build (linux x86_64) from GitHub Releases
# into /opt/kitter, with a command in /usr/local/bin and a menu entry. The
# release publishes no checksum file, so the SHA256 digest GitHub records for
# the asset is verified first. Re-run it to update.
set -euo pipefail

readonly REPO="what1f/kitter"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/kitter"
readonly BINARY="${APP_DIR}/Kitter"
readonly ICON_FILE="${APP_DIR}/icon.png"
readonly LAUNCHER="/usr/local/bin/kitter"
readonly DESKTOP_FILE="/usr/share/applications/kitter.desktop"
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SELF_DIR

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing Kitter dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils libxcb1 libxkbcommon0 \
	libxkbcommon-x11-0 libx11-6 libx11-xcb1 libwayland-client0 libfontconfig1 \
	libvulkan1 mesa-vulkan-drivers

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^Kitter-.*-desktop-linux-x86_64\\.tar\\.gz$"))] | first'
TAR_URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$TAR_URL" ] || die "no linux x86_64 desktop archive found in the latest release"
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
install -m 755 "$TMP_DIR/extract/Kitter/Kitter" "$BINARY"
install -m 644 "$TMP_DIR/extract/Kitter/LICENSE" "$APP_DIR/LICENSE"
install -m 644 "$SELF_DIR/icon.png" "$ICON_FILE"
ln -sf "$BINARY" "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Kitter
Comment=A simple, lightweight Skill manager
Exec=${LAUNCHER}
Icon=${ICON_FILE}
Terminal=false
Categories=Development;Utility;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "Kitter installed."
