return {
  "lewis6991/gitsigns.nvim",
  -- opts merges with LazyVim's gitsigns opts (no config override).
  opts = {
    current_line_blame = true,
    current_line_blame_opts = {
      delay = 0,
      virt_text_pos = "eol",
    },
  },
  init = function()
    -- Bright cyan on dark bg — readable over CursorLine (gold was washing out).
    local function set_blame_hl()
      vim.api.nvim_set_hl(0, "GitSignsCurrentLineBlame", {
        fg = "#7dcfff",
        bold = true,
        italic = false,
      })
    end
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("blame_readable", { clear = true }),
      callback = set_blame_hl,
    })
    set_blame_hl()
  end,
}
