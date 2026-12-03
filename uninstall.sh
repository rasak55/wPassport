#!/usr/bin/env bash
set -euo pipefail

echo "Uninstalling wPassport+ (WD Passport Security)..."

if [ "${EUID}" -ne 0 ]; then
    exec pkexec "$0" "$@"
fi

rm -f /usr/local/bin/wdpassport-utils.py
rm -f /usr/local/bin/wdpassport-utils
rm -f /usr/local/bin/wdpassport-security-gui
rm -f /usr/share/applications/wdpassport-security.desktop

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database /usr/share/applications || true
fi

echo "Uninstalled successfully."
