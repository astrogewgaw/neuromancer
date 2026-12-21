#!/usr/bin/env bash
# dashboard.sh: toggle the eww dashboard on the focused i3 output.
export PATH="$HOME/.bin:$PATH"
CFG="$HOME/.config/eww"
eww -c "$CFG" ping >/dev/null 2>&1 || { eww -c "$CFG" daemon; sleep 0.5; }
if eww -c "$CFG" active-windows | grep -q dashboard; then
	eww -c "$CFG" close dashboard
else
	mon=$(i3-msg -t get_workspaces | jq -r '.[] | select(.focused) | .output')
	eww -c "$CFG" open dashboard --arg monitor="$mon"
fi
