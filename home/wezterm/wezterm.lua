local wezterm = require 'wezterm'
local config = {}

-- Colores Catppuccin Mocha
config.color_scheme = 'Catppuccin Mocha'

-- Fuente
config.font = wezterm.font('JetBrainsMono Nerd Font', { weight = 'Medium' })
config.font_size = 12.0

-- Ventana
config.window_background_opacity = 0.95
config.window_decorations = "RESIZE"
config.window_padding = { left = 15, right = 15, top = 15, bottom = 15 }
config.initial_cols = 120
config.initial_rows = 35

-- Tab bar
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = false

-- Cursor
config.default_cursor_style = 'SteadyBar'
config.cursor_blink_rate = 500

-- Rendimiento
config.front_end = "WebGpu"
config.webgpu_power_preference = "HighPerformance"
config.max_fps = 165

-- Keybinds
config.keys = {
  { key = 't', mods = 'CTRL|SHIFT', action = wezterm.action.SpawnTab 'CurrentPaneDomain' },
  { key = 'w', mods = 'CTRL|SHIFT', action = wezterm.action.CloseCurrentTab { confirm = true } },
  { key = 'v', mods = 'CTRL|SHIFT', action = wezterm.action.PasteFrom 'Clipboard' },
  { key = 'c', mods = 'CTRL|SHIFT', action = wezterm.action.CopyTo 'Clipboard' },
}

return config