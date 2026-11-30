#!/usr/bin/env bash
# Remove the Backtickle deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y backtickle
echo "Backtickle removed."
