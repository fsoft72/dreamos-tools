#!/usr/bin/env bash
# Remove the FormWav deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-wav
echo "FormWav removed."
