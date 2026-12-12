#!/usr/bin/env bash
# Installed when the form-ledger deb package is installed.
dpkg-query -W -f='${Status}' form-ledger 2>/dev/null | grep -q "install ok installed"
