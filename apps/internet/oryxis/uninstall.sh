#!/usr/bin/env bash
# Remove the Oryxis deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y oryxis
echo "Oryxis removed."
