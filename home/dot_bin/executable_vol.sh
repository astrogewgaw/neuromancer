#!/usr/bin/env bash
# vol.sh: change the volume and show it (after gh0stzk's Volume, GPL-3.0).
#   vol.sh +5% | -5%   raise / lower (up to 150%, unmutes)
#   vol.sh 40%         set (dashboard slider)
#   vol.sh toggle      mute / unmute
ICONS="$HOME/.config/rice/assets"
LIMIT=150

notify() { dunstify -u low -a vol.sh -h string:x-dunst-stack-tag:volume "$@"; }
volume() { pamixer --get-volume; }

show() {
	local v
	v=$(volume)
	if [ "$(pamixer --get-mute)" = "true" ] || [ "$v" -eq 0 ]; then
		notify -i "$ICONS/mute.png" -h int:value:0 "${1:-Volume: muted}"
	else
		# dunst's bar ends at 100; the text shows the real (boosted) value.
		notify -i "$ICONS/vol.png" -h int:value:"$((v > 100 ? 100 : v))" "${1:-Volume: ${v}%}"
	fi
}

case "${1:-}" in
toggle)
	pamixer --toggle-mute
	if [ "$(pamixer --get-mute)" = "true" ]; then show "Muted"; else show "Unmuted"; fi
	;;
+*%) pamixer --unmute --allow-boost --set-limit "$LIMIT" -i "${1//[^0-9]/}"; show ;;
-*%) pamixer --allow-boost --set-limit "$LIMIT" -d "${1//[^0-9]/}"; show ;;
*%)
	v=${1%\%}
	[ "$v" -gt "$LIMIT" ] && v=$LIMIT
	pamixer --unmute --allow-boost --set-volume "$v"
	show
	;;
*) sed -n '2,6s/^# \{0,1\}//p' "$0"; exit 1 ;;
esac
