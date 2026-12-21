#!/bin/sh
# chezmoi hook: regenerate the active rice's colour files (i3 include, bar colours,
# rofi/dunst/kitty/alacritty/picom/eww) so every config's include exists after apply.
# Nothing is started or reloaded; run `~/.bin/rice.sh --restore` for that.
[ -x "$HOME/.bin/rice.sh" ] && "$HOME/.bin/rice.sh" --render-only
exit 0
