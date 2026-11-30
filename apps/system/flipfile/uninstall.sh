#!/usr/bin/env bash
# Remove the FlipFile deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y flipfile
echo "FlipFile removed."
