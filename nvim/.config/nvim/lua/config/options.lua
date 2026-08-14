-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Bright, thick insert cursor (default thin bar was invisible on dark CursorLine).
vim.opt.guicursor = table.concat({
  "n-v-c:block-Cursor",
  "i-ci-ve:ver40-CursorInsert", -- 40% width bar + orange hl
  "r-cr:hor20-Cursor",
  "o:hor50-Cursor",
}, ",")
