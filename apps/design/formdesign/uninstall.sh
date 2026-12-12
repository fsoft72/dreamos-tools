#!/usr/bin/env bash
# Remove the FormDesign deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-design
echo "FormDesign removed."
