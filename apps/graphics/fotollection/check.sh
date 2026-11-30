#!/usr/bin/env bash
# Installed when the fotollection deb package is installed.
dpkg-query -W -f='${Status}' fotollection 2>/dev/null | grep -q "install ok installed"
