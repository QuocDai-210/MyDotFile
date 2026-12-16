# MyDotFile
Arch Linux + niri dotfiles. Restore on a new machine: `./install.sh`.

- `.config` (incl. VS Code settings), `.local` (incl. Noctalia `state/noctalia/settings.toml`), `.claude`, `.bashrc`, `.bash_profile`, `.gitconfig` (email asked at install) -> `$HOME`
- `system/` -> package lists, VS Code extensions, enabled services, `/etc` files, SDDM themes, dconf dump
- Not stored: browser/Postman profiles, VS Code caches, credentials, `~/.local/bin/{claude,agy,starship}` binaries, other qylock themes (cloned by install.sh; the theme in use is in `qylock-themes/`)
- Re-run the sync: copy changed files from `$HOME` back, refresh `system/pkglist-*.txt` with `pacman -Qqen` / `pacman -Qqem`.
