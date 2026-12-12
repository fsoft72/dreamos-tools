#!/usr/bin/env bash
# Remove FormSlot. The data in ~/.formslot is left untouched.
set -euo pipefail

rm -rf /opt/formslot
rm -f /usr/local/bin/formslot
echo "FormSlot removed."
