#!/usr/bin/env bash
# Remove the FormRig deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-rig
echo "FormRig removed."
