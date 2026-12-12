#!/usr/bin/env bash
# Remove the FormBlocks deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-blocks
echo "FormBlocks removed."
