# Ported from gh0stzk/dotfiles (GPL-3.0) for the neuromancer i3 setup.
#############################
#		Karla Theme			#
#############################
# Copyright (C) 2021-2026 gh0stzk <z0mbi3.zk@protonmail.com>
# https://github.com/gh0stzk/dotfiles

# (Zombie-Night) colorscheme
bg="#0E1113"
fg="#afb1db"
bg_alt="#000E1113"
trans="#000E1113"

# Needed if bar has opacity. Hex opacity table for a % list --> https://gist.github.com/lopspower/03fb1cc0ac9f32ef38f4
_alpha="D6"
bg_alpha="#${_alpha}${bg#\#}"
bg_alpha_css="rgba(14, 17, 19, 0.84)"

black="#353c52"
red="#e7034a"
green="#61b33e"
yellow="#ffb964"
blue="#5884d4"
magenta="#7a44e3"
cyan="#7df0f0"
white="#afb1db"
blackb="#353c52"
redb="#e71c5b"
greenb="#6fb352"
yellowb="#ffb964"
blueb="#5f90ea"
magentab="#8656e3"
cyanb="#97f0f0"
whiteb="#afb1db"

# Extend
purple="#9d4edd"
amber="#ffa62b"
pink="#ff4d8d"
orange="#ff6b35"
indigo="#5b4fd6"
lime="#a3e635"
grey="#6c7086"
bluegray="#4f6d8c"

accent_color="#111517"
arch_icon="#0f94d2"

# Bar
main_bar="bar11"

# Window borders
BORDER_WIDTH="3"        # Border width
NORMAL_BC="$black"      # Normal border color
FOCUSED_BC="$green"     # Focused border color

# Picom options
P_FADE="true"			# Fade true|false
P_SHADOWS="false"		# Shadows true|false
SHADOW_C="#000000"		# Shadow color
P_CORNER_R="0"			# Corner radius (0 = disabled)
P_BLUR="false"			# Blur true|false
P_ANIMATIONS="#"		# (@ = enable) (# = disable)
P_TERM_OPACITY="0.95"	# Terminal transparency. Range: 0.1 - 1.0 (1.0 = disabled)

# Dunst
dunst_offset='(20, 60)'
dunst_origin='top-right'
dunst_transparency='8'
dunst_corner_radius='0'
dunst_font='JetBrainsMono NF Medium 9'
dunst_border='2'
dunst_frame_color="$blackb"
# Dunst animations
dunst_close_preset="fly-out"
dunst_close_direction="up"
dunst_open_preset="fly-in"
dunst_open_direction="up"

# Rofi menu font and colors
rofi_font="JetBrainsMono NF Bold 9"
rofi_background="${bg}F7"
rofi_bg_alt="$accent_color"
rofi_background_alt="${bg}F5"
rofi_fg="$fg"
rofi_selected="$blue"
rofi_active="$green"
rofi_urgent="$redb"

# Wallpaper
DEFAULT_WALL="$HOME/walls/W224.webp"   # gh0stzk's karla/walls/wall-01.webp
