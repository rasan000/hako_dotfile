-- WezTerm 設定（~/.config/wezterm にディレクトリごとリンクされる）
-- 保存すると自動で再読み込みされる
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- 見た目
-- Brewfile の font-meslo-lg-nerd-font。日本語グリフは Meslo に無いのでヒラギノにフォールバック
config.font = wezterm.font_with_fallback { 'MesloLGS Nerd Font Mono', 'Hiragino Sans' }
config.font_size = 14
config.color_scheme = 'OneHalfDark' -- Windows Terminal の "One Half Dark" 相当。Campbell が好みなら 'Campbell (Gogh)'
config.window_background_opacity = 1.0
config.window_padding = { left = 6, right = 6, top = 4, bottom = 4 }
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.audible_bell = 'Disabled'

-- 左 Option を Meta として zsh に送る（Alt+b/f などの単語移動用）。右 Option は記号入力用に残す
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- キーバインド（デフォルトに追加。iTerm2 / Windows Terminal に近い操作）
config.keys = {
  -- ペイン分割
  { key = 'd', mods = 'CMD',       action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'd', mods = 'CMD|SHIFT', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
  -- ペインを閉じる（タブではなくペイン単位）
  { key = 'w', mods = 'CMD',       action = act.CloseCurrentPane { confirm = true } },
  -- ペイン移動
  { key = 'LeftArrow',  mods = 'CMD|ALT', action = act.ActivatePaneDirection 'Left' },
  { key = 'RightArrow', mods = 'CMD|ALT', action = act.ActivatePaneDirection 'Right' },
  { key = 'UpArrow',    mods = 'CMD|ALT', action = act.ActivatePaneDirection 'Up' },
  { key = 'DownArrow',  mods = 'CMD|ALT', action = act.ActivatePaneDirection 'Down' },
  -- ペインの最大化切り替え
  { key = 'Enter', mods = 'CMD|SHIFT', action = act.TogglePaneZoomState },
}

return config
