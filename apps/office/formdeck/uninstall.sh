#!/usr/bin/env bash
# Remove the FormDeck deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-deck
echo "FormDeck removed."
