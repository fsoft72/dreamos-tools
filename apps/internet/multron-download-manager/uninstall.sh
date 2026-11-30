#!/usr/bin/env bash
# Remove the Multron Download Manager deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y multron-download-manager
echo "Multron Download Manager removed."
