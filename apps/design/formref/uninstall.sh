#!/usr/bin/env bash
# Remove the FormRef deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-ref
echo "FormRef removed."
