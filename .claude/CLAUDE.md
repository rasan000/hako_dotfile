# dotfile

Linux/WSL2 と macOS 向けの個人dotfileリポジトリ。OS 差分はブランチではなくファイル単位で分ける。zsh・neovim・bash・miseなどの設定をシンボリックリンクで管理する。

## 構成

```
.
├── nvim/          → ~/.config/nvim
├── zsh/           → ~/.zshrc, ~/.p10k.zsh
│   └── os/        # OS 別設定（darwin.zsh / linux.zsh）。.zshrc が $OSTYPE で読み分ける
├── bash/          → ~/.bashrc, ~/.bash_aliases
├── mise/          → ~/.config/mise
├── git/           # common.gitconfig: 全マシン共通の git 設定（~/.gitconfig から include）
├── karabiner/     → ~/.config/karabiner（macOS のみ。ディレクトリごとリンクする）
├── wezterm/       → ~/.config/wezterm（macOS のみ。WSL では Windows 側の WezTerm が設定を読むためリンクしない）
├── install.sh     # uname で install/mac.sh か install/linux.sh を選び、最後に install/common.sh
├── install/       # linux.sh (apt) / mac.sh (Homebrew) / common.sh (oh-my-zsh, mise 等)
├── Brewfile       # macOS のパッケージ一覧
└── Makefile       # シンボリックリンク作成・削除
```

## コマンド

```bash
make install    # install.sh実行 + シンボリックリンク作成 + mise install
make uninstall  # シンボリックリンク削除のみ（パッケージはアンインストールしない）
make link       # シンボリックリンク作成のみ
```

## 注意

- `make install` は冪等。既にインストール済みのものはスキップする。
- `git/common.gitconfig` はシンボリックリンクではなく `~/.gitconfig` から `[include]` で取り込む形式。名前・メール・SSH 鍵などマシン固有の設定は `~/.gitconfig` 側に書き、リポジトリには入れない。
- マシン固有の zsh 設定は `~/.zshrc.local` に書く（リポジトリには入れない）。`.zshrc` の最後で読み込むので、共通設定を上書きできる。
- `make uninstall` はシンボリックリンクを削除するだけで、パッケージはそのまま残る。実ファイルには触らない。
- `make link` は既存の実ファイルを `<name>.bak` に退避してからリンクを張る。
- リンク対象を増やすときは Makefile の `LINKS` に追加する。
- OS 固有の設定は `zsh/os/*.zsh` や `install/*.sh` に置き、共通ファイルに `if` を散らさない。
- Karabiner はファイル単体ではなくディレクトリをリンクする（公式推奨。ファイル単体だと変更検知されない）。`automatic_backups/` は .gitignore 済み。
