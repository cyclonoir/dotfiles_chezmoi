return {
  "jellydn/tiny-cloak.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    cloak_character = "*",
    file_patterns = { ".env*", "*.json", "*.yaml", "*.yml" },
    -- .env matching is anchored to the line start and case-sensitive, so list each key by its literal prefix.
    key_patterns = {
      "API_KEY", "SECRET", "PASSWORD", "TOKEN", "CREDENTIAL", "AUTH",
      "COCO_USERNAME", "COCO_PASSWORD",
    },
  },
  keys = {
    { "<leader>ct", "<cmd>CloakToggle<cr>", desc = "Toggle cloak" },
    { "<leader>cp", "<cmd>CloakPreviewToggle<cr>", desc = "Preview cloak line" },
  },
}
