# macOS 用パッケージ（install/mac.sh から brew bundle で読み込む）
# Linux 側の install/linux.sh に対応するもの

# build tools
brew "cmake"
brew "wget"
brew "lua"
brew "luarocks"

# editor / cli
brew "neovim"
brew "vim"
brew "tmux"
# rg / fd / lazygit / gh などの単体 CLI は mise/config.toml で管理（Linux と共通）

# languages
brew "rust"
brew "go"
brew "gopls"

# cloud
brew "awscli"

# docker (Docker Desktop の代わりに colima で VM を動かす)
brew "colima"
brew "docker"
brew "docker-compose"
brew "docker-buildx"

# keyboard
# pkg インストーラで sudo が要るので、手動で入れ済みならスキップ（アプリ自身で更新できる）
cask "karabiner-elements" unless File.exist?("/Applications/Karabiner-Elements.app")

# terminal
cask "wezterm" unless File.exist?("/Applications/WezTerm.app")

# font (Powerlevel10k 用)
cask "font-meslo-lg-nerd-font"
