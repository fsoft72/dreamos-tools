#!/usr/bin/env bash
# Installed when the form-deck deb package is installed.
dpkg-query -W -f='${Status}' form-deck 2>/dev/null | grep -q "install ok installed"
