#!/usr/bin/env bash
# Remove the FormSkills deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-skills
echo "FormSkills removed."
