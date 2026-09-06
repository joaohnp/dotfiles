# Dotfiles

nvim, pi, ghostty (btw), hyprland and other configs managed with [GNU Stow](https://www.gnu.org/software/stow/).

ai readme below

## Layout

Each top-level directory is a Stow package whose contents mirror paths below `$HOME`:

```text
nvim/.config/nvim/
ghostty/.config/ghostty/
pi/.pi/agent/
hyprland/.config/hypr/
```

Pi credentials, sessions, trust decisions, caches, and downloaded packages are intentionally not tracked. Pi recreates the packages declared in `settings.json`; authentication must be completed separately on each machine.

## Linux setup

Install Git, GNU Stow, Neovim, Ghostty, Node.js, and Pi. Pi is currently pinned to version 0.84.4:

```sh
npm install --global --ignore-scripts @earendil-works/pi-coding-agent@0.84.4
```

Clone this repository anywhere, then run Stow from its root:

```sh
git clone git@github.com:joaohnp/dotfiles.git ~/github/dotfiles
cd ~/github/dotfiles
stow --no-folding --target="$HOME" nvim ghostty pi hyprland
```

`--no-folding` keeps the configuration directories real and links only their files. This prevents Pi from writing credentials, sessions, and caches inside the repository.

Authenticate Pi on the new machine:

```sh
pi
/login
```

Install the `MonoLisa Variable` font used by Ghostty, or change `font-family` in `ghostty/.config/ghostty/config`.

## Hyprland (CachyOS)

`hyprland/.config/hypr/` contains `hyprland.conf`, its sourced files under `config/`, and `hyprpaper.conf`. Review these before deploying on another machine:

- **Monitors:** `config/monitor.conf` currently selects `DP-1` at `1920x1080@165`, position `0x0`, scale `1`. Adjust for the target display; `hyprctl monitors` lists connected outputs in a running Hyprland session.
- **Wallpapers:** `hyprpaper.conf` references `/home/joaohnp/Documents/wallpaper.jpg`, which is not included in this repo. Update both wallpaper paths. `config/autostart.conf` also starts `swaybg` with a CachyOS wallpaper under `/usr/share/wallpapers/`; choose one wallpaper service and an available image.
- **Keyboard:** `config/input.conf` uses the US international layout (`us` / `intl`). Adjust it for your keyboard.
- **Applications and services:** review `config/defaults.conf`, `config/keybinds.conf`, `config/autostart.conf`, and `hyprland.conf`. They reference installed tools and CachyOS-specific paths, including Waybar, rofi, swaylock-fancy, fcitx5, and the KDE polkit agent. fcitx5 is currently started in both `hyprland.conf` and `config/autostart.conf`.

Stow only links these files: it does not install Hyprland, supporting applications, fonts, or wallpapers, and it does not configure a login session. Companion configurations such as Waybar and rofi are not included in this package. Hyprland syntax can also vary between versions.

The `hyprland` package is optional; omit it from the Stow commands on machines that do not use Hyprland. Existing CachyOS configs must be backed up or moved before deployment (see below). Edits through the Stowed files, including machine-specific adjustments, appear in this repo—review them before committing.

## Updating configuration

The files in `$HOME` are symlinks into this repository. Edit them normally, then commit from the repository:

```sh
cd ~/github/dotfiles
git status
git add .
git commit
git push
```

After adding, removing, or moving files inside a package, refresh its links:

```sh
stow --no-folding --target="$HOME" --restow nvim ghostty pi hyprland
```

Remove the managed links without deleting repository files:

```sh
stow --target="$HOME" --delete nvim ghostty pi hyprland
```

## Existing-file conflicts

Stow refuses to overwrite ordinary files. Back up or remove an existing config before the first deployment. Preview operations with:

```sh
stow --no-folding --target="$HOME" --simulate --verbose nvim ghostty pi hyprland
```
