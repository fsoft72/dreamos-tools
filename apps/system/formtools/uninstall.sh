#!/usr/bin/env bash
# Remove the FormTools deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-tools
echo "FormTools removed."
