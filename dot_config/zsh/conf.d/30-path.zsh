if command -v brew >/dev/null 2>&1; then
  eval "$(brew shellenv)"
fi

typeset -U path
path=(
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  "$HOME/go/bin"
  $path
)

if command -v brew >/dev/null 2>&1; then
  _brew_rustup=$(brew --prefix rustup 2>/dev/null)
  [[ -x $_brew_rustup/bin/rustup ]] && path=("$_brew_rustup/bin" $path)
  unset _brew_rustup
fi
