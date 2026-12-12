#!/usr/bin/env bash
# Remove the FormTray deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-tray
echo "FormTray removed."
