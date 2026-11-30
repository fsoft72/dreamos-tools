#!/usr/bin/env bash
# Remove the Finoinc deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y finoinc
echo "Finoinc removed."
