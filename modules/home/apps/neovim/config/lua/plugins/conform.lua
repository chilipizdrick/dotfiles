return {
  "stevearc/conform.nvim",

  event = "VeryLazy",

  opts = {
    default_format_opts = { lsp_format = "fallback" },

    format_on_save = {
      timeout_ms = 500,
    },

    formatters_by_ft = {
      lua = { "stylua" },
      toml = { "taplo" },
      cpp = { "clang-format" },
      cc = { "clang-format" },
      h = { "clang-format" },
      -- python = { "pyright" },
      nix = { "alejandra" },
      go = { "gofmt" },
      typst = { "typstyle" },
      json = { "fixjson" },
    },
  },

  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true, lsp_fallback = true })
      end,
      mode = "n",
      desc = "[F]ormat buffer",
    },
  },
}
