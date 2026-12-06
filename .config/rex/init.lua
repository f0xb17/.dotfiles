-- Rex Terminal configuration, mirroring ~/.config/ghostty/config
-- Docs: https://www.superlogical.com/rex/docs/customize/config
--
-- What carries over from Ghostty into this file: the key bindings and the
-- terminal palette. What does not: font family/size, background opacity and
-- blur, window padding, cursor style, cell height and window state are Rex for
-- Mac settings (Settings > Terminal, Settings > Interface), not init.lua keys.
-- Apply key changes with `rex config reload`.

-- Splits ------------------------------------------------------------------
-- Ghostty: ctrl+s>c = new_split:right
rex.bind("ctrl+s>c", "pane.split.right")

-- Ghostty: ctrl+s>x = new_split:down
-- (Ghostty's file also binds ctrl+s>x = close_surface earlier, but the same
-- key bound twice means the later one wins, so close never fires there.)
rex.bind("ctrl+s>x", "pane.split.down")
-- If you would rather keep close on this key, comment the line above and
-- uncomment this one instead:
-- rex.bind("ctrl+s>x", "pane.close")

-- Focus -------------------------------------------------------------------
-- Ghostty: ctrl+s>a = goto_split:left
rex.bind("ctrl+s>a", "pane.focus.left")
-- Ghostty: ctrl+s>d = goto_split:right
rex.bind("ctrl+s>d", "pane.focus.right")
-- Ghostty: ctrl+s>w = goto_split:top
rex.bind("ctrl+s>w", "pane.focus.up")
-- Ghostty: ctrl+s>s = goto_split:down
rex.bind("ctrl+s>s", "pane.focus.down")

-- Zoom --------------------------------------------------------------------
-- Ghostty: ctrl+s>z = toggle_split_zoom
rex.bind("ctrl+s>z", "pane.zoom")

-- Reload ------------------------------------------------------------------
-- Ghostty: ctrl+s>r = reload_config
rex.bind("ctrl+s>r", "client.config.reload")

-- Theme -------------------------------------------------------------------
-- Ghostty's config selects `theme = TokyoNight`. Rex picks its theme in the
-- app (Settings > Themes > Dark Mode), and Settings > Themes > Import Theme
-- reads a Ghostty palette file directly, so the app-wide equivalent is:
-- import ~/.config/ghostty/themes/claude-dark (or a TokyoNight file) there.
--
-- For an on-demand palette on the focused terminal, this action applies the
-- claude-dark colors from ~/.config/ghostty/themes/claude-dark. Run it from
-- the command palette or with `rex do apply_claude_dark`.
-- set_theme has no selection colors, so selection-background/foreground from
-- the Ghostty theme cannot be carried over.
rex.action{
  name = "apply_claude_dark",
  title = "Apply Claude Dark Theme",
  description = "Set the focused terminal's default colors to the claude-dark palette.",
  run = function(ctx, args)
    rex.block.call("com.superlogical.terminal", "set_theme", {
      scheme = "dark",
      background = "#262626",
      foreground = "#c3c1ba",
      cursor = "#d87757",
      palette = {
        "0=#1b1b1b",
        "1=#f14444",
        "2=#8fba6a",
        "3=#e89b76",
        "4=#5cacde",
        "5=#b39cf5",
        "6=#4ec2c2",
        "7=#c3c1ba",
        "8=#6b6961",
        "9=#f46868",
        "10=#a5d082",
        "11=#d87757",
        "12=#7ec0ea",
        "13=#c9b5f9",
        "14=#6ed6d6",
        "15=#faf8f1",
      },
    })
  end,
}
