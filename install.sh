#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing wPassport+ (WD Passport Security)..."

if [ "${EUID}" -ne 0 ]; then
    exec pkexec "$0" "$@"
fi

install -m 755 "${SCRIPT_DIR}/bin/wdpassport-utils.py" /usr/local/bin/wdpassport-utils.py
ln -sf /usr/local/bin/wdpassport-utils.py /usr/local/bin/wdpassport-utils
install -m 755 "${SCRIPT_DIR}/bin/wdpassport-security-gui" /usr/local/bin/wdpassport-security-gui
install -m 644 "${SCRIPT_DIR}/desktop/wdpassport-security.desktop" /usr/share/applications/wdpassport-security.desktop

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database /usr/share/applications || true
fi

echo "Done! You can now launch 'WD Passport Security' from your application menu or run 'sudo wdpassport-utils'."
