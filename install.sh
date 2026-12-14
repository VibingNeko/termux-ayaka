#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGINS_DIR="$HOME/.local/share/zsh/plugins"
FONT_PATH="$DOTFILES_DIR/termux/.termux/font.ttf"
NF_TMP="${TMPDIR:-$PREFIX/tmp}/nf-install"

echo "==> Updating Termux packages..."
pkg update -y
DEBIAN_FRONTEND=noninteractive apt-get upgrade -y -o Dpkg::Options::="--force-confold"

echo "==> Installing packages from manifest..."
mapfile -t PKGS < <(grep -v '^[[:space:]]*$' "$DOTFILES_DIR/packages.txt")
DEBIAN_FRONTEND=noninteractive apt-get install -y -o Dpkg::Options::="--force-confold" "${PKGS[@]}"

echo "==> Fetching JetBrainsMono Nerd Font..."
if [ ! -s "$FONT_PATH" ]; then
  rm -rf "$NF_TMP"
  mkdir -p "$(dirname "$FONT_PATH")" "$NF_TMP"
  curl -fL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" \
    -o "$NF_TMP/jbmono.tar.xz"
  tar -xf "$NF_TMP/jbmono.tar.xz" -C "$NF_TMP"
  FONT_FILE="$(find "$NF_TMP" -type f -name 'JetBrainsMonoNerdFont-Regular.ttf' -print -quit)"
  [ -n "$FONT_FILE" ] || FONT_FILE="$(find "$NF_TMP" -type f -name '*Regular.ttf' -print -quit)"
  mv "$FONT_FILE" "$FONT_PATH"
  rm -rf "$NF_TMP"
fi

echo "==> Cloning lightweight Zsh plugins & Powerlevel10k..."
mkdir -p "$PLUGINS_DIR"
clone_if_missing() {
  local repo="$1" dest="$2"
  [ -d "$dest" ] || git clone --depth=1 "$repo" "$dest"
}
clone_if_missing https://github.com/romkatv/powerlevel10k.git "$PLUGINS_DIR/powerlevel10k"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions.git "$PLUGINS_DIR/zsh-autosuggestions"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting.git "$PLUGINS_DIR/zsh-syntax-highlighting"

echo "==> Ensuring scripts are executable..."
chmod +x "$DOTFILES_DIR/bin/.local/bin/"* "$DOTFILES_DIR/shortcuts/.shortcuts/"*

echo "==> Backing up conflicting default files..."
mkdir -p "$HOME/.termux" "$HOME/.config" "$HOME/.local/bin" "$HOME/.shortcuts"
for f in \
  "$HOME/.termux/colors.properties" \
  "$HOME/.termux/termux.properties" \
  "$HOME/.termux/font.ttf" \
  "$HOME/.zshrc" \
  "$HOME/.p10k.zsh" \
  "$HOME/.hushlogin" \
  "$HOME/.tmux.conf" \
  "$HOME/.config/fastfetch/config.jsonc" \
  "$HOME/.config/fastfetch/root.jsonc"; do
  [ -f "$f" ] && [ ! -L "$f" ] && mv "$f" "${f}.bak"
done

echo "==> Stowing modules..."
cd "$DOTFILES_DIR"
stow -v --restow -t "$HOME" termux zsh fastfetch bin bat tmux shortcuts smb

echo "==> Building Bat Ayaka theme cache..."
bat cache --build >/dev/null

echo "==> Bridging rooted session (~/.suroot)..."
mkdir -p "$HOME/.suroot/.cache"
cat > "$HOME/.suroot/.zshenv" <<'ROOTEOF'
export TERMUX_USER_HOME="/data/data/com.termux/files/home"
export PREFIX="/data/data/com.termux/files/usr"
export ZDOTDIR="$TERMUX_USER_HOME"
export XDG_CONFIG_HOME="$TERMUX_USER_HOME/.config"
export TMPDIR="$PREFIX/tmp"
export TERMINFO="$PREFIX/share/terminfo"
export PATH="$PREFIX/bin:$TERMUX_USER_HOME/.local/bin:$PATH"
ROOTEOF
ln -sf "$HOME/.zshrc" "$HOME/.suroot/.zshrc"
ln -sf "$HOME/.p10k.zsh" "$HOME/.suroot/.p10k.zsh"
ln -sf "$HOME/.tmux.conf" "$HOME/.suroot/.tmux.conf"
ln -sfn "$HOME/.cache/bat" "$HOME/.suroot/.cache/bat"

echo "==> Setting Zsh as default shell & reloading Termux..."
chsh -s zsh
termux-reload-settings

echo "==> Done!"
