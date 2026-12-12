#!/usr/bin/env bash
# Installed when the form-promo deb package is installed.
dpkg-query -W -f='${Status}' form-promo 2>/dev/null | grep -q "install ok installed"
