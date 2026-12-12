#!/usr/bin/env bash
# Remove the FormDAM deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-dam
echo "FormDAM removed."
