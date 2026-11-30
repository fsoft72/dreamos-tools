#!/usr/bin/env bash
# Installed when the backtickle deb package is installed.
dpkg-query -W -f='${Status}' backtickle 2>/dev/null | grep -q "install ok installed"
