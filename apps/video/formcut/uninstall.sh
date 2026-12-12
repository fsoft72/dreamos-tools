#!/usr/bin/env bash
# Remove the FormCut deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-cut
echo "FormCut removed."
