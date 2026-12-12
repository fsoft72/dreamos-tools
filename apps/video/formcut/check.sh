#!/usr/bin/env bash
# Installed when the form-cut deb package is installed.
dpkg-query -W -f='${Status}' form-cut 2>/dev/null | grep -q "install ok installed"
