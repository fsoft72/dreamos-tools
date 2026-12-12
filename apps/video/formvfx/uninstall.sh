#!/usr/bin/env bash
# Remove the FormVFX deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-vfx
echo "FormVFX removed."
