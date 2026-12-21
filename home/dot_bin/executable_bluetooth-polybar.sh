#!/bin/sh
# Bluetooth state for polybar (after gh0stzk's bluetooth-polybar.sh, GPL-3.0).
[ -d /sys/class/bluetooth ] || exit 0
colors="$HOME/.config/rice/bars/colors.ini"
on=$(awk '/^blue =/ {print $3; exit}' "$colors" 2>/dev/null)
off=$(awk '/^grey =/ {print $3; exit}' "$colors" 2>/dev/null)
systemctl is-active --quiet bluetooth.service || exit 0
if bluetoothctl show | grep -q "Powered: yes"; then
	echo "%{F${on:-#ffffff}}󰂯%{F-}"
else
	echo "%{F${off:-#666666}}󰂲%{F-}"
fi
