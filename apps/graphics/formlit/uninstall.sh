#!/usr/bin/env bash
# Remove the FormLit deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-lit
echo "FormLit removed."
