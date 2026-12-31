# Ported from gh0stzk/dotfiles (GPL-3.0) for the neuromancer i3 setup.
#############################
#		Brenda Theme		#
#############################
# Copyright (C) 2021-2026 gh0stzk <z0mbi3.zk@protonmail.com>
# https://github.com/gh0stzk/dotfiles

# (Everforest) colorscheme
bg="#2d353b"
bg_alt="#00232a2e"
fg="#d3c6aa"
trans="#00232a2e"

black="#475258"
red="#e67e80"
green="#a7c080"
yellow="#dbbc7f"
blue="#7fbbb3"
magenta="#d699b6"
cyan="#83c092"
white="#d3c6aa"
blackb="#475258"
redb="#e67e80"
greenb="#a7c080"
yellowb="#dbbc7f"
blueb="#7fbbb3"
magentab="#d699b6"
cyanb="#83c092"
whiteb="#d3c6aa"

# Extend
purple="#9f85b3"
amber="#d4a468"
pink="#e6a0ac"
orange="#e69875"
indigo="#6a7ba2"
lime="#c0ca8e"
grey="#859289"
bluegray="#738a8c"

accent_color="#404c54"
arch_icon="#0f94d2"

# Bar
main_bar="bar03"

# Window borders
BORDER_WIDTH="0"		# Border width
NORMAL_BC="$white"      # Normal border color
FOCUSED_BC="$green"     # Focused border color

# Picom options
P_FADE="true"			# Fade true|false
P_SHADOWS="true"		# Shadows true|false
SHADOW_C="#000000"		# Shadow color
P_CORNER_R="6"			# Corner radius (0 = disabled)
P_BLUR="false"			# Blur true|false
P_ANIMATIONS="@"		# (@ = enable) (# = disable)
P_TERM_OPACITY="1.0"	# Terminal transparency. Range: 0.1 - 1.0 (1.0 = disabled)

# Dunst
dunst_offset='(20, 60)'
dunst_origin='top-right'
dunst_transparency='0'
dunst_corner_radius='6'
dunst_font='JetBrainsMono NF Medium 9'
dunst_border='0'
dunst_frame_color="$green"
# Dunst animations
dunst_close_preset="fly-out"
dunst_close_direction="right"
dunst_open_preset="fly-in"
dunst_open_direction="right"

# Rofi menu font and colors
rofi_font="JetBrainsMono NF Bold 9"
rofi_background="$bg"
rofi_bg_alt="$accent_color"
rofi_background_alt="${bg}E0"
rofi_fg="$fg"
rofi_selected="$blue"
rofi_active="$green"
rofi_urgent="$red"

# Wallpaper
DEFAULT_WALL="$HOME/walls/W222.webp"   # gh0stzk's brenda/walls/wall-06.webp
