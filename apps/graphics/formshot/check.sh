#!/usr/bin/env bash
# Installed when the form-shot deb package is installed.
dpkg-query -W -f='${Status}' form-shot 2>/dev/null | grep -q "install ok installed"
