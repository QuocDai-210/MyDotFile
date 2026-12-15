#!/usr/bin/env bash
# Restore dotfiles on a fresh Arch install. Run from the repo root.
set -euo pipefail
R="$(cd "$(dirname "$0")" && pwd)"

# 1. user files -> $HOME
mkdir -p "$HOME/.config"; cp -a "$R/.config/." "$HOME/.config/"
mkdir -p "$HOME/.local"; cp -a "$R/.local/." "$HOME/.local/"
cp -a "$R/.bashrc" "$R/.bash_profile" "$HOME/"
dconf load / < "$R/system/dconf.ini"

# 2. system files
sudo cp -a "$R/system/etc/." /etc/
sudo mkdir -p /usr/share/sddm/themes && sudo cp -a "$R/system/sddm-themes/." /usr/share/sddm/themes/

# 3. services
grep -v '^$' "$R/system/services-system.txt" | xargs -r sudo systemctl enable
grep -v '^$' "$R/system/services-user.txt" | xargs -r systemctl --user enable
systemctl --user mask mako.service   # mako masked on the source machine

# 4. lockscreen theme assets: themes_link -> qylock themes (not vendored, 650MB)
if [ ! -d "$HOME/Projects/qylock" ]; then
  mkdir -p "$HOME/Projects" && git clone https://github.com/Darkkal44/qylock "$HOME/Projects/qylock"
fi
ln -sfn "$HOME/Projects/qylock/themes" "$HOME/.local/share/quickshell-lockscreen/themes_link"
fc-cache -f
echo "Done. Log out and back in."
