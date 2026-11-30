#!/usr/bin/env bash
# Installed when the todofy deb package is installed.
dpkg-query -W -f='${Status}' todofy 2>/dev/null | grep -q "install ok installed"
