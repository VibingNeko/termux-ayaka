export TERMUX_USER_HOME="${TERMUX_USER_HOME:-/data/data/com.termux/files/home}"
export PATH="$TERMUX_USER_HOME/.local/bin:$PATH"
export EDITOR="nano"

[[ -o interactive && -x "$TERMUX_USER_HOME/.local/bin/ayaka-banner" ]] && "$TERMUX_USER_HOME/.local/bin/ayaka-banner"

if (( EUID == 0 )); then
  export PREFIX="/data/data/com.termux/files/usr"
  export PATH="$PREFIX/bin:$TERMUX_USER_HOME/.local/bin:$PATH"
  export HOME="$TERMUX_USER_HOME/.suroot"
  export XDG_CONFIG_HOME="$TERMUX_USER_HOME/.config"
  export XDG_CACHE_HOME="$HOME/.cache"
  export XDG_DATA_HOME="$HOME/.local/share"
  export XDG_STATE_HOME="$HOME/.local/state"
  HISTFILE="$HOME/.zsh_history"
  ZSH_COMPDUMP="$XDG_CACHE_HOME/.zcompdump"
  mkdir -p "$XDG_CACHE_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME"
else
  HISTFILE="$HOME/.zsh_history"
  ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/.zcompdump"
  mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}"
fi

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS SHARE_HISTORY AUTO_CD INTERACTIVE_COMMENTS

autoload -Uz compinit && compinit -i -C -d "$ZSH_COMPDUMP"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

PLUGINS_DIR="$TERMUX_USER_HOME/.local/share/zsh/plugins"
source "$PLUGINS_DIR/powerlevel10k/powerlevel10k.zsh-theme"
source "$PLUGINS_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$PLUGINS_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

eval "$(zoxide init zsh)"

source "$TERMUX_USER_HOME/.config/ayaka/theme.zsh"
source "$TERMUX_USER_HOME/.config/ayaka/aliases.zsh"
source "$TERMUX_USER_HOME/.config/ayaka/easter.zsh"
[[ -f "$TERMUX_USER_HOME/.p10k.zsh" ]] && source "$TERMUX_USER_HOME/.p10k.zsh"
