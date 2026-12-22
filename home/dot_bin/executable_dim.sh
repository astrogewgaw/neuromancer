#!/usr/bin/env bash
# dim.sh: change the screen brightness and show it (after gh0stzk's Brightness, GPL-3.0).
#   dim.sh 5%+ | 5%-   raise / lower (never below 2%, so the screen stays visible)
#   dim.sh 40%         set (dashboard slider)
ICON="$HOME/.config/rice/assets/brightness.svg"
MIN=2

brightness() { brightnessctl -m | cut -d, -f4 | tr -d %; }

case "${1:-}" in
*%+) brightnessctl -q set "${1%\%+}%+" ;;
*%-)
	step=${1%\%-}
	if [ "$(brightness)" -le $((MIN + step)) ]; then
		brightnessctl -q set "${MIN}%"
	else
		brightnessctl -q set "${step}%-"
	fi
	;;
*%)
	v=${1%\%}
	[ "$v" -lt "$MIN" ] && v=$MIN
	brightnessctl -q set "${v}%"
	;;
*) sed -n '2,4s/^# \{0,1\}//p' "$0"; exit 1 ;;
esac

b=$(brightness)
dunstify -u low -a dim.sh -h string:x-dunst-stack-tag:brightness -i "$ICON" -h int:value:"$b" "Brightness: ${b}%"
