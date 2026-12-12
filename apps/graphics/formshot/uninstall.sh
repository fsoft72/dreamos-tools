#!/usr/bin/env bash
# Remove the FormShot deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-shot
echo "FormShot removed."
