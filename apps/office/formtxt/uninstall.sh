#!/usr/bin/env bash
# Remove the FormTxt deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-txt
echo "FormTxt removed."
