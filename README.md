# Dotfiles

nvim, pi, ghostty (btw) and other configs managed with [GNU Stow](https://www.gnu.org/software/stow/).

ai readme below:

## Layout

Each top-level directory is a Stow package whose contents mirror paths below `$HOME`:

```text
nvim/.config/nvim/
ghostty/.config/ghostty/
pi/.pi/agent/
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
stow --no-folding --target="$HOME" nvim ghostty pi
```

`--no-folding` keeps the configuration directories real and links only their files. This prevents Pi from writing credentials, sessions, and caches inside the repository.

Authenticate Pi on the new machine:

```sh
pi
/login
```

Install the `MonoLisa Variable` font used by Ghostty, or change `font-family` in `ghostty/.config/ghostty/config`.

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
stow --no-folding --target="$HOME" --restow nvim ghostty pi
```

Remove the managed links without deleting repository files:

```sh
stow --target="$HOME" --delete nvim ghostty pi
```

## Existing-file conflicts

Stow refuses to overwrite ordinary files. Back up or remove an existing config before the first deployment. Preview operations with:

```sh
stow --no-folding --target="$HOME" --simulate --verbose nvim ghostty pi
```
