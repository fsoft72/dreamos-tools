#!/usr/bin/env bash
# Remove the todofy deb package. Tasks and settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y todofy
echo "todofy removed."
