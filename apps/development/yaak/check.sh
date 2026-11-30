#!/usr/bin/env bash
# Installed when the yaak deb package is installed.
dpkg-query -W -f='${Status}' yaak 2>/dev/null | grep -q "install ok installed"
