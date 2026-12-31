# Ported from gh0stzk/dotfiles (GPL-3.0) for the neuromancer i3 setup.
#############################
#		Cristina Theme		#
#############################
# Copyright (C) 2021-2026 gh0stzk <z0mbi3.zk@protonmail.com>
# https://github.com/gh0stzk/dotfiles

# (Rose-Pine Moon) colorschenme
bg="#232136"
bg_alt="#00232136"
fg="#e0def4"
trans="#00232136"

black="#393552"
red="#ea6f91"
green="#9bced7"
yellow="#f1ca93"
blue="#34738e"
magenta="#c3a5e6"
cyan="#eabbb9"
white="#faebd7"
blackb="#6e6a86"
redb="#ea6f91"
greenb="#9bced7"
yellowb="#f1ca93"
blueb="#34738e"
magentab="#c3a5e6"
cyanb="#ebbcba"
whiteb="#e0def4"

# Extend
purple="#a685e2"
amber="#e6a558"
pink="#f0a3b4"
orange="#e08850"
indigo="#5a5aa8"
lime="#8bb37a"
grey="#908caa"
bluegray="#5f6c8a"

accent_color="#2a2740"
arch_icon="#0f94d2"

# Bar
main_bar="bar04"

# Window borders
BORDER_WIDTH="0"		# Border width
NORMAL_BC="$green"      # Normal border color
FOCUSED_BC="$magenta"   # Focused border color

# Picom options
P_FADE="true"			# Fade true|false
P_SHADOWS="true"		# Shadows true|false
SHADOW_C="#000000"		# Shadow color
P_CORNER_R="6"			# Corner radius (0 = disabled)
P_BLUR="false"			# Blur true|false
P_ANIMATIONS="@"		# (@ = enable) (# = disable)
P_TERM_OPACITY="1.0"	# Terminal transparency. Range: 0.1 - 1.0 (1.0 = disabled)

# Dunst
dunst_offset='(0, 10)'
dunst_origin='top-center'
dunst_transparency='0'
dunst_corner_radius='6'
dunst_font='JetBrainsMono NF Medium 9'
dunst_border='2'
dunst_frame_color="$magenta"
# Dunst animations
dunst_close_preset="fly-out"
dunst_close_direction="up"
dunst_open_preset="fly-in"
dunst_open_direction="up"

# Rofi menu font and colors
rofi_font="JetBrainsMono NF Bold 9"
rofi_background="$bg"
rofi_bg_alt="$accent_color"
rofi_background_alt="${bg}E0"
rofi_fg="$fg"
rofi_selected="$magenta"
rofi_active="$green"
rofi_urgent="$red"

# Wallpaper
DEFAULT_WALL="$HOME/walls/W134.png"
