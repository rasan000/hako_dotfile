# Enable completion for aliases
compdef g=git
compdef t=tmux

## ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# grep aliases with color support
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# git aliases (see also git/common.gitconfig)
alias g='git'
alias lg='lazygit'

# docker aliases
alias d='docker'
alias dc='docker compose'
alias de='docker exec -it'
alias dcu='docker compose up -d'
alias ddown='docker down'
alias dp='docker ps'

# kubectl aliases
alias k='kubectl'
alias ke='kubectl exec -it'
alias kgp='kubectl get pod'
alias kdp='kubectl describe pod'
alias kvs='kubectl view-secret -a'

# tmux aliases
alias t='tmux'
alias tkp='tmux kill-pane -a'
alias tki='tmux kill-server'
# IDE 風レイアウト（左 70% / 右 30% を上下 2 分割）。tmux の中なら tmux、そうでなければ WezTerm のペインで作る
ide() {
    if [ -z "$TMUX" ] && [ -n "$WEZTERM_PANE" ]; then
        local right
        wezterm cli set-tab-title "IDE"
        right=$(wezterm cli split-pane --right --percent 30)
        wezterm cli split-pane --pane-id "$right" --bottom --percent 50 >/dev/null
        wezterm cli activate-pane --pane-id "$WEZTERM_PANE"
        return
    fi
    tmux rename-window "IDE"
    tmux split-window -h -p 30    # 右列(30%)を作成
    tmux select-pane -L           # 左列に戻る
    # tmux split-window -v -p 30    # 左列を上下分割(下30%)
    tmux select-pane -R           # 右列(上)に移動
    tmux split-window -v -p 50    # 右列を上下分割(50/50)
    tmux select-pane -U           # 右列の上に移動
    tmux select-pane -L           # 左上（最大ペイン）に移動
}

# terraform aliases
alias tf='terraform'
