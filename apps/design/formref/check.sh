#!/usr/bin/env bash
# Installed when the form-ref deb package is installed.
dpkg-query -W -f='${Status}' form-ref 2>/dev/null | grep -q "install ok installed"
