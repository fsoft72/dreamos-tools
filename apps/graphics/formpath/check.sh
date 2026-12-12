#!/usr/bin/env bash
# Installed when the form-path deb package is installed.
dpkg-query -W -f='${Status}' form-path 2>/dev/null | grep -q "install ok installed"
