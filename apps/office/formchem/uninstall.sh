#!/usr/bin/env bash
# Remove the FormChem deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-chem
echo "FormChem removed."
