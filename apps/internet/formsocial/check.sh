#!/usr/bin/env bash
# Installed when the form-social deb package is installed.
dpkg-query -W -f='${Status}' form-social 2>/dev/null | grep -q "install ok installed"
