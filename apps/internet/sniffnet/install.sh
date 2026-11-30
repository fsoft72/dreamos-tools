#!/usr/bin/env bash
# Install the latest Sniffnet amd64 deb from GitHub Releases with apt. The release
# publishes no checksum file, so the SHA256 digest GitHub records for the asset
# is used. Re-run it to update; apt pulls in the libraries the package needs.
set -euo pipefail

readonly REPO="GyulyVGC/sniffnet"
readonly API_URL="https://api.github.com/repos/${REPO}/releases/latest"

# Fail with a message and exit status 1.
die() {
	echo "ERROR: $*" >&2
	exit 1
}

command -v apt-get >/dev/null || die "apt-get is required (Debian or Ubuntu)"
[ "$(uname -m)" = "x86_64" ] || die "this script installs the x86_64 build only"

# The package post-install script needs setcap (libcap2-bin) to grant packet capture rights
apt-get update -y || echo "WARNING: apt-get update failed, continuing" >&2
apt-get install -y curl jq libcap2-bin

TMP_DIR="$(mktemp -d)"
chmod 755 "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Looking for the latest release of ${REPO}..."
curl -fsSL "$API_URL" -o "$TMP_DIR/release.json" || die "cannot query $API_URL"

ASSET_FILTER='[.assets[] | select(.name | test("^Sniffnet_LinuxDEB_amd64\\.deb$"))] | first'
DEB_URL="$(jq -r "$ASSET_FILTER | .browser_download_url // empty" "$TMP_DIR/release.json")"
SHA256="$(jq -r "$ASSET_FILTER | .digest // empty" "$TMP_DIR/release.json")"
SHA256="${SHA256#sha256:}"
[ -n "$DEB_URL" ] || die "no amd64 deb found in the latest release"
[ -n "$SHA256" ] || die "GitHub records no SHA256 digest for the deb"
FILE="$(basename "$DEB_URL")"

echo "Downloading $FILE ..."
curl -fL --progress-bar "$DEB_URL" -o "$TMP_DIR/$FILE" || die "download failed: $DEB_URL"

echo "Verifying the SHA256 checksum..."
echo "$SHA256  $TMP_DIR/$FILE" | sha256sum -c - || die "checksum mismatch for $FILE"

echo "Installing $FILE ..."
apt-get install -y "$TMP_DIR/$FILE"
echo "Sniffnet installed."
