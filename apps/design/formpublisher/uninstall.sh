#!/usr/bin/env bash
# Remove the FormPublisher deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-publisher
echo "FormPublisher removed."
