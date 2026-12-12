#!/usr/bin/env bash
# Installed when the substrate deb package is installed.
dpkg-query -W -f='${Status}' substrate 2>/dev/null | grep -q "install ok installed"
