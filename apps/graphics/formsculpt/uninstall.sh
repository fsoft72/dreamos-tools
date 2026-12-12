#!/usr/bin/env bash
# Remove the FormSculpt deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-sculpt
echo "FormSculpt removed."
