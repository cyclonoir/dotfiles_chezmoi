return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      cs = { "csharpier" },
    },
    formatters = {
      csharpier = {
        command = "csharpier",
        args = function(self, ctx)
          return { "format", "--write-stdout", "--stdin-path", ctx.filename }
        end,
        stdin = true,
      },
      prettier = {
        -- A project's .prettierrc still wins, through file-override.
        prepend_args = { "--prose-wrap", "always", "--print-width", "80", "--config-precedence", "file-override" },
      },
    },
  },
}
