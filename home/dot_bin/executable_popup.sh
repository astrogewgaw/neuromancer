#!/usr/bin/env bash
# popup.sh W H: where to put a W x H popup so that it sits right next to the bar
# element that was just clicked (the pointer is on it at click time).
#   Prints: OUTPUT X Y SIDE OX OY OW OH
#   X/Y = top-left corner relative to OUTPUT (origin OX/OY, size OW x OH);
#   SIDE is top|bottom|left|right (the bar edge it opened from) or center.
# popup.sh --area: the output under the pointer minus the bars and margins.
#   Prints: OUTPUT X Y W H OX OY
#
# The bar edges come from the gaps rice.sh reserves for the active bar
# (~/.cache/rice/i3.conf). If the pointer is not on a bar (keyboard shortcut),
# the popup is centred. It is always kept on screen and clear of the bars.

if [ "${1:-}" = "--area" ]; then W=0 H=0; else W=${1:?width} H=${2:?height}; fi
M=${POPUP_MARGIN:-8}
GAPS="${XDG_CACHE_HOME:-$HOME/.cache}/rice/i3.conf"

gap() { sed -n "s/^gaps $1 \([0-9]*\)$/\1/p" "$GAPS" 2>/dev/null | tail -n1; }
top=$(gap top) bottom=$(gap bottom) left=$(gap left) right=$(gap right)
top=${top:-0} bottom=${bottom:-0} left=${left:-0} right=${right:-0}

eval "$(xdotool getmouselocation --shell 2>/dev/null)" # X Y SCREEN WINDOW
read -r out ox oy ow oh < <(i3-msg -t get_outputs | jq -r --argjson x "${X:-0}" --argjson y "${Y:-0}" '
	[.[] | select(.active)] as $o
	| ([$o[] | select(.rect.x <= $x and $x < .rect.x + .rect.width
	                 and .rect.y <= $y and $y < .rect.y + .rect.height)] + $o)[0]
	| "\(.name) \(.rect.x) \(.rect.y) \(.rect.width) \(.rect.height)"')
px=$((${X:-0} - ox)) py=$((${Y:-0} - oy))

if [ "${1:-}" = "--area" ]; then
	echo "$out $((left + M)) $((top + M)) $((ow - left - right - 2 * M)) $((oh - top - bottom - 2 * M)) $ox $oy"
	exit
fi

# Which bar edge was clicked? (the pointer is inside that bar's reserved strip)
if [ "$top" -gt 0 ] && [ "$py" -lt "$top" ]; then
	side=top x=$((px - W / 2)) y=$((top + M))
elif [ "$bottom" -gt 0 ] && [ "$py" -ge $((oh - bottom)) ]; then
	side=bottom x=$((px - W / 2)) y=$((oh - bottom - M - H))
elif [ "$left" -gt 0 ] && [ "$px" -lt "$left" ]; then
	side=left x=$((left + M)) y=$((py - H / 2))
elif [ "$right" -gt 0 ] && [ "$px" -ge $((ow - right)) ]; then
	side=right x=$((ow - right - M - W)) y=$((py - H / 2))
else
	side=center x=$(((ow - W) / 2)) y=$(((oh - H) / 2))
fi

# Keep it on screen and off the bars.
minx=$((left + M)) maxx=$((ow - right - M - W))
miny=$((top + M)) maxy=$((oh - bottom - M - H))
[ "$x" -gt "$maxx" ] && x=$maxx
[ "$x" -lt "$minx" ] && x=$minx
[ "$y" -gt "$maxy" ] && y=$maxy
[ "$y" -lt "$miny" ] && y=$miny

echo "$out $x $y $side $ox $oy $ow $oh"
