# Dotfiles

nvim, pi, ghostty (btw), hyprland, keyboard, and other configs managed with [GNU Stow](https://www.gnu.org/software/stow/).

ai readme below

## Layout

Each top-level directory is a Stow package whose contents mirror paths below `$HOME`:

```text
nvim/.config/nvim/
ghostty/.config/ghostty/
pi/.pi/agent/
hyprland/.config/hypr/
keyboard/.XCompose
keyboard/.config/autostart/
```

Pi credentials, sessions, trust decisions, caches, and downloaded packages are intentionally not tracked. Pi recreates the packages declared in `settings.json`; authentication must be completed separately on each machine.

## Linux setup

Install Git, GNU Stow, Neovim, Ghostty, Node.js, and Pi. Pi is currently pinned to version 0.85.0:

```sh
npm install --global --ignore-scripts @earendil-works/pi-coding-agent@0.85.0
```

Clone this repository anywhere, then run Stow from its root:

```sh
git clone git@github.com:joaohnp/dotfiles.git ~/github/dotfiles
cd ~/github/dotfiles
stow --no-folding --target="$HOME" nvim ghostty pi hyprland keyboard
```

`--no-folding` keeps the configuration directories real and links only their files. This prevents Pi from writing credentials, sessions, and caches inside the repository.

Authenticate Pi on the new machine:

```sh
pi
/login
```

Install the `MonoLisa Variable` font used by Ghostty, or change `font-family` in `ghostty/.config/ghostty/config`.

## Keyboard and Portuguese composition

The `keyboard` package deploys `~/.XCompose`. It keeps the locale's standard Compose table, then applies small user overrides for a US International keyboard. In particular, apostrophe (dead acute) followed by `c`/`C` produces `ç`/`Ç`, independently of the desktop language.

The XKB layout remains `us` with the `intl` variant in the Hyprland package. This is the sole input path: the package's XDG autostart override disables Fcitx5 even if a distribution installs it. Hyprland sets `GTK_IM_MODULE=simple` because GTK 4.20+ otherwise delegates dead-key handling to an input-method daemon; GTK's built-in simple context reads `~/.XCompose`. No `QT_IM_MODULE` or `XMODIFIERS` override is needed. Applications normally load Compose rules at startup, so restart them—or log out and back in—after changing `.XCompose`.

Validate the Compose file with:

```sh
keyboard/tests/compose-test.sh
```

## Hyprland (CachyOS)

`hyprland/.config/hypr/hyprland.lua` is the active entry point, using the native Lua API introduced in Hyprland 0.55 and validated against 0.56.2. Modules live under `lua/`: environment, monitors, colors, appearance/layouts, animations, input/gestures, rules, binds, and autostart. The old `hyprland.conf` and `config/*.conf` remain as a legacy reference; Lua does not load them.

- **Monitors:** `lua/monitors.lua` configures `DP-1` at `1920x1080@165`, position `0x0`, scale `1`. Unmatched outputs use automatic configuration. Adjust for your display; `hyprctl monitors` lists connected outputs.
- **Wallpapers:** `lua/autostart.lua` starts only hyprpaper. Its separate `hyprpaper.conf` uses the current `wallpaper { ... }` syntax with `~/Documents/wallpaper.jpg`, an empty monitor (fallback) and `cover` fit. The image is not included in this repo. No swaybg startup or wallpaper systemd service is configured by this package.
- **Keyboard:** `lua/input.lua` preserves US international (`us` / `intl`), focus behavior, sensitivity, and gestures.
- **Applications:** `lua/binds.lua` preserves Ghostty, Nautilus, Wofi, Obsidian, Zen, Telegram, screenshots, media controls, and workspaces 1–10. `SUPER+Tab` intentionally retains both original actions (next group window, then next workspace).
- **Startup:** `lua/autostart.lua` runs only on `hyprland.start`. Keyboard input uses XKB and XCompose directly; no input-method daemon is started. The configured 300-second idle lock requires `swayidle` and `swaylock`. No packages are installed by this config.

Validate the configuration from the `hyprland/` directory:

```sh
lua tests/config-test.lua
Hyprland --verify-config --config "$PWD/.config/hypr/hyprland.lua"
hyprctl reload
hyprctl configerrors
```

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
stow --no-folding --target="$HOME" --restow nvim ghostty pi hyprland keyboard
```

Remove the managed links without deleting repository files:

```sh
stow --target="$HOME" --delete nvim ghostty pi hyprland keyboard
```

## Existing-file conflicts

Stow refuses to overwrite ordinary files. Back up or remove an existing config before the first deployment. Preview operations with:

```sh
stow --no-folding --target="$HOME" --simulate --verbose nvim ghostty pi hyprland keyboard
```
