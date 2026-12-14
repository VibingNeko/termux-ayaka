alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
alias cat='bat --paging=never --style=plain'
alias root='r'
alias sys='ksys'
alias reload='termux-reload-settings && source "$TERMUX_USER_HOME/.zshrc"'

ff() {
  if (( EUID == 0 )); then
    fastfetch --config "$TERMUX_USER_HOME/.config/fastfetch/root.jsonc" "$@"
  else
    fastfetch "$@"
  fi
}

gsync() {
  local msg="${*:-Update Ayaka dotfiles ($(date '+%Y-%m-%d %H:%M'))}"
  (
    cd "$TERMUX_USER_HOME/termux-ayaka" || exit 1
    git add -A
    if git diff --cached --quiet; then
      printf "\033[38;2;147;201;240m❄\033[0m Everything is already up to date.\n"
    else
      git commit -m "$msg" && git push
    fi
  )
}
