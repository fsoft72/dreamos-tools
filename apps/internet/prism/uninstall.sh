#!/usr/bin/env bash
# Remove the Prism deb package. Settings and downloads in the home folder are left untouched.
set -euo pipefail

apt-get remove -y prism
echo "Prism removed."
