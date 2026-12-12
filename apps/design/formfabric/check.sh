#!/usr/bin/env bash
# Installed when the form-fabric deb package is installed.
dpkg-query -W -f='${Status}' form-fabric 2>/dev/null | grep -q "install ok installed"
