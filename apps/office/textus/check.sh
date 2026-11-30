#!/usr/bin/env bash
# Installed when the textus deb package is installed.
dpkg-query -W -f='${Status}' textus 2>/dev/null | grep -q "install ok installed"
