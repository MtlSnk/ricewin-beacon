-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

config.default_prog = { "pwsh" }

config.window_decorations = "RESIZE"


-- This is where you actually apply your config choices

config.window_background_opacity = 0.65

config.font = wezterm.font('Fantasque Sans Mono', { weight = 600 })
config.font_size = 13.0

-- For example, changing the color scheme:
-- config.color_scheme = 'AdventureTime'

config.use_fancy_tab_bar = false
config.show_new_tab_button_in_tab_bar = false
config.tab_max_width = 999
config.show_tab_index_in_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true


config.colors = {
    -- The default text color
    foreground = '#1CB7E7',
    -- The default background color
    background = '#000120',
  
    -- Overrides the cell background color when the current cell is occupied by the
    -- cursor and the cursor style is set to Block
    cursor_bg = '#F851BA',
    -- Overrides the text color when the current cell is occupied by the cursor
    cursor_fg = '#133388',
    -- Specifies the border color of the cursor when the cursor style is set to Block,
    -- or the color of the vertical or horizontal bar when the cursor style is set to
    -- Bar or Underline.
    cursor_border = '#F851BA',
  
    -- the foreground color of selected text
    selection_fg = '#133388',
    -- the background color of selected text
    selection_bg = '#F851BA',
  
    -- The color of the scrollbar "thumb"; the portion that represents the current viewport
    scrollbar_thumb = '#222222',
  
    -- The color of the split lines between panes
    split = '#444444',
  
    ansi = {
      '#4a0f71',          -- black
      '#f851ba',          -- navy
      '#d6a7de',          -- silver
      '#2cd78f',          -- olive
      '#732c88',          -- grey
      -- '#3acfe7',          -- green
      '#de4343',          -- purple
      '#f0d95c',          -- teal
      '#3acfe7',          -- green
      -- '#0f2c7d',          -- maroon
    },
    brights = {
      '#732c88',          -- grey
      '#0b78d1',          -- red
      '#94dff0',          -- lime
      '#8decc4',          -- yellow
      '#30a2d6',          -- blue
      '#f283c8',          -- fuchsia
      '#e46a6a',          -- aqua
      '#fdd1ce',          -- white
    },
  
    -- visual_bell = 'black',
    visual_bell = '#732c88',
    -- Since: 20220319-142410-0fcdea07
    -- When the IME, a dead key or a leader key are being processed and are effectively
    -- holding input pending the result of input composition, change the cursor
    -- to this color to give a visual cue about the compose state.
    compose_cursor = 'orange',
  
    -- Colors for copy_mode and quick_select
    -- available since: 20220807-113146-c2fee766
    -- In copy_mode, the color of the active text is:
    -- 1. copy_mode_active_highlight_* if additional text was selected using the mouse
    -- 2. selection_* otherwise
    copy_mode_active_highlight_bg = { Color = '#000000' },
    -- use `AnsiColor` to specify one of the ansi color palette values
    -- (index 0-15) using one of the names "Black", "Maroon", "Green",
    --  "Olive", "Navy", "Purple", "Teal", "Silver", "Grey", "Red", "Lime",
    -- "Yellow", "Blue", "Fuchsia", "Aqua" or "White".
    copy_mode_active_highlight_fg = { AnsiColor = 'Black' },
    copy_mode_inactive_highlight_bg = { Color = '#52ad70' },
    copy_mode_inactive_highlight_fg = { AnsiColor = 'White' },
  
    quick_select_label_bg = { Color = 'peru' },
    quick_select_label_fg = { Color = '#ffffff' },
    quick_select_match_bg = { AnsiColor = 'Navy' },
    quick_select_match_fg = { Color = '#ffffff' },
}

config.keys = {
  {
    key = 'q',
    mods = 'CTRL|ALT|SHIFT',
    action = wezterm.action.CloseCurrentPane { confirm = true },
  },
  {
    key = 'Enter',
    mods = 'CTRL|ALT|SHIFT',
    action = wezterm.action.SplitVertical {  domain="CurrentPaneDomain" },
  },
  {
    key = 'Backspace',
    mods = 'CTRL|ALT|SHIFT',
    action = wezterm.action.SplitHorizontal {  domain="CurrentPaneDomain" },
  },
}

config.audible_bell = "Disabled"
-- config.visual_bell = {
--   fade_in_function = "Linear",
--   fade_in_duration_ms = 0,
--   fade_out_function = "Linear",
--   fade_out_duration_ms = 1,
--   --target = "CursorColor",
-- }

wezterm.on('bell', function(window, pane)
  wezterm.log_info('the bell was run in pane ' .. pane:pane_id() .. '!')
end)

-- and finally, return the configuration to wezterm
return config
