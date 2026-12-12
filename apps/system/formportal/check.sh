#!/usr/bin/env bash
# Installed when the form-portal deb package is installed.
dpkg-query -W -f='${Status}' form-portal 2>/dev/null | grep -q "install ok installed"
