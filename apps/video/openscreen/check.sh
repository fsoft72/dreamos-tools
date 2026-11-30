#!/usr/bin/env bash
# Installed when the openscreen deb package is installed.
dpkg-query -W -f='${Status}' openscreen 2>/dev/null | grep -q "install ok installed"
