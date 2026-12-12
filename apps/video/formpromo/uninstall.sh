#!/usr/bin/env bash
# Remove the FormPromo deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-promo
echo "FormPromo removed."
