#!/usr/bin/env bash
# Installed when the form-design deb package is installed.
dpkg-query -W -f='${Status}' form-design 2>/dev/null | grep -q "install ok installed"
