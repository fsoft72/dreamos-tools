#!/usr/bin/env bash
# Install the latest Quiet.md x86_64 AppImage from GitHub Releases (SHA256
# verified against the release SHA256SUMS). The release has no deb, so the
# AppImage is unpacked into /opt/quiet-md (no FUSE needed), with a command in
# /usr/local/bin and a menu entry. Re-run it to update.
set -euo pipefail

readonly REPO="s1dashu/quiet-md"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/quiet-md"
readonly BINARY="${APP_DIR}/bin/quiet_md"
readonly ICON_FILE="${APP_DIR}/quiet-md.png"
readonly LAUNCHER="/usr/local/bin/quiet-md"
readonly DESKTOP_FILE="/usr/share/applications/quiet-md.desktop"
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SELF_DIR

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing Quiet.md dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils libvulkan1 libxkbcommon0 libxkbcommon-x11-0 libwayland-client0 libx11-6 libx11-xcb1 libxcb1 libxcursor1 libxi6 libfontconfig1 mesa-vulkan-drivers

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

APP_URL="$(jq -r '[.assets[] | select(.name | test("^quiet-md-.*-x86_64\\.AppImage$"))] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
SUMS_URL="$(jq -r '[.assets[] | select(.name == "SHA256SUMS")] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
[ -n "$APP_URL" ] || die "no x86_64 AppImage found in the latest release"
[ -n "$SUMS_URL" ] || die "the release publishes no SHA256 checksums"
FILE="$(basename "$APP_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$APP_URL" -o "$TMP_DIR/$FILE" || die "download failed: $APP_URL"
curl -fsSL "$SUMS_URL" -o "$TMP_DIR/sums.txt" || die "download failed: $SUMS_URL"

echo "Verifying the SHA256 checksum..."
SHA256="$(awk -v f="$FILE" '{ n = $2; sub(/^\*/, "", n) } n == f { print $1 }' "$TMP_DIR/sums.txt")"
[ -n "$SHA256" ] || die "no checksum listed for $FILE"
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
chmod +x "$TMP_DIR/$FILE"
(cd "$TMP_DIR" && "./$FILE" --appimage-extract >/dev/null)
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR"
cp -a "$TMP_DIR"/squashfs-root/usr/. "$APP_DIR"/
chmod -R go+rX "$APP_DIR"
install -m 644 "$SELF_DIR/icon.png" "$ICON_FILE"
# Wrapper: the bundled xkbcommon needs its own Compose data, as in the AppImage AppRun
cat >"$LAUNCHER" <<LAUNCH
#!/bin/sh
export XLOCALEDIR="${APP_DIR}/share/X11/locale"
exec "${BINARY}" "\$@"
LAUNCH
chmod 755 "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Quiet.md
Comment=Local-first notes app and rich-text editor
Exec=${LAUNCHER} %U
Icon=${ICON_FILE}
Terminal=false
Categories=Office;TextEditor;
MimeType=text/markdown;text/x-markdown;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "Quiet.md installed."
