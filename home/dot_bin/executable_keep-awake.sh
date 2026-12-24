#!/usr/bin/env bash
# keep-awake.sh: keep the screen on while a fullscreen window is visible (started by i3).
# Otherwise X blanks it after its usual 10 minutes without input. A locked screen
# may always blank.

fullscreen_visible() {
	local visible
	visible=$(i3-msg -t get_workspaces | jq -c '[.[] | select(.visible) | .name]') || return 1
	# Workspaces themselves always have fullscreen_mode 1: only look inside them.
	i3-msg -t get_tree | jq -e --argjson visible "${visible:-[]}" '
		[.. | objects | select(.type == "workspace" and (.name | IN($visible[])))
			| (.nodes[], .floating_nodes[]) | .. | objects
			| select((.fullscreen_mode // 0) > 0)] | length > 0' >/dev/null
}

while xset q >/dev/null 2>&1; do
	if ! pgrep -x i3lock >/dev/null && fullscreen_visible; then
		xset s reset
	fi
	sleep 60
done
