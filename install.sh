#!/usr/bin/env bash
# Restore dotfiles on a fresh Arch install. Run from the repo root.
set -euo pipefail
R="$(cd "$(dirname "$0")" && pwd)"

# 1. packages (yay must exist first for AUR)
sudo pacman -S --needed - < "$R/system/pkglist-native.txt"
command -v yay >/dev/null && yay -S --needed - < "$R/system/pkglist-aur.txt"

# 2. user files -> $HOME
mkdir -p "$HOME/.config"; cp -a "$R/.config/." "$HOME/.config/"
mkdir -p "$HOME/.local"; cp -a "$R/.local/." "$HOME/.local/"
mkdir -p "$HOME/.claude"; cp -a "$R/.claude/." "$HOME/.claude/"
cp -a "$R/.bashrc" "$R/.bash_profile" "$HOME/"
[ -f "$HOME/.gitconfig" ] || { cp "$R/.gitconfig" "$HOME/"; read -rp "git email: " e; git config --global user.email "$e"; }
dconf load / < "$R/system/dconf.ini"

# 3. system files
sudo cp -a "$R/system/etc/." /etc/
sudo mkdir -p /usr/share/sddm/themes && sudo cp -a "$R/system/sddm-themes/." /usr/share/sddm/themes/

# 4. services
grep -v '^$' "$R/system/services-system.txt" | xargs -r sudo systemctl enable
grep -v '^$' "$R/system/services-user.txt" | xargs -r systemctl --user enable
systemctl --user mask mako.service   # mako masked on the source machine

# 5. lockscreen theme assets: themes_link -> qylock themes (not vendored, 650MB)
if [ ! -d "$HOME/Projects/qylock" ]; then
  mkdir -p "$HOME/Projects" && git clone https://github.com/Darkkal44/qylock "$HOME/Projects/qylock"
fi
cp -a "$R/qylock-themes/." "$HOME/Projects/qylock/themes/"   # theme in use, exact copy
ln -sfn "$HOME/Projects/qylock/themes" "$HOME/.local/share/quickshell-lockscreen/themes_link"
fc-cache -f
command -v code >/dev/null && xargs -r -n1 code --install-extension < "$R/system/vscode-extensions.txt"
echo "Done. Log out and back in."
