#!/usr/bin/env bash
# Remove the NeoHtop deb package.
set -euo pipefail

apt-get remove -y neo-htop
echo "NeoHtop removed."
