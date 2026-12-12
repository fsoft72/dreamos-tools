#!/usr/bin/env bash
# Remove the FormEncoder deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-encoder
echo "FormEncoder removed."
