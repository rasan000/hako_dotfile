# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# dotfiles の zsh ディレクトリ（OS 別設定・aliases の読み込みに使う）
DOTFILES_DIR="$(dirname "$(readlink -f "$HOME/.zshrc")")"

# OS 別設定（PATH などを先に通すため oh-my-zsh より前に読み込む）
case "$OSTYPE" in
  darwin*) source "$DOTFILES_DIR/os/darwin.zsh" ;;
  linux*)  source "$DOTFILES_DIR/os/linux.zsh" ;;
esac

# Oh My Zsh configuration
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
# Which plugins would you like to load?

plugins=(
  git
  z
  aws
  colored-man-pages
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# OS 別ファイルで ZSH_OS_PLUGINS を定義していれば追加
plugins+=("${ZSH_OS_PLUGINS[@]}")

source $ZSH/oh-my-zsh.sh

# History settings
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt CORRECT

unsetopt HIST_BEEP

# Disable beep sounds
unsetopt BEEP
unsetopt LIST_BEEP


# PATH exports
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/usr/local/bin/" # aws_cli_completer
export PATH="$HOME/.cargo/bin:$PATH"
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Load aliases
[ -f "$DOTFILES_DIR/aliases.zsh" ] && source "$DOTFILES_DIR/aliases.zsh"

# Alternative: Starship prompt (uncomment to use instead of powerlevel10k)
# eval "$(starship init zsh)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# mise
eval "$(~/.local/bin/mise activate zsh)"

# direnv（.envrc のあるディレクトリで環境変数を自動で読み込む）
command -v direnv >/dev/null && eval "$(direnv hook zsh)"

# uv completion
command -v uv >/dev/null && eval "$(uv generate-shell-completion zsh)"

# マシン固有の設定（リポジトリ管理外。最後に読むので上の設定を上書きできる）
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
