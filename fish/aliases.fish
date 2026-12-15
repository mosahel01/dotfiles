# ==================================================
# SYSTEM AND PACKAGE MANAGEMENT
# ==================================================

alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias search='pacman -Ss'
alias remove='sudo pacman -Rns'

alias list_systemctl='systemctl list-unit-files --state=enabled'

alias mirror='sudo reflector --protocol https --latest 20 --sort rate --save /etc/pacman.d/mirrorlist'

alias jc='journalctl -xe'

alias nvim-configs='env NVIM_APPNAME=nvim_configs nvim'
alias mosahil='env NVIM_APPNAME=mosahil nvim'

alias download='curl -L -J -O'


# ==================================================
# KDE PLASMA APPEARANCE
# ==================================================

alias dark='plasma-apply-colorscheme BreezeDark'
alias light='plasma-apply-colorscheme BreezeLight'


# ==================================================
# WINDOW MANAGER
# ==================================================

alias hyprland='start-hyprland'


# ==================================================
# NAVIGATION
# ==================================================

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'


# ==================================================
# FILE LISTING (EZA)
# ==================================================

alias ls='eza --icons=always'
alias l='eza -l --group-directories-first --icons=always'
alias la='eza -la --icons=always'
alias lsa='eza -a --icons=always'
alias lt='eza -a --icons=always --tree --level=2'


# ==================================================
# BASIC FILE OPERATIONS
# ==================================================

alias cp='command cp -i'
alias mv='command mv -i'
alias rm='command rm -i'
alias mkdir='command mkdir -pv'

alias grep='command grep --color=auto'

alias decompress='tar -xzf'


# ==================================================
# TMUX
# ==================================================

alias ts='tmux ls'
alias tn='tmux new -s'
alias ta='tmux attach'
alias tt='tmux attach -t'
alias tk='tmux kill-session -t'


# ==================================================
# SHELL UTILITIES
# ==================================================

alias c='clear'
alias e='exit'

alias copypath='pwd | wl-copy'

alias speed='curl -s https://raw.githubusercontent.com/sivel/speedtest-cli/master/speedtest.py | python'


# ==================================================
# MEDIA (YT-DLP)
# ==================================================

alias yt-audio-high='yt-dlp -f "bestaudio[ext=m4a]"'

alias yt-video-high='yt-dlp -f "bestvideo[height<=1080]+bestaudio/best[height<=1080]"'

alias yt-video-low='yt-dlp -f "worstvideo+bestaudio"'

alias yt-playlist='yt-dlp -f "bestvideo+bestaudio"'


# ==================================================
# XORG SPECIFICS
# ==================================================

alias caps='xset r rate 200 50; setxkbmap -option caps:swapescape'

