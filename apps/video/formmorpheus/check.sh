#!/usr/bin/env bash
# Installed when the form-morpheus deb package is installed.
dpkg-query -W -f='${Status}' form-morpheus 2>/dev/null | grep -q "install ok installed"
