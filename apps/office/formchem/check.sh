#!/usr/bin/env bash
# Installed when the form-chem deb package is installed.
dpkg-query -W -f='${Status}' form-chem 2>/dev/null | grep -q "install ok installed"
