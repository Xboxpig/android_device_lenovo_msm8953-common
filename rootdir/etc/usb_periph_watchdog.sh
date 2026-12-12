#! /vendor/bin/sh
# usb_periph_watchdog.sh - TB8703N USB data-recovery watchdog
#
# Symptom: after the first plug post-boot, the pmi8950 qpnp-smbcharger extcon
# latches USB_HOST=1 even on a normal PC/charger cable (USB_CDP). The DWC3 DRD
# then refuses to start the peripheral session, so the host only sees charging
# until a reboot. The gadget stack itself is healthy; re-running the DRD state
# machine via the "mode" node restarts enumeration.
#
# Strategy: only act when we are clearly meant to be a peripheral but the
# session is stuck (plugged in + mode=peripheral + udc "not attached"). A real
# OTG host session (mode=host) and a working session (udc=configured) are left
# untouched, so USB-OTG keeps working.
#
# Runs in the qti_init_shell domain (started from init as a vendor service).

MODE=/sys/devices/platform/soc/7000000.ssusb/mode
UDC=/sys/class/udc/7000000.dwc3/state
PRESENT=/sys/class/power_supply/usb/present
TYPE=/sys/class/power_supply/usb/type
TAG=usbwatch

POLL=2
DEBOUNCE=2
COOLDOWN=4

rd() { cat "$1" 2>/dev/null; }

log -t "$TAG" "started (mode=$(rd $MODE) udc=$(rd $UDC) present=$(rd $PRESENT))"

stuck=0
while true; do
    p=$(rd "$PRESENT")
    s=$(rd "$UDC")
    m=$(rd "$MODE")
    t=$(rd "$TYPE")

    # Plugged into a source, we want peripheral, but the session never started.
    if [ "$p" = "1" ] && [ "$s" = "not attached" ] && [ "$m" = "peripheral" ]; then
        stuck=$((stuck + 1))
        if [ "$stuck" -ge "$DEBOUNCE" ]; then
            echo none > "$MODE" 2>/dev/null
            sleep 1
            echo peripheral > "$MODE" 2>/dev/null
            log -t "$TAG" "recovered stuck DRD (type=$t): mode none->peripheral; udc now $(rd $UDC)"
            stuck=0
            sleep "$COOLDOWN"
            continue
        fi
    else
        stuck=0
    fi
    sleep "$POLL"
done
