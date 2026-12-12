#!/usr/bin/env bash
# Installed when the form-tools deb package is installed.
dpkg-query -W -f='${Status}' form-tools 2>/dev/null | grep -q "install ok installed"
