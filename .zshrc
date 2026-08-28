# Created by newuser for 5.9
# === PLUGINS ===
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# === HISTORIAL ===
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

# === AUTOCOMPLETADO ===
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# === ALIAS ===
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'

# === KEYBINDINGS ===
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

# === COLORES SILVER WOLF ===
# Azul   -> \e[34m  / %F{39}
# Cian   -> \e[36m  / %F{81}
# Verde  -> \e[32m  / %F{47}
# Morado -> \e[35m  / %F{135}
# Reset  -> \e[0m
export __NV_PRIME_RENDER_OFFLOAD=1
export __VK_LAYER_NV_optimus=NVIDIA_only
export __GLX_VENDOR_LIBRARY_NAME=nvidia
# === ANIMACIONES DE INICIO ===

_sw_loading_bar() {
    local width=30
    local label="INITIALIZING SYSTEM"
    echo ""
    printf "  \e[34m┌──────────────────────────────────┐\e[0m\n"
    printf "  \e[34m│\e[0m  \e[36m%-32s\e[0m\e[34m│\e[0m\n" "$label"
    printf "  \e[34m│\e[0m  "
    for ((i=0; i<=width; i++)); do
        local filled=$(printf '█%.0s' $(seq 1 $i))
        local empty=$(printf '░%.0s' $(seq 1 $((width - i))))
        if   ((i < 10)); then printf "\e[34m"
        elif ((i < 20)); then printf "\e[36m"
        else                   printf "\e[32m"
        fi
        printf "%s" "$filled"
        printf "\e[90m%s\e[0m" "$empty"
        printf "\e[34m  │\e[0m"
        sleep 0.03
        printf "\r  \e[34m│\e[0m  "
    done
    printf "\e[32m%s\e[0m  \e[34m│\e[0m\n" "$(printf '█%.0s' $(seq 1 $width))"
    printf "  \e[34m└──────────────────────────────────┘\e[0m\n"
    echo ""
}

_sw_typewriter() {
    local text="$1"
    local delay=${2:-0.04}
    local colors=(34 34 36 36 32 32 36 36)
    local len=${#text}
    for ((i=0; i<len; i++)); do
        local c=${colors[$((i % 8 + 1))]}
        printf "\e[${c}m%s\e[0m" "${text:$i:1}"
        sleep $delay
    done
    echo ""
}

# === INICIO ===
_sw_loading_bar
_sw_typewriter "  >> WELCOME BACK, $(whoami | tr '[:lower:]' '[:upper:]') <<"
echo ""
fastfetch

# === PROMPT SILVER WOLF ===
autoload -Uz colors && colors
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats ' \e[33m %b\e[0m'
zstyle ':vcs_info:*' enable git

setopt PROMPT_SUBST

PS1='%F{39}┌[\e[0m%F{81}%n%F{39}@%F{135}%m%F{39}]─[\e[0m%F{39}%~%F{39}]${vcs_info_msg_0_}%F{240}─[%F{243}%D{%H:%M}%F{240}]%f
%F{39}└─>%f %F{81}❯%F{135}❯%F{39}❯%f '