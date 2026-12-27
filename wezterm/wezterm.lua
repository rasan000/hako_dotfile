-- WezTerm 設定（~/.config/wezterm にディレクトリごとリンクされる）
-- 保存すると自動で再読み込みされる
-- tmux を使わず WezTerm 単体で完結させる。キー配置は .tmux.conf に合わせている（prefix だけ WezTerm は Ctrl+q、tmux は Ctrl+b）
-- ※ Karabiner によりターミナルでは CapsLock / 左Cmd が Ctrl、物理 Ctrl が Cmd として届く
local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

-- windows判定用のフラグ
local is_windows = false
if wezterm.target_triple == "x86_64-pc-windows-msvc" then
	is_windows = true
end

-- windowsの場合はwslを開く
if is_windows then
	config.default_domain = "WSL:Ubuntu-26.04"
end

-- 見た目
-- Mac: Brewfile の font-meslo-lg-nerd-font + ヒラギノ / Windows: Hack Nerd Font + 游ゴシック
-- font_with_fallback は見つからないフォントを飛ばすので、両 OS 分を並べている
if is_windows then
	config.font = wezterm.font_with_fallback({
		"Hack Nerd Font Mono",
		"Yu Gothic",
	})
else
	config.font = wezterm.font_with_fallback({
		"MesloLGS Nerd Font Mono",
		"Hiragino Sans",
	})
end

config.font_size = 14
config.color_scheme = "Campbell" -- "One Half Dark","Campbell"
config.window_background_opacity = 0.85
config.macos_window_background_blur = 5
config.window_padding = { left = 6, right = 6, top = 4, bottom = 4 }
config.audible_bell = "Disabled"

-- タブバー（tmux のステータスラインの代わり。下に常に表示）
config.hide_tab_bar_if_only_one_tab = true
config.tab_max_width = 32

-- 非アクティブなペインを少し暗くして、どのペインにいるか分かりやすくする
config.inactive_pane_hsb = { saturation = 0.8, brightness = 0.6 }

-- 左 Option を Meta として zsh に送る（Alt+b/f などの単語移動用）。右 Option は記号入力用に残す
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- prefix（Ctrl+q。tmux は Ctrl+b なので、WezTerm 内で tmux を使っても衝突しない）
config.leader = { key = "q", mods = "CTRL", timeout_milliseconds = 1000 }

-- prefix 待ちの間は右下に表示する
wezterm.on("update-right-status", function(window, _)
	local text = ""
	if window:leader_is_active() then
		text = " PREFIX "
	end
	window:set_right_status(wezterm.format({
		{ Background = { Color = "#e5c07b" } },
		{ Foreground = { Color = "#282c34" } },
		{ Text = text },
	}))
end)

config.keys = {
	-- prefix を 2 回押したらアプリに Ctrl+q を送る
	{ key = "q", mods = "LEADER|CTRL", action = act.SendKey({ key = "q", mods = "CTRL" }) },

	-- ペイン分割（.tmux.conf: s = 上下、Enter = 左右）。cwd は引き継がれる
	{ key = "s", mods = "LEADER", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "Enter", mods = "LEADER", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },

	-- ペイン移動（.tmux.conf: h/j/k/l）
	{ key = "h", mods = "LEADER", action = act.ActivatePaneDirection("Left") },
	{ key = "j", mods = "LEADER", action = act.ActivatePaneDirection("Down") },
	{ key = "k", mods = "LEADER", action = act.ActivatePaneDirection("Up") },
	{ key = "l", mods = "LEADER", action = act.ActivatePaneDirection("Right") },

	-- ペインのサイズ変更（.tmux.conf: 矢印キーで 10 ずつ）
	{ key = "UpArrow", mods = "LEADER", action = act.AdjustPaneSize({ "Up", 10 }) },
	{ key = "DownArrow", mods = "LEADER", action = act.AdjustPaneSize({ "Down", 10 }) },
	{ key = "LeftArrow", mods = "LEADER", action = act.AdjustPaneSize({ "Left", 10 }) },
	{ key = "RightArrow", mods = "LEADER", action = act.AdjustPaneSize({ "Right", 10 }) },

	-- ペインの最大化切り替え / 閉じる
	{ key = "z", mods = "LEADER", action = act.TogglePaneZoomState },
	{ key = "x", mods = "LEADER", action = act.CloseCurrentPane({ confirm = true }) },
	{ key = "w", mods = "CMD", action = act.CloseCurrentPane({ confirm = true }) },

	-- タブ（tmux の window 相当。.tmux.conf: c = 新規、r = 名前変更）
	{ key = "c", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },
	{ key = "n", mods = "LEADER", action = act.ActivateTabRelative(1) },
	{ key = "b", mods = "LEADER", action = act.ActivateTabRelative(-1) },
	{
		key = "r",
		mods = "LEADER",
		action = act.PromptInputLine({
			description = "タブ名",
			action = wezterm.action_callback(function(window, _, line)
				if line then
					window:active_tab():set_title(line)
				end
			end),
		}),
	},
}

-- タブ切り替え: Ctrl+数字（CapsLock+数字）と prefix → 数字
for i = 1, 9 do
	table.insert(config.keys, { key = tostring(i), mods = "CTRL", action = act.ActivateTab(i - 1) })
	table.insert(config.keys, { key = tostring(i), mods = "LEADER", action = act.ActivateTab(i - 1) })
end

-- 右クリックで貼り付け（.tmux.conf の MouseDown3Pane と同じ）
config.mouse_bindings = {
	{
		event = { Down = { streak = 1, button = "Right" } },
		mods = "NONE",
		action = act.PasteFrom("Clipboard"),
	},
}

return config
