#!/usr/bin/env bash
# Installed when the markview deb package is installed.
dpkg-query -W -f='${Status}' markview 2>/dev/null | grep -q "install ok installed"
