#!/usr/bin/env bash
# Install the latest disktree x86_64 build from GitHub Releases (SHA256
# verified) system-wide under /usr/local: binary, menu entry and icon, using
# the installer shipped in the release archive. Re-run it to update.
set -euo pipefail

readonly REPO="tobi/disktree"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "only x86_64 builds are installed by this script"

echo "Installing disktree dependencies..."
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq desktop-file-utils

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

TAR_URL="$(jq -r '[.assets[] | select(.name | test("^disktree-.*-x86_64-linux\\.tar\\.gz$"))] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
[ -n "$TAR_URL" ] || die "no linux x86_64 build found in the latest release"
FILE="$(basename "$TAR_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$TAR_URL" -o "$TMP_DIR/$FILE" || die "download failed: $TAR_URL"
# Each asset has its own checksum file: <asset>.sha256
curl -fsSL "${TAR_URL}.sha256" -o "$TMP_DIR/sum.txt" || die "download failed: ${TAR_URL}.sha256"

echo "Verifying the SHA256 checksum..."
SHA256="$(awk '{ print $1; exit }' "$TMP_DIR/sum.txt")"
[ -n "$SHA256" ] || die "no checksum listed for $FILE"
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing into /usr/local ..."
tar -xzf "$TMP_DIR/$FILE" -C "$TMP_DIR"
PREFIX=/usr/local sh "$TMP_DIR"/disktree-*-x86_64-linux/install.sh
echo "disktree installed."
