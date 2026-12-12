#!/usr/bin/env bash
# Installed when the form-cite deb package is installed.
dpkg-query -W -f='${Status}' form-cite 2>/dev/null | grep -q "install ok installed"
