#!/usr/bin/env bash
# Installed when the form-at deb package is installed.
dpkg-query -W -f='${Status}' form-at 2>/dev/null | grep -q "install ok installed"
