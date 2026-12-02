# completion dirs must be in fpath prior to running compinit
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
compinit

# enable menu select tab completion
zstyle ':completion:*' menu select

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
HIST_STAMPS="yyyy-mm-dd"

# use cherry-picked bits of oh-my-zsh
source "$HOME/.omzconfig.zsh"

# initialize starship.rs
eval "$(starship init zsh)"

# zsh autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
