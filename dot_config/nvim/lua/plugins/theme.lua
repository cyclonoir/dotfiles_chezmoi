-- This matches what dev-setup's noctalia-theme.lua picks on Linux for Noctalia's dark Everforest palette.
vim.opt.background = "dark"

return {
  {
    "sainnhe/everforest",
    priority = 1000,
    init = function()
      vim.g.everforest_background = "hard"
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}
