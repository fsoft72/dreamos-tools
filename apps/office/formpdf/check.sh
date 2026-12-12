#!/usr/bin/env bash
# Installed when the form-pdf deb package is installed.
dpkg-query -W -f='${Status}' form-pdf 2>/dev/null | grep -q "install ok installed"
