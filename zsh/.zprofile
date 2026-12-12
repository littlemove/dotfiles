# Login shells: user bin directories at the front of PATH (mirrors ~/.profile).
typeset -U path
path=("$HOME/.local/bin" "$HOME/bin"(N/) $path)
