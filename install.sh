#!/bin/bash

# dotfiles インストールスクリプト
# 使い方: ./install.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "dotfiles をインストールします..."
echo "dotfiles ディレクトリ: $DOTFILES_DIR"

# .config/nvim
echo ""
echo "==> Neovim の設定をリンクします..."
mkdir -p ~/.config
if [ -e ~/.config/nvim ]; then
    if [ -L ~/.config/nvim ]; then
        echo "    既存のシンボリックリンクを削除します"
        rm ~/.config/nvim
    else
        echo "    既存の設定をバックアップします -> ~/.config/nvim.backup"
        mv ~/.config/nvim ~/.config/nvim.backup
    fi
fi
ln -s "$DOTFILES_DIR/.config/nvim" ~/.config/nvim
echo "    完了: ~/.config/nvim"

echo ""
echo "インストールが完了しました!"
