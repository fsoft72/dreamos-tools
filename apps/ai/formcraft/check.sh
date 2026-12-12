#!/usr/bin/env bash
# Installed when the form-craft deb package is installed.
dpkg-query -W -f='${Status}' form-craft 2>/dev/null | grep -q "install ok installed"
