#!/usr/bin/env bash
# Remove the TMOP deb package.
set -euo pipefail

apt-get remove -y tmop
echo "TMOP removed."
