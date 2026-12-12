#!/usr/bin/env bash
# Remove the Form.md deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-md
echo "Form.md removed."
