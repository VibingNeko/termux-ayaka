alias tea='teahouse'
alias snow='chinju'

# Kamisato Art: Senho — Cryo dash into directories
senho() {
  local dir
  dir=$(fd --type d --hidden --exclude .git . "${1:-.}" 2>/dev/null | fzf --prompt="❄ Senho ▸ " --height=45% --reverse) || return
  cd "$dir" && printf "\033[38;2;147;201;240m✦\033[0m Dashed to \033[38;2;232;180;208m%s\033[0m\n" "${PWD/#$HOME/~}"
}

# Kamisato Art: Soumetsu — Frost sweep clear
soumetsu() {
  printf "\033[38;2;150;224;234m  ❄ ─── Kamisato Art: Soumetsu ─── ❄\033[0m\n"
  sleep 0.25
  clear
  "$TERMUX_USER_HOME/.local/bin/ayaka-banner"
}

# Soft Ayaka typo handler
command_not_found_handler() {
  printf "\033[38;2;229;142;158m✿\033[0m \033[38;2;230;207;163m\"%s\"\033[0m \033[38;2;104;119;150misn't in the Kamisato archives.\033[0m\n" "$1" >&2
  return 127
}
