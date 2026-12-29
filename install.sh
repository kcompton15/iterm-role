#!/bin/zsh
set -eu

src=${0:A:h}
bin=$HOME/.local/bin
share=$HOME/.local/share/role
zshrc=${ZDOTDIR:-$HOME}/.zshrc
line='source "$HOME/.local/share/role/role.zsh"'

[[ $(uname) == Darwin ]] || { echo "role only works on macOS with iTerm2." >&2; exit 1; }
python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))' 2>/dev/null || {
  echo "role needs Python 3.9 or newer. Run: xcode-select --install" >&2
  exit 1
}

mkdir -p "$bin" "$share/completions" "$share/backgrounds"
if [[ -e $bin/role ]] && ! cmp -s "$src/bin/role" "$bin/role"; then
  backup="$bin/role.bak-$(date +%Y%m%d%H%M%S)"
  cp -p "$bin/role" "$backup"
  echo "Kept your old role at $backup"
fi
install -m 755 "$src/bin/role" "$bin/role"
install -m 644 "$src/shell/role.zsh" "$share/role.zsh"
install -m 644 "$src/completions/_role" "$share/completions/_role"
install -m 644 "$src"/backgrounds/*.(jpg|txt) "$share/backgrounds/"
if [[ -e $src/shell/extra.zsh ]]; then
  install -m 644 "$src/shell/extra.zsh" "$share/extra.zsh"
fi

if ! grep -qsF "$line" "$zshrc"; then
  printf '\n%s\n' "$line" >> "$zshrc"
  echo "Added role to $zshrc"
fi

echo "Done. Open a new iTerm tab and try: role review teal gilded"
