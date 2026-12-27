#!/bin/sh
# Install battery-charge-limit: the script, the systemd service and
# a default config file (only if you do not have one yet).

set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: please run this installer as root (use sudo)." >&2
    exit 1
fi

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_FILE=/usr/local/bin/battery-charge-limit.sh
UNIT_FILE=/etc/systemd/system/battery-charge-limit.service
CONFIG_FILE=/etc/default/battery-charge-limit

install -m 755 "$SRC_DIR/battery-charge-limit.sh" "$BIN_FILE"
install -m 644 "$SRC_DIR/systemd/battery-charge-limit.service" "$UNIT_FILE"

if [ -e "$CONFIG_FILE" ]; then
    echo "Config already exists, not changed: $CONFIG_FILE"
else
    install -m 644 "$SRC_DIR/config/battery-charge-limit.example" "$CONFIG_FILE"
    echo "Config created: $CONFIG_FILE"
fi

systemctl daemon-reload
systemctl enable --now battery-charge-limit.service

echo "Done. The charge limit is active and will be set at every boot."
echo "To change the limit, edit $CONFIG_FILE and run:"
echo "  sudo systemctl restart battery-charge-limit.service"
