#!/bin/sh
# Remove battery-charge-limit from the system.
# Your config file is kept, in case you install it again later.

set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: please run this uninstaller as root (use sudo)." >&2
    exit 1
fi

systemctl disable --now battery-charge-limit.service 2>/dev/null || true

rm -f /etc/systemd/system/battery-charge-limit.service
rm -f /usr/local/bin/battery-charge-limit.sh

systemctl daemon-reload

echo "Removed the service and the script."
echo "The config file was kept: /etc/default/battery-charge-limit"
echo "To remove it too, run: sudo rm /etc/default/battery-charge-limit"
echo "Note: the current charge limit stays until the next restart."
