#!/usr/bin/env bash
# Remove the FormSurface deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-surface
echo "FormSurface removed."
