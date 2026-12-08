return {
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters = {
      ["markdownlint-cli2"] = {
        -- markdownlint-cli2 only finds configs between the file and cwd, never this
        -- one. Project .markdownlint* files still apply on top of it.
        args = { "--config", vim.fn.expand("~/.markdownlint.jsonc") },
      },
    },
  },
}
