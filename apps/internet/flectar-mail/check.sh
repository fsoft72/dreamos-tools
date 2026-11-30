#!/usr/bin/env bash
# Installed when the flectar-mail deb package is installed.
dpkg-query -W -f='${Status}' flectar-mail 2>/dev/null | grep -q "install ok installed"
