#!/usr/bin/env bash
# Installed when the voicestudio-electron deb package is installed.
dpkg-query -W -f='${Status}' voicestudio-electron 2>/dev/null | grep -q "install ok installed"
