# ---------- History ----------
HISTFILE="$HOME/.local/state/zsh/history"
HISTSIZE=100000
SAVEHIST=100000
setopt EXTENDED_HISTORY        # save timestamps and durations
setopt SHARE_HISTORY           # share history between open shells
setopt HIST_IGNORE_ALL_DUPS    # drop older duplicates
setopt HIST_IGNORE_SPACE       # commands starting with a space aren't saved
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY             # show !! expansions before running

# ---------- General options ----------
setopt AUTO_CD                 # type a directory name to cd into it
setopt AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP
setopt EXTENDED_GLOB

# ---------- Line editing (Emacs keymap) ----------
bindkey -e
WORDCHARS=${WORDCHARS//[\/.-]/}   # Alt+Backspace / C-w stop at / . -
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search     # Up: history matching typed prefix
bindkey '^[[B' down-line-or-beginning-search   # Down
bindkey '^[[H' beginning-of-line               # Home
bindkey '^[[F' end-of-line                     # End
bindkey '^[[3~' delete-char                    # Delete
bindkey '^[[1;5C' forward-word                 # Ctrl+Right
bindkey '^[[1;5D' backward-word                # Ctrl+Left
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line               # edit current command in $EDITOR

# ---------- Completion ----------
autoload -Uz compinit
compinit -d "$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.cache/zsh/compcache"

# ---------- Colors ----------
eval "$(dircolors -b)"

# ---------- Aliases ----------
alias ls='eza --group-directories-first --icons=auto'
alias ll='eza -l --group-directories-first --icons=auto --git'
alias la='eza -la --group-directories-first --icons=auto --git'
alias lt='eza --tree --level=2 --icons=auto'
alias cat='batcat --paging=never'
alias bat='batcat'
alias grep='grep --color=auto'
alias e='emacsclient -n'        # open file in the existing Emacs window
alias et='emacsclient -t'       # open file in Emacs inside the terminal
alias ec='emacsclient -c -n'    # open file in a new Emacs window

# ---------- Tools ----------
eval "$("$HOME/.local/bin/mise" activate zsh)"
eval "$(zoxide init zsh)"       # z <dir>, zi for interactive pick
source <(fzf --zsh)             # Ctrl+R history, Ctrl+T files, Alt+C cd
export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'batcat --color=always --style=numbers --line-range=:200 {}'"
export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
export MANROFFOPT="-c"

# ---------- Prompt ----------
eval "$(starship init zsh)"

# ---------- Plugins (syntax highlighting must be last) ----------
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Local, machine-specific additions (not tracked)
[[ -r "$ZDOTDIR/local.zsh" ]] && source "$ZDOTDIR/local.zsh"
