#!/usr/bin/env bash
# Install the latest FluxCode Development linux-x64 build from GitHub Releases
# into /opt/fluxcode, with a command in /usr/local/bin and a menu entry. The
# SHA256 digest GitHub records for the asset is verified first. Re-run it to
# update.
set -euo pipefail

readonly REPO="MuaraAI/FluxCode"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/fluxcode"
readonly BINARY="${APP_DIR}/fluxcode"
readonly ICON_FILE="${APP_DIR}/fluxcode.png"
readonly LAUNCHER="/usr/local/bin/fluxcode"
readonly DESKTOP_FILE="/usr/share/applications/fluxcode.desktop"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing FluxCode dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
# FluxCode needs a Vulkan loader; git and curl are used by its features
apt-get install -y curl jq git desktop-file-utils libvulkan1 libxkbcommon0 libxkbcommon-x11-0 libwayland-client0 libx11-6 libx11-xcb1 libxcb1 libxcursor1 libxi6 libfontconfig1 mesa-vulkan-drivers

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^FluxCode-.*-linux-x64\\.tar\\.gz$"))] | first'
TAR_URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$TAR_URL" ] || die "no linux x64 archive found in the latest release"
[ -n "$SHA256" ] || die "GitHub records no SHA256 digest for the archive"
FILE="$(basename "$TAR_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$TAR_URL" -o "$TMP_DIR/$FILE" || die "download failed: $TAR_URL"

echo "Verifying the SHA256 checksum..."
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
mkdir "$TMP_DIR/extract"
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR/extract" --strip-components=1
rm -rf "$APP_DIR"
install -d -m 755 "$APP_DIR"
install -m 755 "$TMP_DIR/extract/fluxcode" "$BINARY"
install -m 644 "$TMP_DIR/extract/fluxcode.png" "$ICON_FILE"
ln -sf "$BINARY" "$LAUNCHER"
sed -e "s|^Exec=.*|Exec=${LAUNCHER} %F|" -e "s|^Icon=.*|Icon=${ICON_FILE}|" \
	"$TMP_DIR/extract/fluxcode.desktop" >"$DESKTOP_FILE"
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "FluxCode installed."
