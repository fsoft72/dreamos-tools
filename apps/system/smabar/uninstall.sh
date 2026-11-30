#!/usr/bin/env bash
# Remove the smabar deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y smabar
echo "smabar removed."
