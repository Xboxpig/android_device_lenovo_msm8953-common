#!/system/bin/sh

# The first recovery gadget enumeration is sometimes missed by the host/WSL
# USB handoff. Rebind once after recovery has settled, matching the UI toggle.
sleep 15
setprop sys.usb.config none
sleep 1
setprop sys.usb.config adb
