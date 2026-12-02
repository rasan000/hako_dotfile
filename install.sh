#!/bin/bash
# OS を判定して対応するインストールスクリプトを実行する
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

case "$(uname -s)" in
    Darwin) bash "$DOTFILES_DIR/install/mac.sh" ;;
    Linux)  bash "$DOTFILES_DIR/install/linux.sh" ;;
    *)      echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

bash "$DOTFILES_DIR/install/common.sh"
