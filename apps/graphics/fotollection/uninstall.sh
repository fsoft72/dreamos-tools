#!/usr/bin/env bash
# Remove the Fotollection deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y fotollection
echo "Fotollection removed."
