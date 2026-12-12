#!/usr/bin/env bash
# Remove the FormDepth deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-depth
echo "FormDepth removed."
