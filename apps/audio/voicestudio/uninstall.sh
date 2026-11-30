#!/usr/bin/env bash
# Remove the VoiceStudio deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y voicestudio-electron
echo "VoiceStudio removed."
