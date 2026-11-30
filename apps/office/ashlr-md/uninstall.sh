#!/usr/bin/env bash
# Remove the Ashlr MD deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y ashlr-md
echo "Ashlr MD removed."
