#!/usr/bin/env bash
# Remove the FormCite deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-cite
echo "FormCite removed."
