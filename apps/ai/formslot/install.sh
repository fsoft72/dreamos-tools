#!/usr/bin/env bash
# Install the latest FormSlot command line build from GitHub Releases into
# /opt/formslot, with a command in /usr/local/bin. The SHA256 digest GitHub
# records for the asset is verified first. Re-run it to update.
set -euo pipefail

readonly REPO="nodemode-dev/formslot"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"
readonly APP_DIR="/opt/formslot"
readonly LAUNCHER="/usr/local/bin/formslot"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "this script installs the x86_64 build only"

apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq git

TMP_DIR="$(mktemp -d)"
chmod 755 "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^formslot-.*-linux-x64\\.tar\\.gz$"))] | first'
URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$URL" ] || die "no Linux archive found in the latest release"
[ -n "$SHA256" ] || die "GitHub records no SHA256 digest for the Linux archive"
FILE="$(basename "$URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$URL" -o "$TMP_DIR/$FILE" || die "download failed: $URL"

echo "Verifying the SHA256 checksum..."
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into $APP_DIR ..."
mkdir "$TMP_DIR/extract"
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR/extract" --strip-components=1 --no-same-owner
rm -rf "$APP_DIR"
cp -a "$TMP_DIR/extract" "$APP_DIR"
chmod -R go+rX "$APP_DIR"
ln -sf "$APP_DIR/formslot" "$LAUNCHER"

echo "FormSlot installed. Run 'formslot setup' for the guided first-time setup."
