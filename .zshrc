setopt histignorealldups sharehistory
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history


# Enable vim mode
bindkey -v
export KEYTIMEOUT=1 # Esc timeout = 10ms

LAST_VI_MODE="viins"

# Capture mode when executing command
function zle-line-finish { LAST_VI_MODE=$KEYMAP }
zle -N zle-line-finish

# Restore captured mode on new prompt line
function zle-line-init { zle -K "$LAST_VI_MODE" }
zle -N zle-line-init


zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

###

fpath+=~/.zsh/plugins/pure
autoload -Uz compinit && compinit
autoload -Uz promptinit && promptinit
prompt pure


zstyle ':prompt:pure:path' color white
zstyle ':prompt:pure:git:branch' color 8
zstyle ':prompt:pure:git:dirty' color yellow
zstyle ':prompt:pure:git:action' color yellow
zstyle ':prompt:pure:git:arrow' color cyan
zstyle ':prompt:pure:git:stash' color cyan

zstyle ':prompt:pure:prompt:success' color yellow
zstyle ':prompt:pure:prompt:error' color red
zstyle ':prompt:pure:execution_time' color yellow


source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export EDITOR=nvim

export CGDB_DIR="$HOME/.config/cgdb"

export BUN_INSTALL="$HOME/.bun"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

export GOPATH="$HOME/.cache/go"
export GOBIN="$GOPATH/bin"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$PATH:$GOBIN"
export PATH="/opt/nvim-linux-x86_64/bin:$PATH"

export lazygit() {
    [[ $PWD == $HOME ]] && yadm enter lazygit || lazygit
}

alias lg='lazygit'
alias tmux='tmux attach-session || tmux'
