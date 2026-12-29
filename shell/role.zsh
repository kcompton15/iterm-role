path=("$HOME/.local/bin" $path)
typeset -U path

fpath=("$HOME/.local/share/role/completions" $fpath)
autoload -Uz _role
if (( ! $+functions[compdef] )); then
  autoload -Uz compinit && compinit
fi
compdef _role role ai

ai() {
  if [ $# -lt 2 ]; then
    echo "usage: ai <title> [color] [background] <command> [args]" >&2
    return 1
  fi
  local r=$1
  local -a style
  shift
  while [ $# -ge 2 ] && [ ${#style} -lt 2 ] && role --is-style "$1"; do
    style+=("$1")
    shift
  done
  role "$r" "${style[@]}" || return 1
  "$@"
}

if [[ -z $ROLE_NO_ALIASES ]]; then
  alias rman='role manage'
  alias rp='role plan'
  alias rx='role exec'
  alias rr='role review'
  alias r0='role off'
  if [[ -r $HOME/.local/share/role/extra.zsh ]]; then
    source "$HOME/.local/share/role/extra.zsh"
  fi
fi
