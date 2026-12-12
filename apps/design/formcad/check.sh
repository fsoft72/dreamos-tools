#!/usr/bin/env bash
# Installed when the form-cad deb package is installed.
dpkg-query -W -f='${Status}' form-cad 2>/dev/null | grep -q "install ok installed"
