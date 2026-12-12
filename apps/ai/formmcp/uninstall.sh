#!/usr/bin/env bash
# Remove the FormMCP deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-mcp
echo "FormMCP removed."
