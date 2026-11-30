#!/usr/bin/env bash
# Installed when the sniffnet deb package is installed.
dpkg-query -W -f='${Status}' sniffnet 2>/dev/null | grep -q "install ok installed"
