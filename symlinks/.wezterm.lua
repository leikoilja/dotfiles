local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- tmux configurations --
local tmux = {}
if wezterm.target_triple == "aarch64-apple-darwin" then
    tmux = { "/opt/homebrew/bin/tmux", "new", "-As--general--" }
else
    tmux = { "tmux", "new", "-As0" }
end

-- config.default_prog = tmux
config.automatically_reload_config = true

-- appearance --
config.hide_tab_bar_if_only_one_tab = true
config.enable_tab_bar = false
config.default_cursor_style = 'BlinkingBar'
-- config.color_scheme = 'Afterglow (Gogh)'
-- config.color_scheme = 'Apprentice (Gogh)'
-- config.color_scheme = 'Sweet Love (terminal.sexy)'
config.color_scheme = 'Gruvbox Dark (Gogh)'

-- config.font = wezterm.font 'JetBrainsMono NF'
config.font = wezterm.font('JetBrains Mono', { weight = "Bold" })

config.window_decorations = 'RESIZE'
config.max_fps=120

-- keybindings --
config.keys = {
    {
        key = 't',
        mods = 'CMD',
        action = wezterm.action.SendString("\x01c"),  -- Send Ctrl+A followed by c to create a new tmux window
    },
    {
        key = 'w',
        mods = 'CMD',
        action = wezterm.action.SendString("\x01\x78"),
    },
    -- Pass Cmd+1..9 through as raw Kitty keyboard protocol (CSI u) escape
    -- codes, since WezTerm has no legacy encoding for Cmd on plain digits
    -- and won't apply modifier-aware encoding to them on its own. tuios
    -- decodes these directly to switch workspaces.
    { key = '1', mods = 'CMD', action = wezterm.action.SendString("\x1b[49;9u") },
    { key = '2', mods = 'CMD', action = wezterm.action.SendString("\x1b[50;9u") },
    { key = '3', mods = 'CMD', action = wezterm.action.SendString("\x1b[51;9u") },
    { key = '4', mods = 'CMD', action = wezterm.action.SendString("\x1b[52;9u") },
    { key = '5', mods = 'CMD', action = wezterm.action.SendString("\x1b[53;9u") },
    { key = '6', mods = 'CMD', action = wezterm.action.SendString("\x1b[54;9u") },
    { key = '7', mods = 'CMD', action = wezterm.action.SendString("\x1b[55;9u") },
    { key = '8', mods = 'CMD', action = wezterm.action.SendString("\x1b[56;9u") },
    { key = '9', mods = 'CMD', action = wezterm.action.SendString("\x1b[57;9u") },

    -- Create a vertical split with Cmd+D
    {
        key = 'd',
        mods = 'CMD',
        action = wezterm.action.SendString("\x01\x5f"),  -- Send Ctrl+A followed by _
    },
    -- Create a horizontal split with Cmd+S
    {
        key = 's',
        mods = 'CMD',
        action = wezterm.action.SendString("\x01\x2d"),  -- Send Ctrl+A followed by -
    },
    -- Pane navigation with Cmd+H/J/K/L, passed through as raw Kitty keyboard
    -- protocol (CSI u) escape codes (cmd+letter has no legacy encoding).
    -- tuios decodes these to move focus between panes.
    { key = 'h', mods = 'CMD', action = wezterm.action.SendString("\x1b[104;9u") },
    { key = 'j', mods = 'CMD', action = wezterm.action.SendString("\x1b[106;9u") },
    { key = 'k', mods = 'CMD', action = wezterm.action.SendString("\x1b[107;9u") },
    { key = 'l', mods = 'CMD', action = wezterm.action.SendString("\x1b[108;9u") },
    -- Command palette with Cmd+P, same raw CSI-u passthrough as above.
    { key = 'p', mods = 'CMD', action = wezterm.action.SendString("\x1b[112;9u") },
  }

-- background
config.background = {
    {
      source = {
        File = "/Users/" .. os.getenv("USER") .. "/Development/dotfiles/bg_image.jpg",
      },
      hsb = {
        hue = 1.0,
        saturation = 1.02,
        brightness = 0.25,
      },
      -- attachment = { Parallax = 0.3 },
      -- width = "100%",
      -- height = "100%",
    },
    {
      source = {
        Color = "#282c35",
      },
      width = "100%",
      height = "100%",
      opacity = 0.55,
    },
}

-- window
config.window_padding = {
  left = 3,
  right = 3,
  top = 3,
  bottom = 0,
}

-- debug keyboard presses (run wezterm from Terminal app to watch logs)
-- config.debug_key_events = true
return config