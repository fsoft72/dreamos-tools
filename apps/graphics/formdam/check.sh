#!/usr/bin/env bash
# Installed when the form-dam deb package is installed.
dpkg-query -W -f='${Status}' form-dam 2>/dev/null | grep -q "install ok installed"
