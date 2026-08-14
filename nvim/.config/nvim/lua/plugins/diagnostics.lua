-- Disable LSP inlay hints (gray inline types like `fill := /* Fill */ Fill{...}`).
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      diagnostics = {
        virtual_text = false,
        underline = true,
        update_in_insert = false,
      },
    },
  },
}
