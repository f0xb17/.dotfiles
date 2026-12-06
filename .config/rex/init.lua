-- Rex Terminal configuration.
-- Docs: https://www.superlogical.com/rex/docs/customize/config
--
-- Typography and the Tokyo Night palette for both light and dark appearance,
-- mirroring ~/.config/ghostty/config (font-family, font-size,
-- adjust-cell-height, theme). Key bindings are left to Rex's own defaults.
--
-- Rex only applies settings from an action, never while the file loads, so run
-- it once from the command palette or the CLI:
--   rex do apply_config
-- Rex for Mac keeps the settings after that; re-run to reset them.
--
-- Themes are imported before they are selected, and re-importing a theme with
-- the same name replaces it rather than adding a duplicate.

rex.action{
  name = "apply_config",
  title = "Apply Terminal Config",
  description = "Set the terminal theme, font, size and line height.",
  run = function(ctx, args)
    local home = os.getenv("HOME") or ""
    local themes = home .. "/.config/rex/themes/"

    -- Tokyo Night for both appearances. The names come from the file names,
    -- and each theme may only be selected for the appearance it was built for.
    rex.client.queue("client.theme.import", { path = themes .. "tokyo-night" })
    rex.client.queue("client.theme.import", { path = themes .. "tokyo-night-day" })
    rex.client.queue("client.setting.themes.dark.palette", { value = "tokyo-night" })
    rex.client.queue("client.setting.themes.light.palette", { value = "tokyo-night-day" })

    -- Ghostty's font-size = 14 and adjust-cell-height = 35%.
    -- Rex's Line Height is the extra percent of the cell height, where 0 is the
    -- font's own height and 100 is the most it allows, so 35% more is 35.
    rex.client.queue("client.setting.terminal.typography.size", { value = 14 })
    rex.client.queue("client.setting.terminal.typography.line_height", { value = 35 })

    -- Queued last: a font that is not installed fails this step, and the
    -- settings above still apply. Change the family to an installed font.
    rex.client.queue("client.setting.terminal.typography.font", {
      value = "MonoLisa",
    })
  end,
}
