#!/bin/sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "Run: sudo ./install.sh" >&2; exit 1; }

modprobe xpad
mkdir -p /etc/modules-load.d /etc/udev/rules.d
printf '%s\n' 'xpad' > /etc/modules-load.d/xpad-0283.conf
cat > /etc/udev/rules.d/90-xpad-0283-xpad.rules <<'EOF'
ACTION=="add", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="0283", ATTR{idProduct}=="0001", RUN+="/bin/sh -c 'echo 0283 0001 > /sys/bus/usb/drivers/xpad/new_id'"
EOF
printf '%s\n' '0283 0001' > /sys/bus/usb/drivers/xpad/new_id
udevadm control --reload-rules
echo "Installed workaround for USB ID 0283:0001. Reconnect the controller in X-input mode and check lsusb -t."
