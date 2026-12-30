#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# increase history of used commands
HISTSIZE=10000
HISTFILESIZE=20000

# using vi instead of emacs
set -o vi
export EDITOR=vi
export VISUAL=vim


export DEBUGINFOD_URLS="https://debuginfod.archlinux.org"


# default coloring
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# dafault coloring and case-insensitive for rg
alias rg='rg --color=auto --ignore-case'

# fbpdf for reading pdf without X server
alias fb='fbpdf'


PS1='[\u \W]\$ '

# using z and zi as alias for zoxide query (interactive)
eval "$(zoxide init bash)"
# force using z
alias cd='echo "Nope, use z" && false'


### GIT


### GITHUB_CLI
# use 4-bit color palette
gh config set accessible_colors enabled

# display issue and pull request with RGB colors
gh config set color_labels enabled


# bind F12 to capture the screenshot
bind -x '"\e[24~":"fbgrab ~/Screenshot/$(date +%H:%M:%S__%d-%m-%Y).png 2>/dev/null"'
