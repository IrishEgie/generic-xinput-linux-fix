# Generic X-Input Linux Fix (USB ID `0283:0001`)

A reversible workaround for generic USB gamepads that expose the X-Input interface as USB vendor/product ID `0283:0001`, but are not automatically claimed by Linux's `xpad` driver.

## Tested controller

The workaround was tested with the **Fantech Shooter III WGP13S**.

With the controller switched to **X-input mode**, it enumerated as USB `0283:0001`. On CachyOS kernel `7.3.9-1-cachyos`, interface 0 was initially unclaimed while interface 1 was handled by `usbhid`. Adding the USB ID to the runtime `xpad` driver's dynamic ID table made interface 0 bind to `xpad`.

The system then exposed `Generic X-Box pad` and `Microsoft X-Box 360 pad 0`. Gamepad Tester detected the controller, and vibration/rumble was physically confirmed.

## Other potentially affected controllers

USB IDs identify the USB device firmware/controller board, not necessarily the retail brand printed on the shell. The same board or firmware may be sold under different brands and model names, so other unbranded or rebranded X-Input gamepads may also report `0283:0001`.

A CachyOS forum report describes a **ShenZhen ShanWan Technology ZD-V+ Wired Gaming Controller** using a **Compx wireless dongle** that reports `0283:0001` (the wired controller/dongle identity in that report is not the same as the Fantech test device). This is a community report, not a device independently tested with this repository.

**Do not assume compatibility from appearance or brand alone.** Before applying the workaround, switch the controller to X-input mode and check:

```sh
lsusb
```

Only proceed if the controller actually reports `ID 0283:0001`. Even with the same ID, interface layout and behavior may vary between firmware revisions.

## Install (Arch-family systems)

Put the controller in X-input mode, connect it, then run:

```sh
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

Disconnect and reconnect the controller. Verify with:

```sh
lsusb -t
```

The X-input interface should show `Driver=xpad`.

## Uninstall

```sh
sudo ./uninstall.sh
```

## What it changes

- `/etc/modules-load.d/xpad-0283.conf`
- `/etc/udev/rules.d/90-xpad-0283-xpad.rules`

The udev rule adds `0283:0001` to `xpad` when a matching USB device is connected. The keyboard/mouse interface remains handled by `usbhid`.

Requirements: a kernel with the `xpad` module and sysfs dynamic-ID support. The scripts target Arch-family systems; other distributions are untested.

This is a device-specific workaround, not a universal gamepad driver or a guarantee that every controller reporting this ID will work. D-input mode is not changed. The runtime `new_id` entry is recreated by udev when the matching device is connected.

## Reporting test results

If you test another controller, please report:

- Brand and exact model
- USB ID in X-input mode (`lsusb` output; redact serial numbers)
- Distribution and kernel version
- Whether buttons, sticks, triggers, and rumble work
- `lsusb -t` output

Please distinguish confirmed tests from suspected compatibility based only on the USB ID.

## License

MIT. See [LICENSE](LICENSE).
