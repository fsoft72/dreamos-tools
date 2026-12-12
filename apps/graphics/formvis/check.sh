#!/usr/bin/env bash
# Installed when the form-vis deb package is installed.
dpkg-query -W -f='${Status}' form-vis 2>/dev/null | grep -q "install ok installed"
