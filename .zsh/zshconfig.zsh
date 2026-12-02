set -o vi
bindkey -v '^?' backward-delete-char

export PNPM_HOME="$HOME/Library/pnpm"

path=(
  "/opt/homebrew/opt/python/libexec/bin"
  "/opt/homebrew/opt/rustup/bin"
  "$PNPM_HOME/bin"
  "$HOME/bin"
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  $path
)
export PATH

# enable colors in ls output
export CLICOLOR=1
# Customize ls colors
# BSD LSCOLORS
export LSCOLORS=GxFxCxDxBxegedabagaced
# Equivalent GNU LS_COLORS
export LS_COLORS='di=1;36:ln=1;35:so=1;32:pi=1;33:ex=1;31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=34;43'
# list-colors uses GNU LS_COLORS syntax
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# colorize plugin
export ZSH_COLORIZE_TOOL=pygmentize
export ZSH_COLORIZE_STYLE="dracula"
alias less="cless"

# configure z (jump)
ZSHZ_NO_RESOLVE_SYMLINKS=1

# save an unreasonably large amount of zsh history
export HISTSIZE=999999999
export SAVEHIST=$HISTSIZE
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY

# allow comments during interactive shells
setopt INTERACTIVE_COMMENTS

# iterm2 shell integration
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# fzf key bindings and fuzzy completion
source <(fzf --zsh)

# change title of diff2html page
alias prettydiff='diff2html -t "diff2html"'

# mise
eval "$(mise activate zsh)"

# jujutsu
source <(COMPLETE=zsh jj)

# misc
alias clpbcopy='tr -d "\n" | pbcopy'
alias hg='history 0 | grep'
alias kill-dock='killall Dock'
alias rand-uuid='uv run python -c "import uuid; print(uuid.uuid4())"'
