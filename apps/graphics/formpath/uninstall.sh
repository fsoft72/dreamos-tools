#!/usr/bin/env bash
# Remove the FormPath deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-path
echo "FormPath removed."
