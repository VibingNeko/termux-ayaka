alias tea='teahouse'
alias snow='chinju'

senho() {
  local dir
  dir=$(fd --type d --hidden --exclude .git . "${1:-.}" 2>/dev/null | fzf --prompt="❄ Senho ▸ " --height=45% --reverse) || return
  cd "$dir" && printf "\033[38;2;147;201;240m✦\033[0m Dashed to \033[38;2;232;180;208m%s\033[0m\n" "${PWD/#$HOME/~}"
}

soumetsu() {
  printf "\033[38;2;150;224;234m  ❄ ─── Kamisato Art: Soumetsu ─── ❄\033[0m\n"
  sleep 0.25
  clear
  "$TERMUX_USER_HOME/.local/bin/ayaka-banner"
}

_ayaka_pick_cmd() {
  local entries choice cmd
  entries=$(cat <<'LIST'
chinju          │ Snow & sakura forest screensaver
tea             │ Take a break at Komore Teahouse
senho           │ Cryo dash — fuzzy jump to folder
soumetsu        │ Frost-sweep clear screen + banner
ksys            │ Rooted battery, kernel & module telemetry
ksys adb on     │ Enable wireless ADB on port 5555
ksys adb off    │ Disable wireless ADB
kshare on       │ Start SMB storage share (smb://root@kamisato/estate)
kshare off      │ Stop SMB storage share
ff              │ Soft Ayaka (or root) system info
r               │ Enter rooted session (full theme & pkgs)
tmux new -As ayaka │ Start or attach Ayaka tmux session
gsync           │ Commit & push ~/termux-ayaka to GitHub
reload          │ Reload Termux & Zsh settings
ayaka           │ Print full command guide
LIST
)
  choice=$(printf "%s\n" "$entries" | fzf --prompt="✦ Kamisato ▸ " --height=55% --reverse) || return 1
  cmd="${choice%%│*}"
  printf "%s" "${cmd%"${cmd##*[![:space:]]}"}"
}

menu() {
  local cmd
  cmd=$(_ayaka_pick_cmd) || return
  print -s "$cmd"
  eval "$cmd"
}

_ayaka_menu_widget() {
  local cmd
  cmd=$(_ayaka_pick_cmd) || { zle reset-prompt; return; }
  BUFFER="$cmd"
  zle accept-line
}
zle -N _ayaka_menu_widget
bindkey '\em' _ayaka_menu_widget

command_not_found_handler() {
  printf "\033[38;2;229;142;158m✿\033[0m \033[38;2;230;207;163m\"%s\"\033[0m \033[38;2;104;119;150misn't in the Kamisato archives.\033[0m\n" "$1" >&2
  return 127
}
