#!/usr/bin/env bash
# Remove the Oleafly deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y oleafly
echo "Oleafly removed."
