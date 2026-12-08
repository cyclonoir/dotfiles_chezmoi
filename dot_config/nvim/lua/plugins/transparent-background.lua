-- foot keeps a colorscheme's own background color opaque, so clear it to show foot's translucent one.
-- `init` runs before the startup colorscheme is applied.
return {
  name = "transparent-background",
  dir = vim.fn.stdpath("config"),
  init = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("transparent_background", { clear = true }),
      callback = function()
        local bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
        if not bg then
          return
        end
        for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
          if hl.bg == bg then
            hl.bg = nil
            vim.api.nvim_set_hl(0, name, hl)
          end
        end
      end,
    })
  end,
}
