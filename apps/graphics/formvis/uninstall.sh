#!/usr/bin/env bash
# Remove the FormVis deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-vis
echo "FormVis removed."
