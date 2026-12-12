#!/usr/bin/env bash
# Installed when the form-surface deb package is installed.
dpkg-query -W -f='${Status}' form-surface 2>/dev/null | grep -q "install ok installed"
