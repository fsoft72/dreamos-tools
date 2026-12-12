#!/usr/bin/env bash
# Remove the FormPortal deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-portal
echo "FormPortal removed."
