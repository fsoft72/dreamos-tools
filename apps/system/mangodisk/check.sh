#!/usr/bin/env bash
# Installed when the mango-disk deb package is installed.
dpkg-query -W -f='${Status}' mango-disk 2>/dev/null | grep -q "install ok installed"
