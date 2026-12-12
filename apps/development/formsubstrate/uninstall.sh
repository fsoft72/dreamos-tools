#!/usr/bin/env bash
# Remove the FormSubstrate deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y substrate
echo "FormSubstrate removed."
