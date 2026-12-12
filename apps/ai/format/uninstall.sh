#!/usr/bin/env bash
# Remove the FormAT deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-at
echo "FormAT removed."
