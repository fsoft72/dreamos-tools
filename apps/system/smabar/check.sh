#!/usr/bin/env bash
# Installed when the smabar deb package is installed.
dpkg-query -W -f='${Status}' smabar 2>/dev/null | grep -q "install ok installed"
