#!/usr/bin/env bash
# Remove the FormMorpheus deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-morpheus
echo "FormMorpheus removed."
