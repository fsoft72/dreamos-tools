#!/usr/bin/env bash
# Installed when the form-tray deb package is installed.
dpkg-query -W -f='${Status}' form-tray 2>/dev/null | grep -q "install ok installed"
