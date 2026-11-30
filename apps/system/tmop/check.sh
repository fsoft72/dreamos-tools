#!/usr/bin/env bash
# Installed when the tmop deb package is installed.
dpkg-query -W -f='${Status}' tmop 2>/dev/null | grep -q "install ok installed"
