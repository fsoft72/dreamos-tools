#!/usr/bin/env bash
# Installed when the form-blocks deb package is installed.
dpkg-query -W -f='${Status}' form-blocks 2>/dev/null | grep -q "install ok installed"
