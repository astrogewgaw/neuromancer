# shellcheck shell=bash disable=SC2154 # variables from the rice's theme.sh
# Neovim colorscheme: "<nvim_colorscheme> <light|dark>" for lua/config/rice.lua.
# nvim_colorscheme is optional in a rice's theme.sh (default: kanagawa); light or
# dark follows the luminance of the rice's background colour.
_bg_hex=${bg#\#}
_lum=$(( (299 * 16#${_bg_hex:0:2} + 587 * 16#${_bg_hex:2:2} + 114 * 16#${_bg_hex:4:2}) / 1000 ))
if [ "$_lum" -gt 128 ]; then _nvim_bg=light; else _nvim_bg=dark; fi
printf '%s %s\n' "${nvim_colorscheme:--}" "$_nvim_bg" | _write "$CACHE_DIR/nvim"

# Recolour running nvims (luaeval does not touch what is being typed).
for _sock in "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/nvim.*.0; do
	[ -S "$_sock" ] || continue
	timeout 2 nvim --server "$_sock" --remote-expr 'luaeval("require(\"config.rice\").apply()")' >/dev/null 2>&1 &
done
unset _bg_hex _lum _nvim_bg _sock
