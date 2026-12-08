#
# ~/.bashrc
#

eval "$(starship init bash)"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# OpenCode/OpenTUI cannot reliably detect Kitty notifications through tmux.
if [[ -n ${KITTY_WINDOW_ID:-} && -z ${OPENTUI_NOTIFICATION_PROTOCOL:-} ]]; then
    export OPENTUI_NOTIFICATION_PROTOCOL=osc99
fi

# alias ls='ls -lah --color=auto'
alias gs='git status'
alias grep='grep --color=auto'

alias aisa='TERM=xterm-256color ssh xdostal@aisa.fi.muni.cz'

PS1='[\u@\h \W]\$ '
# PS1=`\[\e[1;32m\]\u@\h \[\e[1;34m\]\w \$\[\e[0m\] '
export LS_COLORS="di=1;34:ln=1;36:so=1;35:pi=1;33:ex=1;32"
export CLICOLOR=1
# set -o vi

source /usr/share/nvm/init-nvm.sh

[ -f "/home/daniel/.ghcup/env" ] && . "/home/daniel/.ghcup/env" # ghcup-env


export PATH="$HOME/.local/scripts:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"
