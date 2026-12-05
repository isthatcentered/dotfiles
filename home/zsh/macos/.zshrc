if [[ -f "/opt/homebrew/bin/brew" ]] then
  # If you're using macOS, you'll want this enabled
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
# zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias codex='codex --sandbox danger-full-access'
alias sol='codex --model gpt-5.6-sol --config model_reasoning_effort=high'
alias webcodex="codex \
    -c 'mcp_servers.chrome-devtools.command=\"npx\"' \
    -c 'mcp_servers.chrome-devtools.args=[\"-y\", \"chrome-devtools-mcp@latest\"]' \
    -c 'mcp_servers.chrome-devtools.enabled=true'"
alias claude='claude --dangerously-skip-permissions'
alias agy='agy --dangerously-skip-permissions'
alias ls='ls --color'
alias vim='nvim'
alias c='clear'
alias nah='git reset --hard'
alias status='git status'
alias compose='docker compose'
alias gpom='git pull origin master'
alias gs='git stash'
alias gsp='git stash pop'
alias gpf='git push -f'
alias gcm='git checkout master'
alias ralph='/Users/edouardpenin/Test/ralph/afk-ralph.sh'


# Shell integrations
eval "$(fzf --zsh)"
# eval "$(zoxide init --cmd cd zsh)"

#############################################################################




# Functions
function point {
  git add .
  git commit
}

function cleanup {
  if command -v npm >/dev/null 2>&1; then
    npm cache clean --force
  fi

  if command -v pnpm >/dev/null 2>&1; then
    pnpm store prune
  fi

  if command -v yarn >/dev/null 2>&1; then
    yarn cache clean --all || yarn cache clean
  fi

  if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
    docker container prune --force
    docker image prune --all --force
  fi
}

function dbToken {
  az account get-access-token --resource https://ossrdbms-aad.database.windows.net  --tenant 8ca5b849-53e1-48cf-89fb-0103886af200 | jq '.accessToken' -r | pbcopy
  echo 'Token copied to clipboard'
}

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:/Users/edouardpenin/.dotnet/tools:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Keybindings go after oh-my-zsh, whose key-bindings lib resets to emacs mode.
bindkey -v
export KEYTIMEOUT=1  # switch to normal mode on Esc without the default 0.4s delay

# Press v in normal mode to edit the current command in $EDITOR.
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd 'v' edit-command-line

bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
export EDITOR=nvim

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# pnpm
export PNPM_HOME="/Users/edouardpenin/Library/pnpm"
export PATH="$PNPM_HOME:$PATH"
# pnpm end
export PATH="/Users/edouardpenin/.config/herd-lite/bin:$PATH"
export PHP_INI_SCAN_DIR="/Users/edouardpenin/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"
export PATH="/Users/edouardpenin/Test/lua/bin:/Users/edouardpenin/Test/mybin:/Users/edouardpenin/Test:$HOME/Library/Python/3.9/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"







# bun completions
[ -s "/Users/edouardpenin/.bun/_bun" ] && source "/Users/edouardpenin/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Auto-select default Node
nvm use --silent default >/dev/null 2>&1
export PATH=$PATH:$HOME/go/bin

# Load and unload per-project environments from .envrc files.
eval "$(direnv hook zsh)"

# Scaleway CLI autocomplete initialization.
eval "$(scw autocomplete script shell=zsh)"

eval "$(atuin init zsh)"

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# Keep the CLI matching the Rex server ahead of Nix and other PATH entries.
if [[ -n "$REX_BIN_DIR" ]]; then
  export PATH="$REX_BIN_DIR:$PATH"
fi

# Nudge until today's recall review is logged (see the recall skill)
zmodload -F zsh/stat b:zstat
if [[ -d ~/Test/learnings && "$(zstat -F %F +mtime ~/Test/learnings/reviews.md 2>/dev/null)" != "$(date +%F)" ]]; then
  print -P "%F{yellow}Recall due:%f run /recall in claude"
fi
