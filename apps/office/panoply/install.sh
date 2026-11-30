#!/usr/bin/env bash
# Install the latest Panoply x64 archive from GitHub Releases system-wide under
# /usr/local (programs, modules, menu entry and icons) using the installer
# shipped in the archive. The SHA256 digest GitHub records for the asset is
# verified first. Re-run it to update.
set -euo pipefail

readonly REPO="anzal1/panoply"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing Panoply dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils libvulkan1 libxkbcommon0 libxkbcommon-x11-0 libwayland-client0 libx11-6 libx11-xcb1 libxcb1 libxcursor1 libxi6 libfontconfig1

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^Panoply-.*-linux-x64\\.tar\\.gz$"))] | first'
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

echo "Installing into /usr/local ..."
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR"
sh "$TMP_DIR"/Panoply-*-linux-x64/install.sh /usr/local
echo "Panoply installed."
