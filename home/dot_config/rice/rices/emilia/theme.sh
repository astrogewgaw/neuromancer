# Ported from gh0stzk/dotfiles (GPL-3.0) for the neuromancer i3 setup.
#############################
#		Emilia Theme		#
#############################
# Copyright (C) 2021-2026 gh0stzk <z0mbi3.zk@protonmail.com>
# https://github.com/gh0stzk/dotfiles

# (Tokyo Night) colorscheme
bg="#1a1b26"
bg_alt="#001a1b26"
fg="#c0caf5"
trans="#00000000"

black="#15161e"
red="#f7768e"
green="#9ece6a"
yellow="#e0af68"
blue="#7aa2f7"
magenta="#bb9af7"
cyan="#7dcfff"
white="#a9b1d6"
blackb="#414868"
redb="#f7768e"
greenb="#9ece6a"
yellowb="#e0af68"
blueb="#7aa2f7"
magentab="#bb9af7"
cyanb="#7dcfff"
whiteb="#c0caf5"

# Extend
purple="#583794"
amber="#ffbf5f"
pink="#f29ac2"
orange="#ff966c"
indigo="#6C77BB"
lime="#b8d96b"
grey="#9098b5"
bluegray="#6D8895"

accent_color="#222330"
arch_icon="#0f94d2"

# Bar
main_bar="bar07"

# Window borders
BORDER_WIDTH="0"		# Border width
NORMAL_BC="$blue"       # Normal border color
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
dunst_offset='(20, 60)'
dunst_origin='top-right'
dunst_transparency='0'
dunst_corner_radius='6'
dunst_font='JetBrainsMono NF Medium 9'
dunst_border='0'
dunst_frame_color="$accent_color"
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
rofi_selected="$blue"
rofi_active="$green"
rofi_urgent="$red"

# Wallpaper
DEFAULT_WALL="$HOME/walls/W223.webp"   # gh0stzk's emilia/walls/wall-01.webp
