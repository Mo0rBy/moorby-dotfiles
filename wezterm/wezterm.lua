local wezterm = require 'wezterm'

local is_macos = wezterm.target_triple:find("darwin") ~= nil

local config = {
  automatically_reload_config = true,

  -- colors
  color_scheme = "Tokyo Night",

  --font
  font = wezterm.font("Cousine Nerd Font Mono"),
  font_size = 20,

  enable_tab_bar = false, -- using tmux as multiplexer instead

  -- window settings
  adjust_window_size_when_changing_font_size = false,

  send_composed_key_when_left_alt_is_pressed = true, -- needed for MacOS to use left option key win key combination/macros

  term = "xterm-256color",
  default_prog = { '/bin/zsh', '-l' },
}

if is_macos then
  -- starts wezterm in MacOS fullscreen mode
  -- (needs "native_macos_fullscreen_mode" as well)
  wezterm.on('gui-startup', function(cmd)
    local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
    window:gui_window():toggle_fullscreen()
  end)
  config.native_macos_fullscreen_mode = true
else
  -- Linux (Arch/Hyprland): the compositor manages window size
  config.enable_wayland = true

  config.mouse_bindings = {
    -- Scrolling with the mouse wheel
    {
      event = { Down = { streak = 1, button = { WheelUp = 1 } } },
      mods = 'NONE',
      action = wezterm.action.ScrollByLine(-3),
      alt_screen = false,
    },
    {
      event = { Down = { streak = 1, button = { WheelDown = 1 } } },
      mods = 'NONE',
      action = wezterm.action.ScrollByLine(3),
      alt_screen = false,
    },
  }
end

return config
