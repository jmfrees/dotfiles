return {
  {
    "jay-babu/mason-null-ls.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "nvimtools/none-ls.nvim",
    },
    config = function()
      require("mason-null-ls").setup({
        automatic_setup = true,
        automatic_installation = false,
        ensure_installed = {
          "actionlint",
          "ansiblelint",
          "beautysh",
          "fish",
          "fish_indent",
          "gofumpt",
          "goimports",
          "golangci_lint",
          -- "golines",
          "gopls",
          "isort",
          "prettier",
          "python-black",
          "rust_analyzer",
          -- "rustfmt",
          "shellharden",
          "sql_formatter",
          "stylua",
          "taplo",
        },
        handlers = {},
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      codelens = { enabled = true },
    },
  },
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = {
        enabled = true, -- Force enable ghost text
        auto_trigger = true,
        debounce = 50,
        keymap = {
          accept = "<C-l>", -- Ctrl-L (Standard ghost text)
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
    },
  },
}
