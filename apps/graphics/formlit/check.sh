#!/usr/bin/env bash
# Installed when the form-lit deb package is installed.
dpkg-query -W -f='${Status}' form-lit 2>/dev/null | grep -q "install ok installed"
