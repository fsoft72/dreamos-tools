#!/usr/bin/env bash
# Remove the MangoDisk deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y mango-disk
echo "MangoDisk removed."
