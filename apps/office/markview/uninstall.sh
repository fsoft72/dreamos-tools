#!/usr/bin/env bash
# Remove the markview deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y markview
echo "markview removed."
