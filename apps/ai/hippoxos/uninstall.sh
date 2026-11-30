#!/usr/bin/env bash
# Remove the HippoxOS deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y hippox-os
echo "HippoxOS removed."
