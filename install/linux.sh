#!/bin/bash
# Ubuntu / WSL2 用パッケージインストール
# 共通部分（oh-my-zsh, mise など）は install/common.sh

# Update system
sudo apt update && sudo apt upgrade -y

# Install essential build tools and compilers
sudo apt install -y build-essential gcc g++ clang make cmake git curl wget unzip

# Install Lua and LuaRocks (required for Mason's luacheck)
sudo apt install -y lua5.3 liblua5.3-dev luarocks

# Install clipboard tool
sudo apt install -y wl-clipboard

# Install rust
sudo apt install -y cargo
cargo install tree-sitter-cli

# Install ripgrep
sudo apt install -y ripgrep

# Install fd（Ubuntu ではコマンド名が fdfind なので fd でも呼べるようにする）
sudo apt install -y fd-find
mkdir -p "$HOME/.local/bin"
ln -sf "$(command -v fdfind)" "$HOME/.local/bin/fd"

# Install vim
sudo apt remove -y vim
sudo apt install -y vim-gtk3

# install go
sudo apt install -y golang-go
sudo go install -v golang.org/x/tools/gopls@latest

# Install GitHub CLI（Ubuntu 標準リポジトリの gh は古いので公式リポジトリから入れる）
if ! command -v gh &>/dev/null; then
    sudo mkdir -p -m 755 /etc/apt/keyrings
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null
    sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
    sudo apt update
    sudo apt install -y gh
fi

# Install direnv
sudo apt install -y direnv

# Install aws tools
sudo apt install -y awscli

# Install lazygit
sudo apt install -y lazygit

# Install docker
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update
sudo apt -y install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Install k8s tools

# Install zsh and set as default shell
sudo apt install -y zsh
chsh -s "$(which zsh)"

# install nvim from appimage
if ! command -v nvim &>/dev/null; then
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
    chmod u+x nvim-linux-x86_64.appimage
    sudo mkdir -p /opt/nvim
    sudo mv nvim-linux-x86_64.appimage /opt/nvim/nvim
fi
