#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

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
alias ll='ls -la'
alias flac2mp3='for f in *.flac; do ffmpeg -i "$f" -c:a libmp3lame -b:a 320k "${f%}.mp3"; done'

# Make an alias for invoking commands you use constantly
# alias p='python'

fastfetch
