#!/usr/bin/env bash
# Remove the FormLedger deb package. Settings in the home folder are left untouched.
set -euo pipefail

apt-get remove -y form-ledger
echo "FormLedger removed."
