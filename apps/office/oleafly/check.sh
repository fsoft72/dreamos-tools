#!/usr/bin/env bash
# Installed when the oleafly deb package is installed.
dpkg-query -W -f='${Status}' oleafly 2>/dev/null | grep -q "install ok installed"
