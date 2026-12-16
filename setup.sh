#!/usr/bin/env bash

set -euo pipefail

export HOMEBREW_NO_AUTO_UPDATE=1

append_if_missing() {
  local line="$1"
  local file="$2"
  touch "$file"
  grep -qxF "$line" "$file" || echo "$line" >> "$file"
}

sudo -v

# apt install
sudo apt update
sudo apt install -y build-essential procps curl file git unzip postgresql

# curl install
## homebrew
if ! command -v brew >/dev/null 2>&1; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x "/home/linuxbrew/.linuxbrew/bin/brew" ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  append_if_missing 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' "$HOME/.bashrc"
fi

## kitty
if [ ! -x "$HOME/.local/kitty.app/bin/kitty" ]; then
  curl -fsSL https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin launch=n
fi

sudo ln -sfn "$HOME/.local/kitty.app/bin/kitty" "/usr/local/bin/kitty"
sudo ln -sfn "$HOME/.local/kitty.app/bin/kitten" "/usr/local/bin/kitten"

mkdir -p "$HOME/.local/share/applications"
cp "$HOME/.local/kitty.app/share/applications/kitty.desktop" "$HOME/.local/share/applications/"
cp "$HOME/.local/kitty.app/share/applications/kitty-open.desktop" "$HOME/.local/share/applications/"

sed -i "s/^Icon=.*/Icon=org.gnome.Terminal/" "$HOME/.local/share/applications/kitty.desktop"
sed -i "s|Exec=kitty|Exec=$HOME/.local/kitty.app/bin/kitty|g" "$HOME/.local/share/applications/kitty.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications"
fi

## starship
if ! command -v starship >/dev/null 2>&1; then
  curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

append_if_missing 'eval "$(starship init bash)"' "$HOME/.bashrc"

## google-chrome
if ! command -v google-chrome >/dev/null 2>&1; then
  curl -LO https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
  sudo apt install -y "./google-chrome-stable_current_amd64.deb"
  rm "./google-chrome-stable_current_amd64.deb"
fi

## d2coding nerd font
if [ ! -d "$HOME/.local/share/fonts" ] || ! find "$HOME/.local/share/fonts" -iname "*D2Koding*" | grep -q .; then
  mkdir -p "$HOME/.local/share/fonts"
  curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/D2Coding.zip
  unzip -o "./D2Coding.zip" -d "$HOME/.local/share/fonts/"
  rm "./D2Coding.zip"
  fc-cache -fv
fi

# brew install
brew install -y neovim go rust gopls lua-language-server pyright taplo ruff stylua uv htop tree ripgrep tree-sitter-cli

# user config
git config --global user.name "dongyomi"
git config --global user.email "dhti375322@naver.com"
git config --global credential.helper store

SCRIPT_DIR="$(cd -P -- "$(dirname -- "$0")" && pwd)"
CONFIG_DIR="${SCRIPT_DIR}/config"

mkdir -p "$HOME/.config/kitty"
ln -sfn "${CONFIG_DIR}/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
ln -sfn "${CONFIG_DIR}/bash/bash_aliases" "$HOME/.bash_aliases"
ln -sfn "${CONFIG_DIR}/nvim" "$HOME/.config/nvim"
ln -sfn "${CONFIG_DIR}/starship/starship.toml" "$HOME/.config/starship.toml"

mkdir -p "$HOME/Projects"

# complete
kitty --start-as maximized
