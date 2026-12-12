#!/usr/bin/env bash
# Installed when the form-encoder deb package is installed.
dpkg-query -W -f='${Status}' form-encoder 2>/dev/null | grep -q "install ok installed"
