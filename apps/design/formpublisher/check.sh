#!/usr/bin/env bash
# Installed when the form-publisher deb package is installed.
dpkg-query -W -f='${Status}' form-publisher 2>/dev/null | grep -q "install ok installed"
