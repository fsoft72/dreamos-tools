#!/usr/bin/env bash
# Installed when the flipfile deb package is installed.
dpkg-query -W -f='${Status}' flipfile 2>/dev/null | grep -q "install ok installed"
