-- Dark theme with clearer contrast than default tokyonight-night.
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight-storm",
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "storm",
      styles = {
        comments = { italic = false },
        keywords = { italic = false },
      },
      on_highlights = function(hl, c)
        -- Softer line highlight so fg colors (comments, blame, cursor) stay visible.
        hl.CursorLine = { bg = "#1f2335" }
        hl.CursorLineNr = { fg = "#ff9e64", bold = true }

        -- Comments: much brighter than default muted gray.
        hl.Comment = { fg = "#a9b1d6", italic = false }
        hl["@comment"] = { fg = "#a9b1d6", italic = false }

        -- Visible cursors (normal = light block; insert = bright orange bar).
        hl.Cursor = { fg = c.bg, bg = "#c0caf5" }
        hl.lCursor = { fg = c.bg, bg = "#c0caf5" }
        hl.TermCursor = { fg = c.bg, bg = "#ff9e64" }
        hl.CursorInsert = { fg = c.bg, bg = "#ff9e64" }

        -- Inline blame over CursorLine.
        hl.GitSignsCurrentLineBlame = { fg = "#7dcfff", bold = true }
      end,
    },
  },
}
