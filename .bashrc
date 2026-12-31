#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias grep='grep --color=auto'
PS1='\e[36m[\w]\$\e[0m '

# Add your own exports, aliases, and functions here.
alias vector='~/xCraft/AppImages/vectorcraft-0.24.1-linux-x86_64.AppImage & disown & exit'
alias photo='~/xCraft/AppImages/photocraft-0.23.1-linux-x86_64.AppImage & disown & exit'
alias light='~/xCraft/AppImages/lightcraft-0.21.1-linux-x86_64.AppImage & disown & exit'
alias design='~/xCraft/AppImages/designcraft-0.20.1-linux-x86_64.AppImage & disown & exit'
alias film='~/xCraft/AppImages/filmcraft-0.20.1-linux-x86_64.AppImage & disown & exit'
alias cad='~/xCraft/AppImages/cadcraft-0.20.1-linux-x86_64.AppImage & disown & exit'
alias effect='~/xCraft/AppImages/effectcraft-0.24.1-linux-x86_64.AppImage & disown & exit'
alias material='~/xCraft/AppImages/materialcraft-0.4.1-linux-x86_64.AppImage &disown & exit'
alias pdf='~/xCraft/AppImages/pdfcraft-0.22.0-linux-x86_64.AppImage disown & exit'
alias sound='~/xCraft/AppImages/soundcraft-0.20.1-linux-x86_64.AppImage &disown & exit'
alias texture='~/xCraft/AppImages/texturecraft-0.6.1-linux-x86_64.AppImage & disown & exit'
alias startvm='~/start-vm-manager.sh'
alias ll='eza -la'
alias ls='eza'
alias flac2mp3='for f in *.flac; do ffmpeg -i "$f" -c:a libmp3lame -b:a 320k "${f%}.mp3"; done'
alias lsend='~/AppImages/LocalSend-1.19.1-linux-x86-64.AppImage & disown & exit'
alias ppp='powerprofilesctl set performance'
alias ppb='powerprofilesctl set balanced'
alias pps='powerprofilesctl set power-saver'
alias blue='bluetoothctl power on & bluetui'

fastfetch

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

eval "$(zoxide init bash)"
eval "$(fzf --bash)"
