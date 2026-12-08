return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    local icons = LazyVim.config.icons

    -- Section c keeps one bg in every mode, because trouble bakes lualine_c_normal's
    -- bg into its highlight groups. Theme modules are reloaded because some read the
    -- colorscheme's palette when loaded.
    local function theme()
      local function load(name)
        package.loaded[name] = nil
        return require(name)
      end
      local ok, t = pcall(load, "lualine.themes." .. (vim.g.colors_name or ""))
      t = vim.deepcopy(ok and t or load("lualine.themes.auto"))
      for _, mode in pairs(t) do
        mode.c = t.normal.c
      end
      return t
    end
    opts.options.theme = theme()

    -- A theme table doesn't follow colorscheme changes, which Noctalia makes while
    -- Neovim runs.
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("lualine_follow_colorscheme", { clear = true }),
      callback = function()
        local config = require("lualine").get_config()
        config.options.theme = theme()
        require("lualine").setup(config)
      end,
    })

    local symbols = require("trouble").statusline({
      mode = "lsp_document_symbols",
      groups = {},
      title = false,
      filter = {
        range = true,
        kind = { "Namespace", "Class", "Interface", "Struct", "Enum" },
      },
      format = "{kind_icon}{symbol.name:Normal}",
      hl_group = "lualine_c_normal",
    })

    -- lualine's branch component joins paths with \ on Windows, so it finds no .git
    -- for buffer paths with forward slashes. gitsigns asks git itself.
    opts.sections.lualine_b = {
      { function() return vim.b.gitsigns_head or "" end, icon = "" },
    }

    opts.sections.lualine_c = {
      { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
      {
        "filename",
        path = 0,
        symbols = { modified = "●", readonly = "󰌾", unnamed = "", newfile = "" },
      },
      {
        -- trouble's %* resets to StatusLine's bg; reset to section c's instead.
        function()
          return (symbols.get():gsub("%%%*", "%%#lualine_c_normal#"))
        end,
        cond = function()
          return vim.b.trouble_lualine ~= false and symbols.has()
        end,
      },
    }

    opts.sections.lualine_x = {
      {
        "diagnostics",
        symbols = {
          error = icons.diagnostics.Error,
          warn = icons.diagnostics.Warn,
          info = icons.diagnostics.Info,
          hint = icons.diagnostics.Hint,
        },
      },
      -- stylua: ignore
      {
        function() return require("noice").api.status.mode.get() end,
        cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
        color = function() return { fg = Snacks.util.color("Constant") } end,
      },
      -- stylua: ignore
      {
        require("lazy.status").updates,
        cond = require("lazy.status").has_updates,
        color = function() return { fg = Snacks.util.color("Special") } end,
      },
      {
        "diff",
        symbols = {
          added = icons.git.added,
          modified = icons.git.modified,
          removed = icons.git.removed,
        },
        source = function()
          local gitsigns = vim.b.gitsigns_status_dict
          if gitsigns then
            return {
              added = gitsigns.added,
              modified = gitsigns.changed,
              removed = gitsigns.removed,
            }
          end
        end,
      },
    }
  end,
}
