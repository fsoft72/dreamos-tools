#!/usr/bin/env bash
# Remove the PI Desktop deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y pi-desktop
echo "PI Desktop removed."
