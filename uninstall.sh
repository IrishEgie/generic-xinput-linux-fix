#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "Run: sudo ./uninstall.sh" >&2; exit 1; }
rm -f /etc/modules-load.d/xpad-0283.conf
rm -f /etc/udev/rules.d/90-xpad-0283-xpad.rules
udevadm control --reload-rules
echo "Removed persistent configuration. The runtime dynamic-ID entry may remain until xpad unloads or reboot."
