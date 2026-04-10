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
    build = ":Copilot auth",
    event = "InsertEnter",
    opts = {
      suggestion = {
        accept = "<M-l>",
        enabled = true,
        auto_trigger = true,
        hide_during_completion = vim.g.ai_cmp,
        keymap = {
          next = "<M-]>",
          prev = "<M-[>",
        },
      },
      panel = { enabled = false },
      filetypes = {
        markdown = true,
        help = true,
      },
      model = "gemini-3-pro-preview",
    },
  },
  {
    "folke/sidekick.nvim",
    opts = {
      nes = {
        enabled = false,
      },
    },
  },
}
