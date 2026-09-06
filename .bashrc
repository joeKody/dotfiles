alias l='ls -lah --sort=extension --group-directories-first --color'
alias ls='ls --sort=extension --group-directories-first --color'
alias ll='ls -lh --sort=extension --group-directories-first --color'
alias less='less -R'
alias n='lfcd'
alias cal='LANG=en.US cal'

export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GOPATH="$XDG_DATA_HOME/go"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
export PYTHON_HISTORY=$XDG_STATE_HOME/python_history
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export GRADLE_USER_HOME="$XDG_DATA_HOME/gradle"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export ZDOTDIR=$HOME/.config/zsh

export PATH=$PATH:$HOME/.local/share/go/bin

. "$HOME/.local/share/../bin/env"
[ -f /opt/miniconda3/etc/profile.d/conda.sh ] && source /opt/miniconda3/etc/profile.d/conda.sh

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

LFCD="$HOME/.config/lf/lfcd.sh"                                #  pre-built binary, make sure to use absolute path
if [ -f "$LFCD" ]; then
    source "$LFCD"
fi

# Added by Antigravity CLI installer
export PATH="/home/kajong/.local/bin:$PATH"
