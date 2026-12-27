-- Options
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.mouse = "a"
vim.opt.showmode = false
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }
vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.termguicolors = true

vim.g.rustaceanvim = {
  server = {
    default_settings = {
      ["rust-analyzer"] = {
        check = {
          command = "clippy",
        },
      },
    },
  },
}

-- Spelling
vim.opt.spelllang = "en_us,ru_ru"

-- Russian langmap
local function escape(str)
  local escape_chars = [[;,."|\]]
  return vim.fn.escape(str, escape_chars)
end

local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm]]
local ru = [[ёйцукенгшщзхъфывапролджэячсмить]]
local en_shift = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
local ru_shift = [[ËЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]

vim.opt.langmap = vim.fn.join({
  escape(ru_shift) .. ";" .. escape(en_shift),
  escape(ru) .. ";" .. escape(en),
}, ",")

-- Keymaps
local function map(mode, lhs, rhs, opts)
  vim.keymap.set(mode, lhs, rhs, opts or {})
end

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
map("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
map("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
map("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
map("v", "<leader>y", '"+y', { desc = "Yank selection to system clipboard" })
map("n", "<leader>yy", '"+yy', { desc = "Yank line to system clipboard" })
map("n", "<leader>do", function()
  vim.diagnostic.open_float()
end, { desc = "Floating [D]iagnostic [O]pen" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
map("n", "<leader>Q", vim.lsp.buf.code_action, { desc = "Apply [Q]uickfix" })
map("n", "<leader>rn", vim.lsp.buf.rename)
map("n", "gD", vim.lsp.buf.declaration, { desc = "[G]oto [D]eclaration" })

-- Autocommands
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd("LspProgress", {
  desc = "Echo out LSP client progress",
  group = vim.api.nvim_create_augroup("LspProgressEcho", { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local value = ev.data.params.value
    vim.api.nvim_echo({ { value.message or "done" } }, false, {
      id = "lsp." .. ev.data.params.token,
      kind = "progress",
      source = client and client.name or "vim.lsp",
      title = value.title,
      status = value.kind ~= "end" and "running" or "success",
      percent = value.percentage,
    })
  end,
})

-- LSP
vim.lsp.config("*", {
  root_markers = { ".git" },
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      },
    },
  },
})

vim.lsp.config.tinymist = {
  settings = {
    outputPath = "$root/target/$name",
  },
}

vim.lsp.config.nixd = {
  settings = {
    nixd = {
      nixpkgs = {
        expr = "import <nixpkgs> {}",
      },
      formatting = {
        command = { "nix fmt || alejandra" },
      },
    },
  },
}

vim.lsp.enable({
  "pyright",
  "nixd",
  "lua_ls",
  "clangd",
  "tinymist",
  "wgsl_analyzer",
})

-- Plugins (lazy.nvim)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  defaults = {
    lazy = true,
  },
  spec = {
    {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      config = function()
        local npairs = require("nvim-autopairs")
        local Rule = require("nvim-autopairs.rule")
        npairs.setup()
        npairs.add_rule(Rule("$", "$", { "tex", "latex", "typst", "markdown" }))
      end,
    },

    {
      "saghen/blink.cmp",
      dependencies = {
        "rafamadriz/friendly-snippets",
        "xzbdmw/colorful-menu.nvim",
      },
      version = "1.*",
      opts = {
        keymap = { preset = "super-tab" },
        completion = {
          documentation = {
            auto_show = true,
          },
          menu = {
            draw = {
              columns = { { "kind_icon" }, { "label", gap = 1 } },
              components = {
                label = {
                  text = function(ctx)
                    return require("colorful-menu").blink_components_text(ctx)
                  end,
                  highlight = function(ctx)
                    return require("colorful-menu").blink_components_highlight(ctx)
                  end,
                },
              },
            },
          },
        },
      },
      opts_extend = { "sources.default" },
    },

    {
      "xzbdmw/colorful-menu.nvim",
      opts = {},
    },

    {
      "catppuccin/nvim",
      name = "catppuccin",
      priority = 1000,
      config = function()
        require("catppuccin").setup({
          transparent_background = true,
          float = {
            transparent = true,
            solid = true,
          },
          styles = {
            keywords = { "italic" },
          },
          lsp_styles = {
            underlines = {
              errors = { "undercurl" },
              hints = { "undercurl" },
              warnings = { "undercurl" },
              information = { "undercurl" },
              ok = { "undercurl" },
            },
          },
          integrations = {
            cmp = true,
            markdown = true,
            mini = {
              indentscope_color = "",
            },
          },
        })
      end,
      init = function()
        vim.cmd.colorscheme("catppuccin-nvim")

        -- vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none", fg = "#89B4FA" })
        vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { bg = "none" })
      end,
    },

    {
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
            require("conform").format({ async = true })
          end,
          mode = "n",
          desc = "[F]ormat buffer",
        },
      },
    },

    {
      "lewis6991/gitsigns.nvim",
      event = "VeryLazy",
      opts = {
        signs = {
          add = { text = "+" },
          change = { text = "~" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
        },
        on_attach = function(bufnr)
          local gitsigns = require("gitsigns")

          local function bmap(mode, l, r, opts)
            opts = opts or {}
            opts.buf = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          bmap("n", "]c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "]c", bang = true })
            else
              gitsigns.nav_hunk("next")
            end
          end, { desc = "Jump to next git [c]hange" })

          bmap("n", "[c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "[c", bang = true })
            else
              gitsigns.nav_hunk("prev")
            end
          end, { desc = "Jump to previous git [c]hange" })

          bmap("v", "<leader>hs", function()
            gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { desc = "stage git hunk" })
          bmap("v", "<leader>hr", function()
            gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { desc = "reset git hunk" })
          bmap("n", "<leader>hs", gitsigns.stage_hunk, { desc = "git [s]tage hunk" })
          bmap("n", "<leader>hr", gitsigns.reset_hunk, { desc = "git [r]eset hunk" })
          bmap("n", "<leader>hS", gitsigns.stage_buffer, { desc = "git [S]tage buffer" })
          bmap("n", "<leader>hR", gitsigns.reset_buffer, { desc = "git [R]eset buffer" })
          bmap("n", "<leader>hp", gitsigns.preview_hunk, { desc = "git [p]review hunk" })
          bmap("n", "<leader>hb", gitsigns.blame_line, { desc = "git [b]lame line" })
          bmap("n", "<leader>hd", gitsigns.diffthis, { desc = "git [d]iff against index" })
          bmap("n", "<leader>hD", function()
            gitsigns.diffthis("@")
          end, { desc = "git [D]iff against last commit" })
          bmap(
            "n",
            "<leader>tb",
            gitsigns.toggle_current_line_blame,
            { desc = "[T]oggle git show [b]lame line" }
          )
        end,
      },
    },

    {
      "lukas-reineke/indent-blankline.nvim",
      main = "ibl",
      init = function()
        require("ibl").setup({
          debounce = 100,
          indent = {
            char = "▏",
            tab_char = "▏",
          },
          scope = {
            show_start = false,
            show_end = false,
          },
        })
      end,
    },

    {
      "Darazaki/indent-o-matic",
      event = "BufEnter",
    },

    {
      "neovim/nvim-lspconfig",
      event = "VeryLazy",
    },

    {
      "echasnovski/mini.nvim",
      config = function()
        require("mini.ai").setup({ n_lines = 500 })

        require("mini.surround").setup()

        local statusline = require("mini.statusline")
        statusline.setup()

        ---@diagnostic disable-next-line: duplicate-set-field
        statusline.section_location = function()
          return "%2l:%-2v"
        end
      end,
    },

    {
      "stevearc/oil.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons", opts = {} },
      event = "VimEnter",
      init = function()
        require("oil").setup({
          view_options = {
            show_hidden = true,
          },
          delete_to_trash = true,
          keymaps = {
            ["<C-h>"] = false,
            ["<C-l>"] = false,
          },
        })
      end,
      keys = {
        { "<leader>o", "<Cmd>Oil<CR>", { desc = "Open Oil file explorer" } },
      },
    },

    {
      "jmbuhr/otter.nvim",
      event = "VeryLazy",
      dependencies = {
        "nvim-treesitter/nvim-treesitter",
      },
      opts = {},
    },

    {
      "mrcjkb/rustaceanvim",
      lazy = false,
    },

    {
      "nvim-telescope/telescope.nvim",
      dependencies = {
        "nvim-lua/plenary.nvim",
        {
          "nvim-telescope/telescope-fzf-native.nvim",
          build = "make",
          cond = function()
            return vim.fn.executable("make") == 1
          end,
        },
        "nvim-telescope/telescope-ui-select.nvim",
        {
          "nvim-tree/nvim-web-devicons",
          enabled = vim.g.have_nerd_font,
        },
      },
      event = "VimEnter",
      branch = "master",
      config = function()
        require("telescope").setup({
          extensions = {
            ["ui-select"] = {
              require("telescope.themes").get_dropdown(),
            },
          },
        })

        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")

        local builtin = require("telescope.builtin")

        vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
        vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
        vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
        vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
        vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
        vim.keymap.set(
          "n",
          "<leader><leader>",
          builtin.buffers,
          { desc = "[ ] Find existing buffers" }
        )
        vim.keymap.set(
          "n",
          "<leader>s.",
          builtin.oldfiles,
          { desc = '[S]earch Recent Files ("." for repeat)' }
        )

        vim.api.nvim_create_autocmd("LspAttach", {
          group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
          callback = function(event)
            local function lmap(keys, func, desc, mode)
              vim.keymap.set(mode or "n", keys, func, { buf = event.buf, desc = "LSP: " .. desc })
            end

            lmap("gr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")
            lmap("gI", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")
            lmap("gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
            lmap(
              "gT",
              require("telescope.builtin").lsp_type_definitions,
              "[G]oto [T]ype Definition"
            )
            lmap("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
            end, "[T]oggle Inlay [H]ints")
          end,
        })
      end,
    },

    {
      "rachartier/tiny-inline-diagnostic.nvim",
      event = "VeryLazy",
      priority = 1000,
      config = function()
        require("tiny-inline-diagnostic").setup()
      end,
    },

    {
      "nvim-treesitter/nvim-treesitter",
      branch = "main",
      lazy = false,
      build = ":TSUpdate",
      init = function()
        local ensure_installed = {
          "gitcommit",
          "go",
          "json",
          "lua",
          "nix",
          "python",
          "rust",
          "toml",
          "typst",
          "yaml",
          "markdown",
          "c",
          "cpp",
          "bash",
        }
        local already_installed = require("nvim-treesitter.config").get_installed()
        local parsers_to_install = vim
          .iter(ensure_installed)
          :filter(function(parser)
            return not vim.tbl_contains(already_installed, parser)
          end)
          :totable()

        require("nvim-treesitter").install(parsers_to_install)

        vim.api.nvim_create_autocmd("FileType", {
          callback = function()
            pcall(vim.treesitter.start)
          end,
        })
      end,
    },

    {
      "folke/trouble.nvim",
      opts = {},
      cmd = "Trouble",
      keys = {
        {
          "<leader>xx",
          "<cmd>Trouble diagnostics toggle<cr>",
          desc = "Diagnostics (Trouble)",
        },
        {
          "<leader>xX",
          "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
          desc = "Buffer Diagnostics (Trouble)",
        },
        {
          "<leader>cs",
          "<cmd>Trouble symbols toggle focus=false<cr>",
          desc = "Symbols (Trouble)",
        },
        {
          "<leader>cl",
          "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
          desc = "LSP Definitions / references / ... (Trouble)",
        },
        {
          "<leader>xL",
          "<cmd>Trouble loclist toggle<cr>",
          desc = "Location List (Trouble)",
        },
        {
          "<leader>xQ",
          "<cmd>Trouble qflist toggle<cr>",
          desc = "Quickfix List (Trouble)",
        },
      },
    },

    {
      "folke/ts-comments.nvim",
      event = "VeryLazy",
      opts = {
        lang = {
          typst = { "// %s", "/* %s */" },
          kdl = "// %s",
        },
      },
    },
  },
})
