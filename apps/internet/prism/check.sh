#!/usr/bin/env bash
# Installed when the prism deb package is installed.
dpkg-query -W -f='${Status}' prism 2>/dev/null | grep -q "install ok installed"
