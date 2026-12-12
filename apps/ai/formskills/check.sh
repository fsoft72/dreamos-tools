#!/usr/bin/env bash
# Installed when the form-skills deb package is installed.
dpkg-query -W -f='${Status}' form-skills 2>/dev/null | grep -q "install ok installed"
