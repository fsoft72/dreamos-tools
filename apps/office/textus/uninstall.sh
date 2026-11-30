#!/usr/bin/env bash
# Remove the Textus deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y textus
echo "Textus removed."
