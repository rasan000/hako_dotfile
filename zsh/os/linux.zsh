# Linux / WSL2 専用の設定（.zshrc から読み込まれる）

ZSH_OS_PLUGINS=(command-not-found)

# nvim (AppImage)
export PATH="$PATH:/opt/nvim/"

# fix vscode start failed error
# https://qiita.com/iwaiktos/items/33ab69a42c3a1cc35dfb
fix_wsl2_interop() {
    for i in $(pstree -np -s $$ | grep -o -E '[0-9]+'); do
        if [[ -e "/run/WSL/${i}_interop" ]]; then
            export WSL_INTEROP=/run/WSL/${i}_interop
        fi
    done
}
