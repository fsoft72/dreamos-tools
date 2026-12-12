#!/usr/bin/env bash
# Remove the FormPDF deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-pdf
echo "FormPDF removed."
