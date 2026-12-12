#!/usr/bin/env bash
# Remove the FormCAD deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-cad
echo "FormCAD removed."
