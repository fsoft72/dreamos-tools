#!/usr/bin/env bash
# Installed when the multron-download-manager deb package is installed.
dpkg-query -W -f='${Status}' multron-download-manager 2>/dev/null | grep -q "install ok installed"
