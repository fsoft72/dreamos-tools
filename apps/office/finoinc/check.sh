#!/usr/bin/env bash
# Installed when the finoinc deb package is installed.
dpkg-query -W -f='${Status}' finoinc 2>/dev/null | grep -q "install ok installed"
