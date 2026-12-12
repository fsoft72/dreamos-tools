#!/usr/bin/env bash
# Installed when the form-net deb package is installed.
dpkg-query -W -f='${Status}' form-net 2>/dev/null | grep -q "install ok installed"
