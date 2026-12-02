# overview

My Setting File for Ubuntu24.04 (wsl) / macOS.

`make install` は OS を判定して `install/linux.sh` (apt) か `install/mac.sh` (Homebrew + `Brewfile`) を実行する。

# Prerequisites

Before running the setup, install the following on Windows (macOS: `Brewfile` installs MesloLGS Nerd Font):

## Nerd Font Installation (Required for Powerlevel10k theme)

1. Download a Nerd Font from: https://www.nerdfonts.com/font-downloads
   - Recommended: `JetBrainsMono Nerd Font` or `FiraCode Nerd Font`
2. Extract the downloaded zip file
3. Right-click on the font files (.ttf) and select "Install for all users"
4. Set the font in your terminal:
   - **Windows Terminal**: Settings → Profiles → Ubuntu → Appearance → Font face
   - **VSCode Terminal**: Settings → `terminal.integrated.fontFamily`

# command
- make install -> Install dotfiles only
- make uninstall -> Remove all symlinks
- make link -> Create symlinks only (existing files are moved to *.bak)

# windows

- ime_controle.ahk-
  - win + R

- font
  - use MesloLGS NF Regular
  - <a>https://github.com/romkatv/powerlevel10k#fonts</a>
