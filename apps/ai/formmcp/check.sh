#!/usr/bin/env bash
# Installed when the form-mcp deb package is installed.
dpkg-query -W -f='${Status}' form-mcp 2>/dev/null | grep -q "install ok installed"
