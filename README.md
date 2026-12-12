# Dotfiles

It only includes the stuff I'm interested in share between computers. The rest is blacklisted by default. It includes:

## ZSH

Needs the following `.zshenv` file in the HOME directory to work:

```bash
# Read by every zsh instance. Keep it minimal; the rest lives in $ZDOTDIR.
export ZDOTDIR="$HOME/.config/zsh"

# Also set in ~/.config/environment.d/50-editor.conf for the graphical session;
# repeated here for TTY and SSH logins.
export EDITOR="emacsclient -t"
export VISUAL="emacsclient -t"
```
### Dependencies:

Required :

- `zsh`: the shell itself.
- `eza`: used by the `ls`, `ll`, `la` and `lt` aliases.
- `bat`: Debian ships it as `batcat`, which is what the `cat` and `bat` aliases call.
- `fzf`: `source <(fzf --zsh)` fails without it. Provides Ctrl+R, Ctrl+T and Alt+C.
- `ripgrep` (`rg`): default file listing for fzf (`FZF_DEFAULT_COMMAND`).
- `zoxide`: `z` and `zi` directory jumping.
- `starship`: the prompt.
- `mise`: must be at `~/.local/bin/mise`, because the path is hard-coded in `.zshrc`.
- `zsh-autosuggestions`: sourced from `/usr/share/zsh-autosuggestions/`.
- `zsh-syntax-highlighting`: sourced from `/usr/share/zsh-syntax-highlighting/`.
- `coreutils`: provides `dircolors`. Already installed on Debian.

Optional:

- `emacs`: provides `emacsclient` for the `e`, `et` and `ec` aliases and for `EDITOR`.
- A [Nerd Font](https://www.nerdfonts.com/) in your terminal: needed for the icons in `eza` and the starship symbols.
- `$ZDOTDIR/local.zsh`: machine-specific overrides. The file is optional and is not tracked.

Installation on Debian 13:

```bash
sudo apt update
sudo apt install zsh eza bat fzf ripgrep zoxide starship \
    zsh-autosuggestions zsh-syntax-highlighting emacs

# mise, installed to ~/.local/bin/mise
curl https://mise.run | sh
```

Then log out and back in, or start a new `zsh`, and make sure it is your login shell:

```bash
chsh -s "$(command -v zsh)"
```
