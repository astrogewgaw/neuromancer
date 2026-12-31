# Ported from gh0stzk/dotfiles (GPL-3.0) for the neuromancer i3 setup.
#############################
#		Silvia Theme		#
#############################
# Copyright (C) 2021-2026 gh0stzk <z0mbi3.zk@protonmail.com>
# https://github.com/gh0stzk/dotfiles

# (Gruvbox) colorscheme
bg="#282828"
bg_alt="#00282828"
fg="#fbf1c7"
trans="#00282828"

black="#a89984"
red="#cc241d"
green="#98971a"
yellow="#d79921"
blue="#458588"
magenta="#b16286"
cyan="#689d6a"
white="#ebdbb2"
blackb="#a89984"
redb="#fb4934"
greenb="#b8bb26"
yellowb="#fabd2f"
blueb="#83a598"
magentab="#d3869b"
cyanb="#8ec07c"
whiteb="#ebdbb2"

# Extend
purple="#8f3f71"
amber="#d79921"
pink="#d3869b"
orange="#d65d0e"
indigo="#4c5a70"
lime="#b8bb26"
grey="#928374"
bluegray="#5c6f70"

accent_color="#2E2E2E"
arch_icon="#0f94d2"

# Bar
main_bar="bar15"

# Window borders
BORDER_WIDTH="0"        # Border width
NORMAL_BC="$magentab"   # Normal border color
FOCUSED_BC="$fg"        # Focused border color

# Picom options
P_FADE="true"			# Fade true|false
P_SHADOWS="true"		# Shadows true|false
SHADOW_C="#000000"		# Shadow color
P_CORNER_R="6"			# Corner radius (0 = disabled)
P_BLUR="false"			# Blur true|false
P_ANIMATIONS="#"		# (@ = enable) (# = disable)
P_TERM_OPACITY="1.0"	# Terminal transparency. Range: 0.1 - 1.0 (1.0 = disabled)

# Dunst
dunst_offset='(0, 20)'
dunst_origin='bottom-center'
dunst_transparency='0'
dunst_corner_radius='6'
dunst_font='JetBrainsMono NF Medium 9'
dunst_border='0'
dunst_frame_color="$green"
# Dunst animations
dunst_close_preset="fly-out"
dunst_close_direction="down"
dunst_open_preset="fly-in"
dunst_open_direction="down"

# Rofi menu font and colors
rofi_font="scientifica 12"
rofi_background="$bg"
rofi_bg_alt="$accent_color"
rofi_background_alt="${bg}E0"
rofi_fg="$fg"
rofi_selected="$yellow"
rofi_active="$green"
rofi_urgent="$red"

# Wallpaper
DEFAULT_WALL="$HOME/walls/W228.webp"   # gh0stzk's silvia/walls/wall-01.webp
