#!/usr/bin/env bash
# Installed when the oryxis deb package is installed.
dpkg-query -W -f='${Status}' oryxis 2>/dev/null | grep -q "install ok installed"
