#
# ~/.zshrc
#

# ── History ──────────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS      # don't store duplicate lines
setopt HIST_IGNORE_SPACE     # ignore commands starting with space
setopt SHARE_HISTORY         # share history across sessions
setopt APPEND_HISTORY        # append instead of overwrite

# ── Completion ───────────────────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                          # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'        # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"     # colored completions
zstyle ':completion:*' special-dirs true                    # complete . and ..
zstyle ':completion:*' squeeze-slashes true

# ── Key bindings ─────────────────────────────────────────
bindkey -e                                                  # emacs mode
bindkey '^[[A' history-search-backward                      # ↑ search history
bindkey '^[[B' history-search-forward                       # ↓ search history
bindkey '^[[H' beginning-of-line                            # Home
bindkey '^[[F' end-of-line                                  # End
bindkey '^[[3~' delete-char                                 # Delete

# ── Prompt (starship) ────────────────────────────────────
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# ── Aliases ──────────────────────────────────────────────
alias grep='grep --color=auto'
alias ls='eza --icons --group-directories-first'
alias ll='eza --icons --group-directories-first -lah --git'
alias la='eza --icons --group-directories-first -a'
alias lt='eza --icons --group-directories-first --tree --level=2'
alias cat='bat --style=plain --paging=never'
alias catn='bat --paging=never'
alias catp='bat'

alias ssh='kitten ssh'
alias clip='wl-copy'

alias audio-tv='pactl set-card-profile alsa_card.pci-0000_01_00.1 output:hdmi-stereo-extra2 && pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo-extra2 && echo "Audio → Philips TV"'
alias audio-monitor='pactl set-card-profile alsa_card.pci-0000_01_00.1 output:hdmi-stereo && pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo && echo "Audio → VG249Q3A"'
alias audio-hyperx='pactl set-default-sink alsa_output.usb-HP__Inc_HyperX_QuadCast_4111-00.iec958-stereo && echo "Audio → HyperX QuadCast"'

alias hotkeys='echo "
  Polonium / KWin Shortcuts
  ─────────────────────────────────────
  Focus
    Meta + ←/→/↑/↓        Focus Left/Right/Above/Below

  Move Window (within screen)
    Meta+Shift + ←/→/↑/↓  Insert Left/Right/Above/Below
    Meta+Shift + H/J/K/L   Insert Left/Below/Above/Right
                           (also controls split direction in BTree)

  Resize
    Meta+Ctrl + H/J/K/L   Resize Left/Below/Above/Right

  Workspaces
    Meta + 1/2/3/4         Switch to Desktop 1-4
    Meta+Shift + 1/2/3/4   Move Window to Desktop 1-4

  Screens
    Meta+Alt + ←/→         Switch to Prev/Next Screen
    Meta+Alt+Shift + ←/→   Move Window to Prev/Next Screen

  Tiling
    Meta+Shift+Space       Retile Window
    Meta+|                 Cycle Tiling Engine
    Meta+\\\\               Open Polonium Settings
    Meta+T                 Toggle Tiles Editor

  Windows
    Meta+F                 Maximize
    Meta+Shift+Q           Close Window
    Meta+Tab               Walk Through Windows
    Meta+W                 Toggle Overview

  Shell Aliases
  ─────────────────────────────────────
  ls                       eza with icons
  ll                       long list with git status
  la                       show hidden files
  lt                       tree view (2 levels)
  cat                      bat (syntax highlight, no pager)
  catn                     bat with line numbers
  catp                     bat with pager
  z <query>                zoxide jump to best match
  zi                       zoxide interactive picker
  audio-tv                 switch audio to Philips TV
  audio-monitor            switch audio to VG249Q3A
  audio-hyperx             switch audio to HyperX QuadCast
"'

# ── Environment ──────────────────────────────────────────
export PATH="$HOME/.local/bin:$PATH"
export CLOUDSDK_PYTHON=/usr/bin/python3.13

# ── NVM ──────────────────────────────────────────────────
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ── Plugins (install via: sudo pacman -S zsh-autosuggestions zsh-syntax-highlighting zsh-completions) ──
[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ] && \
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && \
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# bun completions
[ -s "/home/xfaraday/.bun/_bun" ] && source "/home/xfaraday/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
