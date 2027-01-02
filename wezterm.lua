local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()
config.default_prog = { 'mise', 'exec', '--', 'pwsh', '-NoLogo' }
config.use_ime = true
config.enable_tab_bar = false
config.window_decorations = 'RESIZE'
config.window_close_confirmation = 'NeverPrompt'
local nixos = wezterm.target_triple:match('linux') and #wezterm.glob('/etc/NIXOS') > 0
if nixos or wezterm.target_triple:match('windows') then
  config.font = wezterm.font_with_fallback { 'JetBrains Mono', 'Noto Sans Mono CJK JP' }
  config.font_size = 12
  config.line_height = 1.08
end
config.window_background_opacity = nixos and 0.90 or 0.82
config.audible_bell = 'Disabled'
config.check_for_updates = false
config.colors = {
  background = '#080919',
  foreground = '#FFFFFF',
  cursor_bg = '#FFFFFF',
  cursor_fg = '#000000',
  cursor_border = '#FFFFFF',
  selection_bg = '#34404D',
  selection_fg = '#FFFFFF',
  ansi = { '#000000', '#F90076', '#00FF28', '#FF7B02', '#82AAFF', '#CC00FF', '#63D9D3', '#FFFFFF' },
  brights = { '#FFFFFF', '#F90006', '#00FF28', '#FFFC02', '#B4CEFF', '#CC00FF', '#02FFE1', '#FFFFFF' },
}
config.disable_default_key_bindings = true
config.keys = {
  { key = 'c', mods = 'CTRL|SHIFT', action = act.CopyTo 'Clipboard' },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },
  { key = 'n', mods = 'CTRL|SHIFT', action = act.SpawnCommandInNewWindow {} },
}
return config
