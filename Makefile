# Dotfiles installation Makefile
# Variables
DOTFILES_DIR := $(shell pwd)
HOME_DIR := $(HOME)
UNAME_S := $(shell uname -s)

# dotfiles 内のパス:リンク先 の組
LINKS := \
	mise:.config/mise \
	.vimrc:.vimrc \
	.tmux.conf:.tmux.conf \
	zsh/.zshrc:.zshrc \
	zsh/.p10k.zsh:.p10k.zsh \
	bash/.bashrc:.bashrc \
	bash/.bash_aliases:.bash_aliases

# macOS 専用のリンク
ifeq ($(UNAME_S),Darwin)
LINKS += karabiner:.config/karabiner
LINKS += wezterm:.config/wezterm
endif

.PHONY: install uninstall link gitconfig windows

install:
	# install packages (OS 判定は install.sh 側)
	@bash install.sh
	@$(MAKE) --no-print-directory link
	@$(MAKE) --no-print-directory gitconfig
	# mise install
	@cd ~ && ~/.local/bin/mise install
	@echo "Install and Symlinks created!"

# ~/.gitconfig から git/common.gitconfig を include する（旧 .gitconfig の参照は置き換える）
gitconfig:
	@new="$(DOTFILES_DIR)/git/common.gitconfig"; old="$(DOTFILES_DIR)/.gitconfig"; \
	if git config --global --get-all include.path | grep -qxF "$$new"; then \
		git config --global --fixed-value --unset-all include.path "$$old" || true; \
		echo "common.gitconfig already included"; \
	else \
		git config --global --fixed-value --replace-all include.path "$$new" "$$old"; \
		echo "Included $$new in ~/.gitconfig"; \
	fi

# シンボリックリンク作成。既存の実ファイル/ディレクトリは <name>.bak に退避する
link:
	@mkdir -p $(HOME_DIR)/.config
	@for pair in $(LINKS); do \
		src="$(DOTFILES_DIR)/$${pair%%:*}"; \
		dst="$(HOME_DIR)/$${pair##*:}"; \
		if [ -e "$$dst" ] && [ ! -L "$$dst" ]; then \
			echo "Backup: $$dst -> $$dst.bak"; \
			mv "$$dst" "$$dst.bak"; \
		fi; \
		ln -sfn "$$src" "$$dst"; \
		echo "Linked: $$dst -> $$src"; \
	done

# windows側に設定ファイルのコピーを行う
windows:
	@cp ./wezterm/wezterm.lua /mnt/c/Users/rasan/.wezterm.lua


# シンボリックリンクだけを削除する（実ファイルには触らない）
uninstall:
	@echo "Removing dotfile symlinks..."
	@for pair in $(LINKS); do \
		dst="$(HOME_DIR)/$${pair##*:}"; \
		if [ -L "$$dst" ]; then rm "$$dst"; echo "Removed: $$dst"; fi; \
	done
	@echo "Symlinks removed!"
