<div style="font-family:JetBrainsMono Nerd Font">
<img
    src="neuromancer.jpeg"
    align="right" width=50%
    style="margin:0px 0px 25px 50px"
    alt="A person plugged into the matrix. Literally."
/>
<div align="justify">

# *`neuromancer`*

> Neuro from the nerves, the silver paths. Romancer. Necromancer. I call up the dead.[^1]

These are my dot files, for the machine that I use to plug into the Matrix[^2]. Feel free to use anything, but beware: don't copy stuff blindly, lest they break your system.

The machine runs Arch Linux with i3 on X11, and the files are managed with [chezmoi](https://chezmoi.io). The desktop has 11 switchable themes ("rices"), ported from [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles). Picking one recolours everything, from the bar and window borders to the terminals and Neovim.

New here? Press `Win+Shift+t` to pick a rice, `Win+Shift+w` to pick a wallpaper, `Win+c` to open the dashboard and `Win+b` to toggle the bar.

</div>
</div>

<br clear="right"/>

## What's inside

| Role | Tool | Configuration |
| --- | --- | --- |
| Window manager | [i3](https://i3wm.org) | [`i3/config`](home/dot_config/i3/config) |
| Bars | [polybar](https://github.com/polybar/polybar) or [eww](https://github.com/elkowar/eww), depending on the rice | [`rice/bars`](home/dot_config/rice/bars) |
| Dashboard and music widget | eww | [`eww`](home/dot_config/eww) |
| Compositor | [picom](https://github.com/yshui/picom) | [`rice/picom`](home/dot_config/rice/picom) |
| Launcher and menus | [rofi](https://github.com/davatorium/rofi) | [`rofi`](home/dot_config/rofi) |
| Notifications | [dunst](https://dunst-project.org) | [`dunst/dunstrc`](home/dot_config/dunst/dunstrc) |
| Terminals | [kitty](https://sw.kovidgoyal.net/kitty/) (main), [Alacritty](https://alacritty.org) | [`kitty.conf`](home/dot_config/kitty/kitty.conf), [`alacritty.toml`](home/dot_config/alacritty.toml) |
| Shell | zsh, [Oh My Zsh](https://ohmyz.sh), [atuin](https://atuin.sh) | [`dot_zshrc`](home/dot_zshrc) |
| Editor | [Neovim](https://neovim.io) with [LazyVim](https://www.lazyvim.org) | [`nvim`](home/dot_config/nvim) |
| File manager | [yazi](https://yazi-rs.github.io) | [`yazi.toml`](home/dot_config/yazi/yazi.toml) |
| System monitor | [bottom](https://github.com/ClementTsang/bottom) | [`bottom.toml`](home/dot_config/bottom/bottom.toml) |
| Music | [ncspot](https://github.com/hrkfdn/ncspot) | [`ncspot/config.toml`](home/dot_config/ncspot/config.toml) |
| System information | [fastfetch](https://github.com/fastfetch-cli/fastfetch) | [`fastfetch/config.jsonc`](home/dot_config/fastfetch/config.jsonc) |
| Clock and timer | [peaclock](https://github.com/octobanana/peaclock) | [`peaclock/config`](home/dot_config/peaclock/config) |
| Git | git with [delta](https://github.com/dandavison/delta) | [`dot_gitconfig`](home/dot_gitconfig) |

The scripts that tie these together are in [`home/dot_bin`](home/dot_bin), which becomes `~/.bin`.

## Installation

[`neuromancer.sh`](neuromancer.sh) rebuilds the whole system on top of a fresh Arch Linux:

1. Install Arch with `archinstall`, using the **Minimal** profile. Choose **NetworkManager** for the network, and create a user with sudo rights.
2. Reboot, log in as that user, and connect to the internet; `nmtui` sets up Wi-Fi.
3. Download the script and read it, then run it as your user, not as root:

   ```sh
   curl -fLO https://raw.githubusercontent.com/astrogewgaw/neuromancer/main/neuromancer.sh
   less neuromancer.sh
   bash neuromancer.sh
   ```

4. Reboot. [ly](https://codeberg.org/fairyglade/ly) asks for your password and starts i3.

The script installs the packages, Oh My Zsh with its plugins, and the toolchains (Rust, Julia, micromamba, TinyTeX and Claude Code). It then applies the dotfiles with chezmoi and enables the system services. A step that fails doesn't stop it; it lists the failures at the end, and can be run again.

On a system that is already set up, the same script adds only what is missing. It updates the dotfiles first, so run it from there:

```sh
chezmoi git pull
bash ~/.local/share/chezmoi/neuromancer.sh
```

If a package is missing, pacman upgrades the whole system along with installing it. A file in `/etc` that differs from mine is replaced, and the old one is kept with a `~` at the end of its name.

> [!WARNING]
> The script starts working as soon as you run it, without asking for confirmation. It upgrades the whole system, installs repository and AUR packages with `--noconfirm`, and runs the toolchains' own installers from the internet. It overwrites your dotfiles, `/etc/pacman.conf`, and the keyboard, monitor, TrackPoint, touchpad, zram and Wi-Fi driver settings in `/etc`. It also replaces the login prompt on the first virtual terminal with ly, and makes zsh your login shell. Trim the package lists to taste; the `hardware` list and some of the files in [`home/etc`](home/etc) are specific to my AMD ThinkPad.

To use only the dotfiles, skip the script and let chezmoi show you what would change before applying anything:

```sh
sudo pacman -S --needed git chezmoi
chezmoi init astrogewgaw/neuromancer
chezmoi diff
chezmoi apply
```

The script doesn't provide any wallpapers. Put your own images in `~/walls`; see [Wallpapers](#wallpapers).

It doesn't install the text fonts either. Put Inconsolata, JetBrainsMono Nerd Font and Meslo Nerd Font in `~/.local/share/fonts`; the bars, menus and terminals use them.

### Change these if you are not me

- **Git identity:** the name, email and GitHub user in [`dot_gitconfig`](home/dot_gitconfig).
- **Home directory:** `/home/upanda` is hardcoded in [`dot_zshrc`](home/dot_zshrc) and in the Claude Code entry of [`custom.lua`](home/dot_config/nvim/lua/plugins/custom.lua).
- **Message of the day:** every new shell shows system information next to random art from [`~/.local/share/ascii`](home/dot_local/share/ascii), through [`motd.sh`](home/dot_bin/executable_motd.sh). Remove the last line of `dot_zshrc` if you don't want it.
- **Monitors:** the workspaces in [`i3/config`](home/dot_config/i3/config) and [`monitor.conf`](home/etc/monitor.conf) are tied to the outputs `eDP` and `HDMI-A-0`. `xrandr` lists yours.
- **Time zone:** `Asia/Kolkata` in [`peaclock/config`](home/dot_config/peaclock/config).
- **Weather:** set `WEATHER_LOCATION` to a city. Otherwise [wttr.in](https://wttr.in) guesses it from your IP address.

## Rices

| Rice | Colour scheme | Bar |
| --- | --- | --- |
| [`aline`](home/dot_config/rice/rices/aline/theme.sh) | Rosé Pine Dawn (light) | polybar, top |
| [`andrea`](home/dot_config/rice/rices/andrea/theme.sh) | Unnamed light scheme; Neovim uses Catppuccin Latte | eww, top |
| [`brenda`](home/dot_config/rice/rices/brenda/theme.sh) | Everforest | polybar, top |
| [`cristina`](home/dot_config/rice/rices/cristina/theme.sh) | Rosé Pine Moon | polybar, bottom |
| [`cynthia`](home/dot_config/rice/rices/cynthia/theme.sh) | Kanagawa Dragon | polybar, top and bottom |
| [`emilia`](home/dot_config/rice/rices/emilia/theme.sh) | Tokyo Night (**default rice**) | polybar, top |
| [`karla`](home/dot_config/rice/rices/karla/theme.sh) | Zombie-Night | polybar, top, in three pieces |
| [`pamela`](home/dot_config/rice/rices/pamela/theme.sh) | Lovelace | polybar, top, in six pieces |
| [`silvia`](home/dot_config/rice/rices/silvia/theme.sh) | Gruvbox | polybar, top |
| [`varinka`](home/dot_config/rice/rices/varinka/theme.sh) | Monochrome | polybar, top |
| [`z0mbi3`](home/dot_config/rice/rices/z0mbi3/theme.sh) | Decay (decayce) | eww, left |

<details>
<summary><b>Previews</b></summary>
<br/>
<table>
<tr>
<td align="center"><img src="home/dot_config/rice/rices/aline/preview.webp" width="180" alt="Preview of the aline rice"/><br/><code>aline</code></td>
<td align="center"><img src="home/dot_config/rice/rices/andrea/preview.webp" width="180" alt="Preview of the andrea rice"/><br/><code>andrea</code></td>
<td align="center"><img src="home/dot_config/rice/rices/brenda/preview.webp" width="180" alt="Preview of the brenda rice"/><br/><code>brenda</code></td>
<td align="center"><img src="home/dot_config/rice/rices/cristina/preview.webp" width="180" alt="Preview of the cristina rice"/><br/><code>cristina</code></td>
</tr>
<tr>
<td align="center"><img src="home/dot_config/rice/rices/cynthia/preview.webp" width="180" alt="Preview of the cynthia rice"/><br/><code>cynthia</code></td>
<td align="center"><img src="home/dot_config/rice/rices/emilia/preview.webp" width="180" alt="Preview of the emilia rice"/><br/><code>emilia</code></td>
<td align="center"><img src="home/dot_config/rice/rices/karla/preview.webp" width="180" alt="Preview of the karla rice"/><br/><code>karla</code></td>
<td align="center"><img src="home/dot_config/rice/rices/pamela/preview.webp" width="180" alt="Preview of the pamela rice"/><br/><code>pamela</code></td>
</tr>
<tr>
<td align="center"><img src="home/dot_config/rice/rices/silvia/preview.webp" width="180" alt="Preview of the silvia rice"/><br/><code>silvia</code></td>
<td align="center"><img src="home/dot_config/rice/rices/varinka/preview.webp" width="180" alt="Preview of the varinka rice"/><br/><code>varinka</code></td>
<td align="center"><img src="home/dot_config/rice/rices/z0mbi3/preview.webp" width="180" alt="Preview of the z0mbi3 rice"/><br/><code>z0mbi3</code></td>
</tr>
</table>
</details>

### Switching

Press `Win+Shift+t`, or use [`rice.sh`](home/dot_bin/executable_rice.sh):

| Command | What it does |
| --- | --- |
| `rice.sh <name>` | Switch to a rice |
| `rice.sh --menu` | Pick a rice with rofi |
| `rice.sh --list` | List the available rices |
| `rice.sh --current` | Print the active rice |
| `rice.sh --restore` | Re-apply the active rice (i3 does this at startup) |
| `rice.sh --render-only` | Regenerate the colour files without reloading anything |

### How it works

Each rice is a single `theme.sh` with its colours, fonts, bar, and picom, dunst and rofi options. `rice.sh` reads it and runs every script in [`rice/modules`](home/dot_config/rice/modules), each of which writes the generated files for one part of the desktop. Many of them go to `~/.cache/rice`, and the main configs include them. It then sets the wallpaper and reloads the running programs, including any open Neovim.

Don't edit the generated files, since the next switch overwrites them. `chezmoi apply` regenerates them too, but reloads nothing; run `rice.sh --restore` for that.

To add a rice, copy a directory in [`rice/rices`](home/dot_config/rice/rices), edit its `theme.sh`, and replace `preview.webp`, which the menu shows. `main_bar` selects one of the layouts in [`rice/bars`](home/dot_config/rice/bars). The optional `nvim_colorscheme` sets Neovim's colour scheme; without it, Neovim uses Kanagawa, light or dark to match the background.

### Wallpapers

`Win+Shift+w` picks a wallpaper from `~/walls`, and the choice is remembered separately for each rice. The images are not in this repository. Each rice's default is the `DEFAULT_WALL` in its `theme.sh`. Most of them come from gh0stzk's dotfiles, and [`NOTICE`](home/dot_config/rice/NOTICE) lists which file is which. If a rice's default is missing, the first image in `~/walls` is used.

## Keybindings

These are the main ones; [`i3/config`](home/dot_config/i3/config) has them all. Focus moves with the arrow keys, not `hjkl`: `Win+h` splits and `Win+l` locks the screen.

The screen locks before the laptop sleeps. It also locks and turns off after 10 minutes without input, except while a fullscreen window is visible ([`keep-awake.sh`](home/dot_bin/executable_keep-awake.sh)).

| Keys | Action |
| --- | --- |
| **Applications** | |
| `Win+Return` | Terminal (kitty) |
| `Win+d` | Application launcher |
| `Print` | Screenshot (flameshot) |
| `Win+l` | Lock the screen |
| **Desktop** | |
| `Win+c` | Dashboard |
| `Win+b` | Show or hide the bar |
| `Win+Shift+t` | Pick a rice |
| `Win+Shift+w` | Pick a wallpaper |
| `Win+Shift+c` / `Win+Shift+r` | Reload / restart i3 |
| **Windows** | |
| `Win+arrows` | Move focus |
| `Win+Shift+arrows` | Move the window |
| `Win+Shift+q` | Close the window |
| `Win+f` | Toggle fullscreen |
| `Win+Shift+space` | Toggle floating |
| `Win+space` | Switch focus between tiled and floating windows |
| `Win+r` | Resize mode: arrows resize, `Shift` takes bigger steps, `Esc` leaves |
| **Layout** | |
| `Win+h` / `Win+v` | Split horizontally / vertically |
| `Win+w` / `Win+s` / `Win+e` | Tabbed / stacked / split layout |
| `Win+a` | Focus the parent container |
| **Workspaces** | |
| `Win+1` … `Win+0` | Go to workspace 1 … 10 |
| `Win+Shift+1` … `Win+Shift+0` | Move the window to workspace 1 … 10 |

Odd workspaces open on the laptop screen and even ones on the external monitor. The volume, brightness and media keys work as labelled.

## Bar and popups

Clicking an element of the bar opens its popup right next to it, and clicking again closes it. What is clickable depends on the bar, but between them they cover:

- **Menus:** applications, power, rices, and pending pacman and AUR updates.
- **Widgets:** the dashboard and a music player.
- **Windows:** ncspot, which keeps playing while hidden, the volume mixer, and the network and Bluetooth managers.

Wi-Fi networks and Bluetooth devices are picked from the tray icons of [`nm-applet`](https://gitlab.gnome.org/GNOME/network-manager-applet) and [Blueman](https://github.com/blueman-project/blueman).

Music controls go through `playerctl`, so they work with any MPRIS player, such as ncspot, Firefox or VLC. [`OpenApps`](home/dot_bin/executable_OpenApps) defines all the click actions.

## Files

yazi is the file manager. USB drives are mounted when you plug them in. `M` lists all drives: `Enter` opens the selected one, `m` mounts it, `u` unmounts it and `e` ejects it.

## Neovim

The setup is LazyVim with extras for the languages I use, and its colour scheme follows the rice.

| Language | Setup |
| --- | --- |
| Python | pyright for types, ruff for linting and formatting |
| Julia | [JETLS](https://github.com/aviatesk/JETLS.jl), expected at `~/.julia/bin/jetls` |
| Rust | LazyVim's Rust extra, with rust-analyzer from rustup |
| Go | LazyVim's Go extra |
| C and C++ | clangd, clang-format |
| LaTeX | vimtex and texlab; compiles with tectonic on save, opens in Okular |
| Quarto | quarto-nvim, with completion and diagnostics inside code cells |

Some additions of my own:

- **REPL:** `<leader>rr` toggles a Python or Julia REPL in a split. `<leader>rl` sends the line, `<leader>rs` the selection, `<leader>rc` the current `# %%` cell and `<leader>rf` the file.
- **Unicode input:** `\alpha<Tab>` becomes `α`, as in the Julia REPL, in Julia, Markdown and Quarto files.
- **Claude Code:** `<leader>ac` toggles it, `<leader>as` sends the selection, and `<leader>aa` / `<leader>ad` accept or reject a diff.
- **Moving lines:** `Alt+Up` and `Alt+Down`.

## Repository layout

```text
.
├── neuromancer.sh          rebuilds the system on a fresh Arch Linux
└── home/                   what chezmoi manages (set by .chezmoiroot)
    ├── dot_bin/            scripts, installed to ~/.bin
    ├── dot_config/         application configs, installed to ~/.config
    │   └── rice/           rices, bars, picom configs and render modules
    ├── dot_local/share/ascii/   terminal art shown by motd.sh in new shells
    ├── etc/                system files, copied to /etc by neuromancer.sh
    └── run_after_render-rice.sh   regenerates the rice after every apply
```

chezmoi encodes file attributes in names: `dot_zshrc` becomes `~/.zshrc`, and `executable_rice.sh` becomes an executable `rice.sh`.

## Licence

My own files are under the [MIT licence](LICENSE). The files ported from [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles) are under [GPL-3.0](home/dot_config/rice/LICENSE.GPL-3.0), not MIT. [`NOTICE`](home/dot_config/rice/NOTICE) lists what came from where. The `monster` and `tiefighter` terminal art comes from [shell-color-scripts](https://gitlab.com/dwt1/shell-color-scripts) (MIT).

[^1]: Gibson, William. Neuromancer. ACE, July 1984. p. 243-244.
[^2]: Art (on the right) by [*Jason Gonzalez*](https://www.instagram.com/deathburger).
