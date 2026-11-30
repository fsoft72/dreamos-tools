#!/usr/bin/env bash
# Installed when the ashlr-md deb package is installed.
dpkg-query -W -f='${Status}' ashlr-md 2>/dev/null | grep -q "install ok installed"
