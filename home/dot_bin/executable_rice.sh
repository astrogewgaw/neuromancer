#!/usr/bin/env bash
# rice.sh: apply one of the rices in ~/.config/rice/rices (themes ported from
# gh0stzk/dotfiles) to i3, the bar, picom, rofi, dunst, kitty, alacritty & eww.
#
#   rice.sh <name>        switch to a rice
#   rice.sh --restore     re-apply the last rice (used at i3 startup)
#   rice.sh --render-only regenerate the colour files, start/reload nothing
#   rice.sh --menu        pick a rice with rofi
#   rice.sh --list        list available rices
#   rice.sh --current     print the active rice

set -u

RICE_DIR="$HOME/.config/rice"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/rice"
CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/rice"
DEFAULT_RICE="emilia"
export PATH="$HOME/.bin:$PATH"

mkdir -p "$STATE_DIR" "$CACHE_DIR"

rices() { find "$RICE_DIR/rices" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort; }
current() {
	local r=""
	[ -f "$STATE_DIR/current" ] && read -r r <"$STATE_DIR/current"
	[ -n "$r" ] && [ -f "$RICE_DIR/rices/$r/theme.sh" ] || r="$DEFAULT_RICE"
	printf '%s\n' "$r"
}

# Write stdin to $1 atomically (no half-written configs for live readers).
_write() {
	local target=$1 tmp
	mkdir -p "$(dirname "$target")"
	tmp=$(mktemp "$(dirname "$target")/.tmp.XXXXXX") || return 1
	cat >"$tmp" && mv -f "$tmp" "$target" || {
		rm -f "$tmp"
		return 1
	}
}

# Wallpaper: last choice for this rice > the rice's DEFAULT_WALL > first image in ~/walls.
pick_wall() {
	local w=""
	[ -f "$STATE_DIR/wall-$RICE" ] && read -r w <"$STATE_DIR/wall-$RICE"
	[ -f "$w" ] || w="${DEFAULT_WALL:-}"
	[ -f "$w" ] || w=$(find "$HOME/walls" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) 2>/dev/null | sort | head -n 1)
	printf '%s\n' "$w"
}

render() {
	RICE=$1
	# shellcheck disable=SC1090
	. "$RICE_DIR/rices/$RICE/theme.sh"
	local module
	for module in "$RICE_DIR"/modules/*.sh; do
		[ -e "$module" ] || continue
		# shellcheck disable=SC1090
		. "$module"
	done
}

reload_all() {
	local wall
	wall=$(pick_wall)
	if [ -n "$wall" ]; then
		feh --no-fehbg --bg-fill "$wall"
		printf '%s\n' "$wall" >"$STATE_DIR/wall-$RICE"
		wall.sh --header "$wall" &
	fi

	pgrep -x i3 >/dev/null && i3-msg -q reload
	pkill -USR1 -x kitty
	pgrep -x dunst >/dev/null && dunstctl reload

	if command -v picom >/dev/null; then
		pkill -x picom
		while pgrep -x picom >/dev/null; do sleep 0.1; done
		picom --config "$CACHE_DIR/picom/picom.conf" -b
	fi

	command -v eww >/dev/null && eww -c "$HOME/.config/eww" reload >/dev/null 2>&1
	bar.sh
}

case "${1:---restore}" in
--list) rices ;;
--current) current ;;
--menu)
	cur=$(current)
	idx=$(rices | grep -nx "$cur" | cut -d: -f1)
	sel=$(rices | while read -r r; do
		printf '%s\0icon\x1f%s\n' "$r" "$RICE_DIR/rices/$r/preview.webp"
	done | rofi -dmenu -p "Rice" -theme "$HOME/.config/rofi/RiceSelector.rasi" -theme-str "${ROFI_PLACE:-}" \
		-scroll-method 1 -selected-row "$((${idx:-1} - 1))")
	[ -n "$sel" ] && [ "$sel" != "$cur" ] && exec "$0" "$sel"
	;;
--render-only) render "$(current)" ;;
--restore)
	render "$(current)"
	reload_all
	;;
-*)
	sed -n '2,12s/^# \{0,1\}//p' "$0"
	exit 1
	;;
*)
	if [ ! -f "$RICE_DIR/rices/$1/theme.sh" ]; then
		echo "rice.sh: unknown rice '$1' (try --list)" >&2
		exit 1
	fi
	printf '%s\n' "$1" >"$STATE_DIR/current"
	render "$1"
	reload_all
	;;
esac
