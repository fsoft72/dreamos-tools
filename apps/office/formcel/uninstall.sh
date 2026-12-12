#!/usr/bin/env bash
# Remove the FormCel deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-cel
echo "FormCel removed."
