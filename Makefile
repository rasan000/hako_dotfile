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
endif

.PHONY: install uninstall link

install:
	# install packages (OS 判定は install.sh 側)
	@bash install.sh
	@$(MAKE) --no-print-directory link
	# setting gitconfig
	@echo "Setting up .gitconfig..."
	@if [ ! -f $(HOME_DIR)/.gitconfig ]; then \
		echo "Creating new .gitconfig"; \
		touch $(HOME_DIR)/.gitconfig; \
	fi
	@if ! grep -q "path = $(DOTFILES_DIR)/.gitconfig" $(HOME_DIR)/.gitconfig 2>/dev/null; then \
		echo "[include]" >> $(HOME_DIR)/.gitconfig; \
		echo "    path = $(DOTFILES_DIR)/.gitconfig" >> $(HOME_DIR)/.gitconfig; \
		echo "Added include for dotfiles .gitconfig"; \
	else \
		echo "Dotfiles .gitconfig already included"; \
	fi
	# mise install
	@cd ~ && ~/.local/bin/mise install
	@echo "Install and Symlinks created!"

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

# シンボリックリンクだけを削除する（実ファイルには触らない）
uninstall:
	@echo "Removing dotfile symlinks..."
	@for pair in $(LINKS); do \
		dst="$(HOME_DIR)/$${pair##*:}"; \
		if [ -L "$$dst" ]; then rm "$$dst"; echo "Removed: $$dst"; fi; \
	done
	@echo "Symlinks removed!"
