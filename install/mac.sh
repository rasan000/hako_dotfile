#!/bin/bash
# macOS 用パッケージインストール（Homebrew）
# 共通部分（oh-my-zsh, mise など）は install/common.sh

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# Xcode Command Line Tools (git, make, clang)
if ! xcode-select -p &>/dev/null; then
    xcode-select --install
    echo "Command Line Tools のインストール完了後、もう一度 make install を実行してください"
    exit 1
fi

# Homebrew
if ! command -v brew &>/dev/null && [ ! -x /opt/homebrew/bin/brew ]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"

# Brewfile のパッケージをまとめてインストール（インストール済みはスキップ）
brew bundle --file="$DOTFILES_DIR/Brewfile"
