#!/usr/bin/env bash
# Installed when the form-md deb package is installed.
dpkg-query -W -f='${Status}' form-md 2>/dev/null | grep -q "install ok installed"
