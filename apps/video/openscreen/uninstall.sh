#!/usr/bin/env bash
# Remove the Openscreen deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y openscreen
echo "Openscreen removed."
