#!/usr/bin/env bash
# wall.sh: rofi wallpaper picker (after gh0stzk's WallSelect, GPL-3.0).
#   wall.sh                pick from ~/walls/ (WNNN.ext; W219-W296 are the gh0stzk rice walls)
#   wall.sh --header FILE  make the rofi launcher header from FILE
# The choice is remembered per rice in ~/.local/state/rice/wall-<rice>.
export PATH="$HOME/.bin:$PATH"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/rice"
RICE=$(rice.sh --current)
THUMBS="${XDG_CACHE_HOME:-$HOME/.cache}/rice/thumbs"

header() {
	magick "$1" -strip -resize 30% -gravity center -crop 760x196+0+0 +repage \
		-quality 65 "${XDG_CACHE_HOME:-$HOME/.cache}/rofi_header.webp" 2>/dev/null
}

if [ "${1:-}" = "--header" ]; then
	header "$2"
	exit
fi

mkdir -p "$THUMBS" "$STATE_DIR"
mapfile -d '' walls < <(find "$HOME/walls" -maxdepth 1 -type f \
	\( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
	-print0 2>/dev/null | sort -z)
[ "${#walls[@]}" -gt 0 ] || {
	dunstify "Wallpapers" "No images in ~/walls"
	exit 1
}

# 300x300 thumbnails, cached by path + mtime, made in parallel.
thumb_of() { printf '%s/%s.png' "$THUMBS" "$(printf '%s' "$1$(stat -c %Y "$1")" | md5sum | cut -d' ' -f1)"; }
for w in "${walls[@]}"; do
	t=$(thumb_of "$w")
	[ -f "$t" ] || printf '%s\0%s\0' "$w" "$t"
done | xargs -0 -n 2 -P "$(nproc)" sh -c 'magick "$1" -strip -thumbnail 300x300^ -gravity center -extent 300x300 "$2"' _

sel=$(for w in "${walls[@]}"; do
	printf '%s\0icon\x1f%s\n' "${w#"$HOME"/walls/}" "$(thumb_of "$w")"
done | rofi -dmenu -p "Wallpaper" -theme "$HOME/.config/rofi/WallSelect.rasi" -theme-str "${ROFI_PLACE:-}")
[ -n "$sel" ] || exit 0

wall="$HOME/walls/$sel"
feh --no-fehbg --bg-fill "$wall"
printf '%s\n' "$wall" >"$STATE_DIR/wall-$RICE"
header "$wall"
