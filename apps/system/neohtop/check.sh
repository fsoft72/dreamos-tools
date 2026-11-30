#!/usr/bin/env bash
# Installed when the neo-htop deb package is installed.
dpkg-query -W -f='${Status}' neo-htop 2>/dev/null | grep -q "install ok installed"
