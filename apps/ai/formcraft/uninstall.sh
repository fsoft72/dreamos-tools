#!/usr/bin/env bash
# Remove the FormCraft deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-craft
echo "FormCraft removed."
