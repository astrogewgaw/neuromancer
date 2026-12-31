# shellcheck shell=bash disable=SC2154 # variables from the rice's theme.sh
# picom: copy the base configs and switch shadows/fade/blur/corners/animations.
mkdir -p "$CACHE_DIR/picom"
cp -f "$RICE_DIR"/picom/*.conf "$CACHE_DIR/picom/"
sed -i "$CACHE_DIR/picom/picom.conf" \
	-e "s/shadow-color = .*/shadow-color = \"${SHADOW_C}\"/" \
	-e "s/^corner-radius = .*/corner-radius = ${P_CORNER_R}/"
sed -i "$CACHE_DIR/picom/picom-rules.conf" \
	-e "/#-shadow-switch/s/.*#-/\t\tshadow = ${P_SHADOWS};\t#-/" \
	-e "/#-fade-switch/s/.*#-/\t\tfade = ${P_FADE};\t#-/" \
	-e "/#-blur-switch/s/.*#-/\t\tblur-background = ${P_BLUR};\t#-/" \
	-e "/picom-animations/c\\        ${P_ANIMATIONS}include \"picom-animations.conf\""
_write "$CACHE_DIR/picom/picom-dunst-animations.conf" <<EOF
    animations = (
        { triggers = ["close", "hide"]; preset = "${dunst_close_preset}"; direction = "${dunst_close_direction}"; duration = 0.2; },
        { triggers = ["open", "show"]; preset = "${dunst_open_preset}"; direction = "${dunst_open_direction}"; duration = 0.2; }
    )
EOF
