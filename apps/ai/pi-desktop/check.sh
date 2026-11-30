#!/usr/bin/env bash
# Installed when the pi-desktop deb package is installed.
dpkg-query -W -f='${Status}' pi-desktop 2>/dev/null | grep -q "install ok installed"
