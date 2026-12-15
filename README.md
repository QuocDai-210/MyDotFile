# MyDotFile
Arch Linux + niri dotfiles. Restore on a new machine: `./install.sh`.

- `.config`, `.local`, `.claude`, `.bashrc`, `.bash_profile` -> `$HOME`
- `system/` -> package lists, enabled services, `/etc` files, SDDM themes, dconf dump
- Not stored: browser/VS Code/Postman profiles, credentials, `~/.gitconfig`, `~/.local/bin/{claude,agy,starship}` binaries, qylock themes (cloned by install.sh)
- Re-run the sync: copy changed files from `$HOME` back, refresh `system/pkglist-*.txt` with `pacman -Qqen` / `pacman -Qqem`.
