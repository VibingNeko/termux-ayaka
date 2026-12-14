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

# Bat Soft Ayaka Theme
export BAT_THEME="Ayaka-Twilight"

# Eza Soft Cryo / Sakura / Gold Palette
export EZA_COLORS="di=1;38;2;147;201;240:ln=38;2;232;180;208:ex=1;38;2;152;216;193:fi=38;2;220;230;244:pi=38;2;230;207;163:so=38;2;232;180;208:bd=38;2;230;207;163:cd=38;2;230;207;163:or=38;2;229;142;158:ur=38;2;230;207;163:uw=38;2;229;142;158:ux=38;2;152;216;193:gr=38;2;104;119;150:gw=38;2;104;119;150:gx=38;2;104;119;150:tr=38;2;104;119;150:tw=38;2;104;119;150:tx=38;2;104;119;150:sn=38;2;150;224;234:sb=38;2;104;119;150:da=38;2;104;119;150:uu=38;2;232;180;208:gu=38;2;147;201;240:ga=38;2;152;216;193:gm=38;2;230;207;163:gd=38;2;229;142;158:*.sh=38;2;150;224;234:*.zsh=38;2;150;224;234:*.json=38;2;230;207;163:*.jsonc=38;2;230;207;163:*.md=38;2;176;217;247"

# FZF Soft Ayaka Palette
export FZF_DEFAULT_OPTS=" \
  --color=bg+:#202738,bg:#161B26,spinner:#93C9F0,hl:#E8B4D0 \
  --color=fg:#C5D3E8,header:#E8B4D0,info:#E6CFA3,pointer:#93C9F0 \
  --color=marker:#98D8C1,fg+:#EEF4FC,prompt:#93C9F0,hl+:#F2CAE0 \
  --border=rounded --border-label=' ❄ Kamisato ' --prompt='❄ ' --pointer='▸'"
