#!/usr/bin/env bash
# Installed when the form-rig deb package is installed.
dpkg-query -W -f='${Status}' form-rig 2>/dev/null | grep -q "install ok installed"
