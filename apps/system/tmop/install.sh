#!/usr/bin/env bash
# Install the latest TMOP x64 deb from GitHub Releases (SHA256 verified) with
# apt. Re-run it to update; apt pulls in the libraries the package needs.
set -euo pipefail

readonly REPO="tekikaito/tmop"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "this script installs the x86_64 build only"

if ! command -v curl >/dev/null || ! command -v jq >/dev/null; then
	apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
	apt-get install -y curl jq
fi

TMP_DIR="$(mktemp -d)"
chmod 755 "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

DEB_URL="$(jq -r '[.assets[] | select(.name | test("^TMOP-v.*-linux-x64\\.deb$"))] | first | .browser_download_url // empty' "$TMP_DIR/release.json")"
[ -n "$DEB_URL" ] || die "no linux x64 deb found in the latest release"
FILE="$(basename "$DEB_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$DEB_URL" -o "$TMP_DIR/$FILE" || die "download failed: $DEB_URL"
# Each asset has its own checksum file: <asset>.sha256
curl -fsSL "${DEB_URL}.sha256" -o "$TMP_DIR/sum.txt" || die "download failed: ${DEB_URL}.sha256"

echo "Verifying the SHA256 checksum..."
SHA256="$(awk '{ print $1; exit }' "$TMP_DIR/sum.txt")"
[ -n "$SHA256" ] || die "no checksum listed for $FILE"
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing $FILE ..."
apt-get install -y "$TMP_DIR/$FILE"
echo "TMOP installed."
