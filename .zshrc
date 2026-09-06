source ~/.bashrc
. "$HOME/.local/share/../bin/env"

# History
export HISTFILE="$HOME/.cache/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000

# Configs
setopt HIST_IGNORE_DUPS
bindkey -e

# Cool
autoload -Uz compinit promptinit
autoload -U colors && colors
PS1='[%F{075}%n%f@%F{blue}%M%f %F{green}%B%C%b%f]$ '
compinit
promptinit
_comp_options+=(globdots)


# Added by Antigravity CLI installer
export PATH="/home/kajong/.local/bin:$PATH"
