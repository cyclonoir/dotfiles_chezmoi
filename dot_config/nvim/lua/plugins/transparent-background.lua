-- Linux only (see .chezmoiignore): pairs with the translucent background in foot.ini.
-- A colorscheme paints its own background color over foot's, and foot keeps that color opaque. Each
-- time a colorscheme loads, this clears Normal's background color from every group that uses it, so
-- those cells show foot's translucent background. Groups with a background of their own (floats,
-- cursor line, selection, diffs) stay opaque. `init` runs before the startup colorscheme is applied.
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
