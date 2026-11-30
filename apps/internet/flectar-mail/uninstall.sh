#!/usr/bin/env bash
# Remove the Flectar Mail deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y flectar-mail
echo "Flectar Mail removed."
