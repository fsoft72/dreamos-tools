#!/usr/bin/env bash
# Install the latest FormREC Linux build from GitHub Releases. The release has
# no deb, only a zip holding an AppImage, which is unpacked into /opt/formrec
# (no FUSE needed), with a command in /usr/local/bin and a menu entry. The
# SHA256 digest GitHub records for the zip is verified. Re-run it to update.
set -euo pipefail

readonly REPO="nodemode-dev/formREC"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/formrec"
readonly DESKTOP_FILE="/usr/share/applications/formrec.desktop"
readonly LAUNCHER="/usr/local/bin/formrec"
SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SELF_DIR

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "this script installs the x86_64 build only"

apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq unzip desktop-file-utils

TMP_DIR="$(mktemp -d)"
chmod 755 "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^formrec-.*-linux-x64\\.zip$"))] | first'
URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$URL" ] || die "no Linux zip found in the latest release"
[ -n "$SHA256" ] || die "GitHub records no SHA256 digest for the Linux zip"
FILE="$(basename "$URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$URL" -o "$TMP_DIR/$FILE" || die "download failed: $URL"

echo "Verifying the SHA256 checksum..."
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
unzip -q "$TMP_DIR/$FILE" -d "$TMP_DIR/extract"
chmod +x "$TMP_DIR/extract/FormREC.AppImage"
(cd "$TMP_DIR" && ./extract/FormREC.AppImage --appimage-extract >/dev/null)
rm -rf "$APP_DIR"
cp -a "$TMP_DIR/squashfs-root" "$APP_DIR"
chmod -R go+rX "$APP_DIR"
install -m 644 "$SELF_DIR/icon.png" "$APP_DIR/formrec-icon.png"

# AppRun expects APPDIR, which the AppImage runtime would normally set.
cat >"$LAUNCHER" <<LAUNCH
#!/bin/sh
export APPDIR="${APP_DIR}"
exec "${APP_DIR}/AppRun" "\$@"
LAUNCH
chmod 755 "$LAUNCHER"

cat >"$DESKTOP_FILE" <<DESKTOP
[Desktop Entry]
Type=Application
Name=FormREC
Comment=Recordings, walkthroughs and live feeds
Exec=${LAUNCHER}
Icon=${APP_DIR}/formrec-icon.png
Terminal=false
Categories=AudioVideo;Video;Recorder;
DESKTOP
update-desktop-database /usr/share/applications 2>/dev/null || true

echo "FormREC installed."
