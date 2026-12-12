#!/usr/bin/env bash
# Installed when the form-avatar deb package is installed.
dpkg-query -W -f='${Status}' form-avatar 2>/dev/null | grep -q "install ok installed"
