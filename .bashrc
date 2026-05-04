#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="$HOME/.local/bin:$PATH"
export CLOUDSDK_PYTHON=/usr/bin/python3.13

alias audio-tv='pactl set-card-profile alsa_card.pci-0000_01_00.1 output:hdmi-stereo-extra2 && pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo-extra2 && echo "Audio → Philips TV"'
alias audio-monitor='pactl set-card-profile alsa_card.pci-0000_01_00.1 output:hdmi-stereo && pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo && echo "Audio → VG249Q3A"'
alias audio-hyperx='pactl set-default-sink alsa_output.usb-HP__Inc_HyperX_QuadCast_4111-00.analog-stereo && echo "Audio → HyperX QuadCast"'
. "$HOME/.cargo/env"
