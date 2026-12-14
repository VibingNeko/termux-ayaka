# Autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#687796"

# Syntax highlighting (Soft Cryo & Sakura)
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#93C9F0'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#96E0EA'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#98D8C1'
ZSH_HIGHLIGHT_STYLES[function]='fg=#B0D9F7'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#E58E9E'
ZSH_HIGHLIGHT_STYLES[path]='fg=#E8B4D0,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#E6CFA3'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#E6CFA3'

# FZF Soft Ayaka Palette
export FZF_DEFAULT_OPTS=" \
  --color=bg+:#202738,bg:#161B26,spinner:#93C9F0,hl:#E8B4D0 \
  --color=fg:#C5D3E8,header:#E8B4D0,info:#E6CFA3,pointer:#93C9F0 \
  --color=marker:#98D8C1,fg+:#EEF4FC,prompt:#93C9F0,hl+:#F2CAE0 \
  --border=rounded --border-label='  Kamisato ' --prompt=' ' --pointer='▸'"
