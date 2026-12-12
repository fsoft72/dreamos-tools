#!/usr/bin/env bash
# Installed when the form-wav deb package is installed.
dpkg-query -W -f='${Status}' form-wav 2>/dev/null | grep -q "install ok installed"
