#!/usr/bin/env bash

# Rebuilds my system on top of a fresh Arch Linux, installed with archinstall's
# Minimal profile. On a system that is already set up, it only adds what is missing.
# See the README before running it.

STATUS="enabled"

declare -A urls
declare -A paths

hi() {
  cls
  echo " ███▄    █ ▓█████  █    ██  ██▀███   ▒█████   ███▄ ▄███▓ ▄▄▄       ███▄    █  ▄████▄  ▓█████  ██▀███  "
  echo " ██ ▀█   █ ▓█   ▀  ██  ▓██▒▓██ ▒ ██▒▒██▒  ██▒▓██▒▀█▀ ██▒▒████▄     ██ ▀█   █ ▒██▀ ▀█  ▓█   ▀ ▓██ ▒ ██▒"
  echo "▓██  ▀█ ██▒▒███   ▓██  ▒██░▓██ ░▄█ ▒▒██░  ██▒▓██    ▓██░▒██  ▀█▄  ▓██  ▀█ ██▒▒▓█    ▄ ▒███   ▓██ ░▄█ ▒"
  echo "▓██▒  ▐▌██▒▒▓█  ▄ ▓▓█  ░██░▒██▀▀█▄  ▒██   ██░▒██    ▒██ ░██▄▄▄▄██ ▓██▒  ▐▌██▒▒▓▓▄ ▄██▒▒▓█  ▄ ▒██▀▀█▄  "
  echo "▒██░   ▓██░░▒████▒▒▒█████▓ ░██▓ ▒██▒░ ████▓▒░▒██▒   ░██▒ ▓█   ▓██▒▒██░   ▓██░▒ ▓███▀ ░░▒████▒░██▓ ▒██▒"
  echo "░ ▒░   ▒ ▒ ░░ ▒░ ░░▒▓▒ ▒ ▒ ░ ▒▓ ░▒▓░░ ▒░▒░▒░ ░ ▒░   ░  ░ ▒▒   ▓▒█░░ ▒░   ▒ ▒ ░ ░▒ ▒  ░░░ ▒░ ░░ ▒▓ ░▒▓░"
  echo "░ ░░   ░ ▒░ ░ ░  ░░░▒░ ░ ░   ░▒ ░ ▒░  ░ ▒ ▒░ ░  ░      ░  ▒   ▒▒ ░░ ░░   ░ ▒░  ░  ▒    ░ ░  ░  ░▒ ░ ▒░"
  echo "   ░   ░ ░    ░    ░░░ ░ ░   ░░   ░ ░ ░ ░ ▒  ░      ░     ░   ▒      ░   ░ ░ ░           ░     ░░   ░ "
  echo "         ░    ░  ░   ░        ░         ░ ░         ░         ░  ░         ░ ░ ░         ░  ░   ░     "
  echo "                                                                             ░                        "
}

cls() { printf "\e[2J\e[H"; }
say() { printf '\e[1m%s\e[m\n' "$1"; }

repo="astrogewgaw/neuromancer"

paths[cz]="$HOME/.local/share/chezmoi"

urls[rustup]="https://sh.rustup.rs"
urls[claude]="https://claude.ai/install.sh"
urls[juliaup]="https://install.julialang.org"
urls[zsh_plugins]="https://github.com/zsh-users"
urls[yay]="https://aur.archlinux.org/yay-bin.git"
urls[tinytex]="https://yihui.org/tinytex/install-bin-unix.sh"
urls[micromamba]="https://micro.mamba.pm/api/micromamba/linux-64/latest"
urls[omz]="https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh"

# From the official repositories.
pkgs=(
  "7zip"
  "alacritty"
  "atuin"
  "avahi"
  "bat"
  "bc"
  "bind"
  "blueman"
  "bluez"
  "bluez-utils"
  "bottom"
  "brightnessctl"
  "cfitsio"
  "chezmoi"
  "cmake"
  "cmatrix"
  "cool-retro-term"
  "cups"
  "cups-pdf"
  "cups-pk-helper"
  "curl"
  "dnsmasq"
  "duf"
  "dunst"
  "dust"
  "eza"
  "fastfetch"
  "fd"
  "feh"
  "ffmpeg"
  "ffmpegthumbnailer"
  "firefox"
  "flameshot"
  "fzf"
  "gdb"
  "git"
  "git-delta"
  "github-cli"
  "go"
  "gping"
  "gzip"
  "haveged"
  "hunspell"
  "hunspell-en_gb"
  "hyperfine"
  "i3-wm"
  "i3lock"
  "imagemagick"
  "inkscape"
  "jq"
  "just"
  "kitty"
  "lazygit"
  "libpulse"
  "libreoffice-fresh"
  "ly"
  "man-db"
  "man-pages"
  "mediainfo"
  "mpv"
  "nano"
  "network-manager-applet"
  "networkmanager"
  "networkmanager-openvpn"
  "nodejs"
  "noto-fonts"
  "noto-fonts-cjk"
  "noto-fonts-emoji"
  "npm"
  "ntfs-3g"
  "ntfsprogs"
  "okular"
  "openssh"
  "openvpn"
  "otf-font-awesome"
  "pacman-contrib"
  "pamixer"
  "papirus-icon-theme"
  "pavucontrol"
  "perl-image-exiftool"
  "picom"
  "pipewire-pulse"
  "playerctl"
  "polybar"
  "reflector"
  "ripgrep"
  "rofi"
  "rsync"
  "solaar"
  "speech-dispatcher"
  "system-config-printer"
  "tectonic"
  "tokei"
  "transmission-gtk"
  "ttf-dejavu"
  "ttf-inconsolata"
  "ttf-jetbrains-mono-nerd"
  "ttf-liberation"
  "ttf-meslo-nerd"
  "typst"
  "udiskie"
  "udisks2"
  "ueberzug"
  "unrar"
  "unzip"
  "vim"
  "vlc"
  "vlc-plugins-all"
  "wget"
  "wpa_supplicant"
  "xcolor"
  "xdotool"
  "xorg-server"
  "xorg-xinit"
  "xorg-xinput"
  "xorg-xset"
  "xsel"
  "xss-lock"
  "yazi"
  "zellij"
  "zram-generator"
  "zsh"
)

# Hardware specific installs.
hardware=(
  "amd-ucode"
  "sof-firmware"
  "vulkan-radeon"
  "xf86-video-amdgpu"
  "xf86-video-ati"
)

# From the AUR.
extras=(
  "bibata-cursor-theme-bin"
  "brave-bin"
  "eww"
  "faba-icon-theme"
  "firefox-extension-arch-search"
  "linux-wifi-hotspot"
  "ncspot-bin"
  "neovim-nightly-bin"
  "pandoc-bin"
  "peaclock"
  "pipes.c"
  "quarto-cli-bin"
  "rustdesk-bin"
  "slack-desktop"
  "ttf-juliamono"
  "ttf-material-design-icons-desktop-git"
  "ventoy-bin"
  "zoom"
  "zotero-bin"
)

failed=()
fresh= # set when this is the first run

# Run a command; if it fails, remember it for the summary and carry on.
try() {
  local what="$1"
  shift
  "$@" && return 0
  printf '\e[1;31m%s failed.\e[m\n' "$what" >&2
  failed+=("$what")
  return 1
}

# Download an installer and run it with the given interpreter and arguments.
run_installer() {
  local url="$1" shell="$2" file status
  shift 2
  file="$(mktemp)" || return 1
  curl -fsSL "$url" -o "$file" && "$shell" "$file" "$@"
  status=$?
  rm -f "$file"
  return "$status"
}

keep_sudo() {
  # AUR builds can outlast sudo's timeout, so refresh it in the background.
  sudo -v || exit 1
  while sleep 60; do sudo -n true; done 2>/dev/null &
  sudo_pid=$!
  trap 'kill "$sudo_pid" 2>/dev/null' EXIT
}

bootstrap() {
  say "Fetching the dotfiles..."
  if ! type -p git chezmoi &>/dev/null; then
    sudo pacman -Sy --needed --noconfirm archlinux-keyring &&
      sudo pacman -Su --needed --noconfirm git chezmoi || exit 1
  fi
  if [ ! -d "${paths[cz]}" ]; then
    fresh=1
    chezmoi init "$repo" || exit 1
  else
    try "Updating the dotfiles" chezmoi git -- pull --ff-only
  fi
}

# Copy a system file, unless it is there already. A different one is kept as FILE~.
etc_file() {
  cmp -s "$1" "$2" || try "$2" sudo install -b -Dm644 "$1" "$2"
}

install_etc() {
  say "Checking the system files in /etc..."
  local etc="${paths[cz]}/home/etc" xorg="/etc/X11/xorg.conf.d"
  etc_file "$etc/pacman.conf" /etc/pacman.conf
  etc_file "$etc/00-keyboard.conf" "$xorg/00-keyboard.conf"
  etc_file "$etc/monitor.conf" "$xorg/10-monitor.conf"
  etc_file "$etc/20-thinkpad.conf" "$xorg/20-thinkpad.conf"
  etc_file "$etc/30-touchpad.conf" "$xorg/30-touchpad.conf"
  etc_file "$etc/zram-generator.conf" /etc/systemd/zram-generator.conf
  etc_file "$etc/rtw89.conf" /etc/modprobe.d/rtw89.conf
}

install_core() {
  local missing
  mapfile -t missing < <(pacman -T "${pkgs[@]}" "${hardware[@]}")
  [ "${#missing[@]}" -gt 0 ] || return 0
  say "Installing from the official repositories: ${missing[*]}"
  # With an upgrade, as Arch doesn't support installing onto an outdated system.
  sudo pacman -Syu --needed --noconfirm "${missing[@]}" && return
  # One bad package fails the whole transaction: retry one at a time to find it.
  say "That failed. Retrying one package at a time..."
  local pkg
  for pkg in "${missing[@]}"; do
    try "Package $pkg" sudo pacman -S --needed --noconfirm "$pkg"
  done
}

build_yay() (
  dir="$(mktemp -d)" || exit 1
  trap 'rm -rf "$dir"' EXIT
  sudo pacman -S --needed --noconfirm base-devel &&
    git clone --depth 1 "${urls[yay]}" "$dir/yay-bin" &&
    cd "$dir/yay-bin" &&
    makepkg -si --noconfirm
)

install_extras() {
  local extra missing
  mapfile -t missing < <(pacman -T "${extras[@]}")
  [ "${#missing[@]}" -gt 0 ] || return 0
  if ! type -p yay &>/dev/null; then
    say "Installing yay: the AUR helper..."
    try "yay (so no AUR packages were installed)" build_yay || return
  fi
  for extra in "${missing[@]}"; do
    say "Installing $extra..."
    try "AUR package $extra" yay -S --needed --noconfirm "$extra"
  done
}

install_omz() {
  local omz="$HOME/.oh-my-zsh" plugin
  if [ ! -d "$omz" ]; then
    say "Installing OMZ..."
    try "Oh My Zsh" run_installer "${urls[omz]}" sh --keep-zshrc --unattended || return
  fi
  for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    if [ ! -d "$omz/plugins/$plugin" ] && [ ! -d "$omz/custom/plugins/$plugin" ]; then
      say "Installing $plugin..."
      try "$plugin" git clone --depth 1 "${urls[zsh_plugins]}/$plugin" "$omz/custom/plugins/$plugin"
    fi
  done
}

install_micromamba() {
  mkdir -p "$HOME/.local/bin" &&
    curl -fsSL "${urls[micromamba]}" | tar -xj -C "$HOME/.local" bin/micromamba
}

install_toolchains() {
  export PATH="$HOME/bin:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.juliaup/bin:$PATH"

  # First, because TinyTeX links into ~/bin only while ~/.local/bin doesn't exist.
  if [ ! -d "$HOME/.TinyTeX" ]; then
    say "Installing TinyTeX..."
    mkdir -p "$HOME/bin"
    try "TinyTeX" run_installer "${urls[tinytex]}" sh
  fi

  if ! type -p rustup &>/dev/null; then
    say "Installing Rust..."
    try "rustup" run_installer "${urls[rustup]}" sh -y
  fi
  # Neovim's Rust support (rustaceanvim) needs rust-analyzer from rustup.
  if type -p rustup &>/dev/null && ! rustup component list --installed | grep -q '^rust-analyzer'; then
    try "rust-analyzer" rustup component add rust-analyzer
  fi

  if ! type -p juliaup &>/dev/null; then
    say "Installing Julia..."
    try "juliaup" run_installer "${urls[juliaup]}" sh --yes
  fi
  if type -p juliaup &>/dev/null && ! juliaup status | grep -qw lts; then
    try "Julia LTS" juliaup add lts
  fi
  # JETLS is Neovim's Julia language server; Runic is a formatter.
  if type -p julia &>/dev/null; then
    [ -x "$HOME/.julia/bin/jetls" ] || try "JETLS" julia --startup-file=no -e \
      'using Pkg; Pkg.Apps.add(; url="https://github.com/aviatesk/JETLS.jl", rev="release")'
    [ -x "$HOME/.julia/bin/runic" ] || try "Runic" julia --startup-file=no -e \
      'using Pkg; Pkg.Apps.add("Runic")'
  fi

  if ! type -p micromamba &>/dev/null; then
    say "Installing micromamba..."
    try "micromamba" install_micromamba
  fi

  if ! type -p claude &>/dev/null; then
    say "Installing Claude Code..."
    try "Claude Code" run_installer "${urls[claude]}" bash
  fi
}

apply_dotfiles() {
  # After the toolchains, so that the tracked .zshrc replaces their edits to it.
  say "Applying the dotfiles..."
  try "chezmoi apply" chezmoi apply
  if [ ! -d "$HOME/.config/yazi/plugins/mount.yazi" ]; then
    try "yazi plugins" ya pkg install
  fi
}

# Change single options, so that a newer ly keeps its own new defaults.
configure_ly() {
  local file="${1:-/etc/ly/config.ini}" option key status=0
  for option in \
    "allow_empty_password = false" \
    "animation = doom" \
    "asterisk =" \
    "battery_id = BAT0" \
    "bigclock = en" \
    "bigclock_seconds = true" \
    "clear_password = true" \
    "clock = %c"; do
    key="${option%% =*}"
    if grep -qxF "$option" "$file"; then
      continue
    elif grep -q "^$key =" "$file"; then
      sudo sed -i "s|^$key =.*|$option|" "$file" || status=1
    else
      echo "ly no longer has the option '$key'." >&2
      status=1
    fi
  done
  return "$status"
}

enabled() { systemctl is-enabled --quiet "$1" 2>/dev/null; }

enable_services() {
  say "Checking the services..."
  local unit
  # Not started now: switching network or login managers would end this session.
  for unit in NetworkManager.service bluetooth.service cups.service \
    systemd-timesyncd.service fstrim.timer rustdesk.service; do
    enabled "$unit" || try "Enabling $unit" sudo systemctl enable "$unit"
  done
  try "Configuring ly" configure_ly
  # Give up the normal login prompt only once ly is there to replace it.
  if enabled ly@tty1.service || try "Enabling ly" sudo systemctl enable ly@tty1.service; then
    ! enabled getty@tty1.service || try "Disabling getty@tty1" sudo systemctl disable getty@tty1.service
  fi
  if [ "$(getent passwd "$(id -un)" | cut -d: -f7)" != /bin/zsh ]; then
    try "Making zsh the login shell" sudo chsh -s /bin/zsh "$(id -un)"
  fi
}

summary() {
  echo
  if [ "${#failed[@]}" -gt 0 ]; then
    say "Finished, but these steps failed:"
    printf '  - %s\n' "${failed[@]}"
    echo "The script can be run again; it skips what is already installed."
  else
    say "Finished without errors."
  fi
  echo
  if [ -z "$fresh" ]; then
    say "Log out and back in to use anything new."
    return
  fi
  say "Not restored; copy these from a backup:"
  echo "  - ~/walls, and fonts you installed by hand in ~/.local/share/fonts"
  echo "  - SSH and GPG keys, app logins, browser and Zotero data"
  echo "  - micromamba environments"
  echo "  - /etc/create_ap.conf (hotspot name and password)"
  echo
  say "Reboot to start using the system."
}

setup() {
  if [ "$EUID" -eq 0 ]; then
    echo "Run this as your normal user, not as root; it calls sudo itself." >&2
    exit 1
  fi

  hi
  keep_sudo
  bootstrap
  install_etc
  install_core
  install_extras
  install_omz
  install_toolchains
  apply_dotfiles
  enable_services
  summary
  [ "${#failed[@]}" -eq 0 ]
}

if [[ $STATUS == "enabled" ]]; then
  setup
fi
