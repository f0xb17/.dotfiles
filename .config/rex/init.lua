-- Rex Terminal configuration.
-- Docs: https://www.superlogical.com/rex/docs/customize/config
--
-- Typography, the theme import and the terminal palette, mirroring
-- ~/.config/ghostty/config (font-family, font-size, adjust-cell-height, theme).
-- Key bindings are left to Rex's own defaults.
--
-- Rex only applies settings from an action, never while the file loads, so run
-- the actions once from the command palette or the CLI, for example:
--   rex do apply_tokyo_night
-- Rex for Mac keeps the settings after that; re-run only to reset them.

-- Font: Ghostty's font-family, font-size and adjust-cell-height = 35%.
-- Rex's Line Height is a percent of the cell height, so 35% more is 135.
rex.action{
  name = "apply_tokyo_night",
  title = "Apply Tokyo Night Typography and Theme",
  description = "Set the terminal font, size and line height, and import the Tokyo Night theme.",
  run = function(ctx, args)
    -- Font family and point size.
    rex.client.queue("client.setting.terminal.typography.font", {
      value = "IoskeleyMono Nerd Font Mono",
    })
    rex.client.queue("client.setting.terminal.typography.size", { value = 14 })
    rex.client.queue("client.setting.terminal.typography.line_height", { value = 135 })

    -- Adds themes/tokyo-night to Rex's custom themes. Afterwards pick it once in
    -- Settings > Themes > Dark Mode; the choice is stored by the app.
    rex.client.queue("client.theme.import", {
      path = (os.getenv("HOME") or "") .. "/.config/rex/themes/tokyo-night",
    })
  end,
}

-- The same Tokyo Night colors applied directly to the focused terminal, using
-- the terminal's own set_theme method. Handy when the imported app theme is not
-- selected yet. set_theme has no selection colors, so selections keep the
-- terminal's current ones.
rex.action{
  name = "apply_tokyo_night_terminal",
  title = "Apply Tokyo Night to This Terminal",
  description = "Set the focused terminal's default colors to Tokyo Night.",
  run = function(ctx, args)
    rex.block.call("com.superlogical.terminal", "set_theme", {
      scheme = "dark",
      background = "#1a1b26",
      foreground = "#c0caf5",
      cursor = "#c0caf5",
      palette = {
        "0=#15161e",
        "1=#f7768e",
        "2=#9ece6a",
        "3=#e0af68",
        "4=#7aa2f7",
        "5=#bb9af7",
        "6=#7dcfff",
        "7=#a9b1d6",
        "8=#414868",
        "9=#ff899d",
        "10=#9fe044",
        "11=#faba4a",
        "12=#8db0ff",
        "13=#c7a9ff",
        "14=#a4daff",
        "15=#c0caf5",
      },
    })
  end,
}
