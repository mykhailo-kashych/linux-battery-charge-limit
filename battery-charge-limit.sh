#!/bin/sh
# Set the battery charge limit on Linux.
# It finds the battery by itself, so the name (BAT0, BAT1) is not hardcoded.
# The limit comes from the BATTERY_CHARGE_LIMIT variable (default: 80).

set -eu

LIMIT="${BATTERY_CHARGE_LIMIT:-80}"

# The limit must be a whole number.
case "$LIMIT" in
    ''|*[!0-9]*)
        echo "Error: charge limit must be a whole number, got '$LIMIT'." >&2
        exit 1
        ;;
esac

# The limit must be a percentage from 1 to 100.
if [ "$LIMIT" -lt 1 ] || [ "$LIMIT" -gt 100 ]; then
    echo "Error: charge limit must be between 1 and 100, got $LIMIT." >&2
    exit 1
fi

found=0

for file in /sys/class/power_supply/BAT*/charge_control_end_threshold; do
    [ -e "$file" ] || continue
    echo "$LIMIT" > "$file"
    echo "Charge limit set to ${LIMIT}% in $file"
    found=1
done

if [ "$found" -eq 0 ]; then
    echo "Error: no battery with charge limit support was found." >&2
    exit 1
fi
