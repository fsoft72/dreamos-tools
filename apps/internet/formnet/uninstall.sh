#!/usr/bin/env bash
# Remove the FormNET deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-net
echo "FormNET removed."
