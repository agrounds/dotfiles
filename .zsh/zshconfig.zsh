set -o vi
bindkey -v '^?' backward-delete-char

path=(
  "/opt/homebrew/opt/python/libexec/bin"
  "$HOME/bin"
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  $path
)
export PATH

# enable colors in ls output
export CLICOLOR=1
# Customize ls colors
export LSCOLORS=GxFxCxDxBxegedabagacad
zstyle ':completion:*' list-colors ${(s.:.)LSCOLORS}

# colorize plugin
export ZSH_COLORIZE_TOOL=pygmentize
export ZSH_COLORIZE_STYLE="dracula"
alias less="cless"

# configure z (jump)
ZSHZ_NO_RESOLVE_SYMLINKS=1

# save an unreasonably large amount of zsh history
export HISTSIZE=999999999
export SAVEHIST=$HISTSIZE
setopt hist_ignore_all_dups

# iterm2 shell integration
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# fzf key bindings and fuzzy completion
source <(fzf --zsh)

# change title of diff2html page
alias prettydiff='diff2html -t "diff2html"'

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# mise
eval "$(mise activate zsh)"

# jujutsu
source <(COMPLETE=zsh jj)

# misc
alias clpbcopy='tr -d "\n" | pbcopy'
alias hg='history 0 | grep'
alias kill-dock='killall Dock'
alias rand-uuid='uv run python -c "import uuid; print(uuid.uuid4())"'
