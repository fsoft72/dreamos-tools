#!/usr/bin/env bash
# Remove the Sniffnet deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y sniffnet
echo "Sniffnet removed."
