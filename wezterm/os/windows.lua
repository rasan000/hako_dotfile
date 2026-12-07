-- Windows 用 WezTerm 設定（wezterm.lua から読み込まれる）
-- 設定ファイル自体は WSL 内のリポジトリにあり、%USERPROFILE%\.wezterm.lua から読み込まれる
local wezterm = require("wezterm")

return function(config)
	-- Windows 側にインストール済みの Hack Nerd Font。日本語は BIZ UDゴシック → 游ゴシックにフォールバック
	config.font = wezterm.font_with_fallback({ "Hack Nerd Font Mono", "BIZ UDGothic", "Yu Gothic" })
	config.font_size = 12

	-- 起動時に WSL を開く。ディストリ名は .wezterm.lua が追加した package.path（//wsl.localhost/<distro>/...）から取る
	local distro = package.path:match("[/\\][/\\]wsl%.localhost[/\\]([^/\\;]+)")
	if not distro then
		-- 取れなければ既定のディストリ（wsl -l で * が付いているもの）
		local domains = wezterm.default_wsl_domains()
		distro = domains[1] and domains[1].distribution
	end
	if distro then
		config.default_domain = "WSL:" .. distro
	end
end
