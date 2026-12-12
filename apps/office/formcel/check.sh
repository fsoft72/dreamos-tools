#!/usr/bin/env bash
# Installed when the form-cel deb package is installed.
dpkg-query -W -f='${Status}' form-cel 2>/dev/null | grep -q "install ok installed"
