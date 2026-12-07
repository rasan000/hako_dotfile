-- macOS 用 WezTerm 設定（wezterm.lua から読み込まれる）
-- ※ Karabiner によりターミナルでは CapsLock / 左Cmd が Ctrl、物理 Ctrl が Cmd として届く
local wezterm = require("wezterm")
local act = wezterm.action

return function(config)
	-- Brewfile の font-meslo-lg-nerd-font。日本語グリフは Meslo に無いのでヒラギノにフォールバック
	config.font = wezterm.font_with_fallback({ "MesloLGS Nerd Font Mono", "Hiragino Sans" })
	config.font_size = 14

	-- 左 Option を Meta として zsh に送る（Alt+b/f などの単語移動用）。右 Option は記号入力用に残す
	config.send_composed_key_when_left_alt_is_pressed = false
	config.send_composed_key_when_right_alt_is_pressed = true

	table.insert(config.keys, { key = "w", mods = "CMD", action = act.CloseCurrentPane({ confirm = true }) })
end
