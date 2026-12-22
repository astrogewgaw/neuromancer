#!/usr/bin/env bash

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
host() { printf '%s' "${HOSTNAME:-$(hostname)}"; }

user() {
  : \\u
  printf '%s' "${_@P}"
}

paths[cz]="$HOME/.local/share/chezmoi"
urls[yay]="https://aur.archlinux.org/yay-bin.git"
urls[omz]="https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh"
urls[zsh_plugins]="https://github.com/zsh-users"

pkgs=(
  "alacritty"
  "atuin"
  "avahi"
  "bat"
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
  "curl"
  "duf"
  "dunst"
  "dust"
  "eza"
  "fd"
  "feh"
  "ffmpeg"
  "ffmpegthumbnailer"
  "firefox"
  "flameshot"
  "fzf"
  "gdb"
  "git-delta"
  "github-cli"
  "gzip"
  "haveged"
  "hunspell"
  "hunspell-en_gb"
  "hyperfine"
  "i3-wm"
  "i3lock"
  "imagemagick"
  "jq"
  "inkscape"
  "just"
  "kitty"
  "lazygit"
  "libnma"
  "libpulse"
  "man-db"
  "man-pages"
  "neovim"
  "fastfetch"
  "networkmanager-openvpn"
  "okular"
  "openssh"
  "openvpn"
  "pamixer"
  "pavucontrol"
  "papirus-icon-theme"
  "picom"
  "pacman-contrib"
  "playerctl"
  "polybar"
  "python-gobject"
  "reflector"
  "ripgrep"
  "rofi"
  "rsync"
  "solaar"
  "speech-dispatcher"
  "tectonic"
  "tokei"
  "ttf-font-awesome"
  "ttf-inconsolata"
  "ttf-jetbrains-mono"
  "ttf-meslo-nerd"
  "udiskie"
  "udisks2"
  "ueberzug"
  "unrar"
  "unzip"
  "vlc"
  "wget"
  "xdotool"
  "xorg-server"
  "xorg-xinit"
  "xsel"
  "yazi"
  "zellij"
  "zsh"
)

extras=(
  "bibata-cursor-theme-bin"
  "eww"
  "faba-icon-theme"
  "firefox-extension-arch-search"
  "linux-wifi-hotspot"
  "ncspot-bin"
  "pandoc-bin"
  "peaclock"
  "pipes.c"
  "quarto-cli-bin"
  "slack-desktop"
  "ttf-juliamono"
  "typst"
  "zoom"
  "zotero-bin"
  "ttf-material-design-icons-desktop-git"
  "xcolor"
)

pac_install() {
  say "Installing $*..."
  sudo pacman -S "$@" --noconfirm --needed
  cls
}

aur_install() {
  say "Installing $*..."
  yay -S --noconfirm "$@"
  cls
}

update_core() {
  say "Configuring pacman and updating the entire system..."
  sudo pacman-key --delete all
  sudo pacman-key --populate archlinux
  sudo pacman -Syy
  sudo pacman -Suu
  cls
}

install_yay() {
  if ! type -p yay &>/dev/null; then
    say "Installing yay: the AUR helper..."
    pac_install git base-devel
    git clone "${urls[yay]}"
    cd yay-bin || exit
    makepkg -si
    cd ..
    rm -rf yay-bin
    cls
  else
    say "Yay is already installed. Moving on..."
    cls
  fi
}

install_core() {
  for pkg in "${pkgs[@]}"; do
    pac_install "$pkg"
  done
}

install_extras() {
  install_yay
  for extra in "${extras[@]}"; do
    aur_install "$extra"
  done
}

install_omz() {
  if ! type -p omz &>/dev/null; then
    say "Installing OMZ..."
    sh -c "$(curl -fsSL "${urls[omz]}")" "" --keep-zshrc --unattended
    cls
  else
    say "OMZ is already installed. Moving on..."
    cls
  fi
}

install_zsh_plugins() {
  local omz="$HOME/.oh-my-zsh" plugin
  for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    if [ -d "$omz/plugins/$plugin" ] || [ -d "$omz/custom/plugins/$plugin" ]; then
      say "$plugin is already installed. Moving on..."
    else
      say "Installing $plugin..."
      git clone --depth 1 "${urls[zsh_plugins]}/$plugin" "$omz/custom/plugins/$plugin"
    fi
  done
  cls
}

install_nfs() {
  tempdir="$HOME/temp"
  fonts=("JetBrainsMono")
  fontdir="$HOME/.local/share/fonts"

  repo="ryanoasis/nerd-fonts"
  apiurl="https://api.github.com/repos/$repo/releases/latest"
  version="$(curl --silent "$apiurl" | grep -Po '"tag_name": "\K.*?(?=")')"
  release="https://github.com/$repo/releases/download/$version"

  say "Installing Nerd Fonts (Version: $version)..."
  for font in "${fonts[@]}"; do
    exists=$(fc-list | grep -i "$font")
    if [ -z "$exists" ]; then
      SX=0
      say "Nope. $font is not installed." &&
        say "Downloading..." &&
        mkdir -p "$tempdir" &&
        wget --show-progress -q "$release/$font.zip" -P "$tempdir" &&
        unzip -qq "$tempdir/$font.zip" -d "$fontdir" &&
        SX=1
    else
      say "$font is already installed."
    fi
  done

  if [ "$SX" -eq 1 ]; then
    say "Updating cache..." &&
      fc-cache -fv >/dev/null 2>&1 &&
      rm -rf "$tempdir"
  fi
  cls
}

install_rust_tools() {
  # Neovim's Rust support (rustaceanvim) needs rust-analyzer from rustup.
  if type -p rustup &>/dev/null; then
    say "Adding rust-analyzer to the Rust toolchain..."
    rustup component add rust-analyzer
    cls
  fi
}

setup() {
  hi

  sudo cp "${paths[cz]}/home/etc/pacman.conf" "/etc/pacman.conf"
  sudo cp "${paths[cz]}/home/etc/monitor.conf" "/etc/X11/xorg.conf.d/10-monitor.conf"

  update_core
  install_core
  install_extras
  install_nfs
  install_omz
  install_zsh_plugins
  install_rust_tools
  hi
}

if [[ $STATUS == "enabled" ]]; then
  setup
fi
