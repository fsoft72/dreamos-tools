#!/usr/bin/env bash
# Remove the FormFabric deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-fabric
echo "FormFabric removed."
