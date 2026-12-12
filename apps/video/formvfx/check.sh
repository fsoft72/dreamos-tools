#!/usr/bin/env bash
# Installed when the form-vfx deb package is installed.
dpkg-query -W -f='${Status}' form-vfx 2>/dev/null | grep -q "install ok installed"
