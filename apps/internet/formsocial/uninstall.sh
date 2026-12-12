#!/usr/bin/env bash
# Remove the FormSocial deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-social
echo "FormSocial removed."
