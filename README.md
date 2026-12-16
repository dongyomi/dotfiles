# Dotfiles

A personal dotfiles repository for managing my development environment, tools, and configurations.

## Components

### Packages

List of packages to install.

- apt
  - build-essential
  - procps
  - curl
  - file
  - git
  - unzip
  - postgresql

- curl
  - homebrew
  - kitty
  - starship
  - google-chrome
  - d2coding nerd font

- brew
  - neovim
  - go
  - rust
  - gopls
  - lua-language-server
  - pyright
  - taplo
  - ruff
  - stylua
  - uv
  - htop
  - tree
  - ripgrep
  - tree-sitter-cli

### Configs

List of configurations to symlink.

- bash
- kitty
- starship
- neovim

## Setup

### Automated Setup

```
chmod +x setup.sh && ./setup.sh
```

### Manual Setup

1. vimium

   Install the vimium plugin from the chrome web store.

2. telescope.nvim

   Build the dependency plugin to enable fast fuzzy finding.

```
make -C ~/.local/share/nvim/site/pack/core/opt/telescope-fzf-native.nvim/
```

3. markdown-preview.nvim

   Run the following command **in nvim** to complete the plugin installation.

```
:call mkdp#util#install()
```

## Theme

- gruvbox-material-dark-hard
