-- Options
vim.g.mapleader = " "
vim.g.maplocalleader = " "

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
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
map("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
map("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
map("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
map("v", "<leader>y", '"+y', { desc = "Yank selection to system clipboard" })
map("n", "<leader>yy", '"+yy', { desc = "Yank line to system clipboard" })
map("n", "<leader>do", vim.diagnostic.open_float, { desc = "Floating [D]iagnostic [O]pen" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
map("n", "<leader>Q", vim.lsp.buf.code_action, { desc = "Apply [Q]uickfix" })
map("n", "<leader>rn", vim.lsp.buf.rename)
map("n", "gD", vim.lsp.buf.declaration, { desc = "[G]oto [D]eclaration" })

-- Autocommands
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight-yank", {}),
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd("LspProgress", {
  desc = "Echo out LSP client progress",
  group = vim.api.nvim_create_augroup("LspProgressEcho", {}),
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

-- Plugins (vim.pack)
vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Run plugin build/update hooks",
  group = vim.api.nvim_create_augroup("pack-hooks", {}),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end
    if name == "nvim-treesitter" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    elseif name == "blink.pairs" then
      if not ev.data.active then
        vim.cmd.packadd("blink.lib")
        vim.cmd.packadd("blink.pairs")
      end
      require("blink.pairs").download():pwait(60000)
    end
  end,
})

vim.pack.add({
  "https://github.com/nvim-mini/mini.nvim",
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  "https://github.com/saghen/blink.lib",
  { src = "https://github.com/saghen/blink.pairs", version = vim.version.range("*") },
  "https://github.com/saghen/blink.indent",
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/xzbdmw/colorful-menu.nvim",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/NMAC427/guess-indent.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/jmbuhr/otter.nvim",
  "https://github.com/mrcjkb/rustaceanvim",
  "https://github.com/rachartier/tiny-inline-diagnostic.nvim",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/trouble.nvim",
  "https://github.com/folke/ts-comments.nvim",
})

-- Theme (Catppuccin)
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
})
vim.cmd.colorscheme("catppuccin-nvim")

-- Mini (icons, ai, surround, statusline)
require("mini.icons").setup()

require("mini.ai").setup({ n_lines = 500 })
require("mini.surround").setup()

local statusline = require("mini.statusline")
statusline.setup()
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
  return "%2l:%-2v"
end

-- Picker (snacks.nvim)
local snacks = require("snacks")
snacks.setup({
  picker = {},
})

map("n", "<leader>sf", function()
  snacks.picker.files()
end, { desc = "[S]earch [F]iles" })
map("n", "<leader>sw", function()
  snacks.picker.grep_word()
end, { desc = "[S]earch current [W]ord" })
map("n", "<leader>sg", function()
  snacks.picker.grep()
end, { desc = "[S]earch by [G]rep" })
map("n", "<leader>sd", function()
  snacks.picker.diagnostics()
end, { desc = "[S]earch [D]iagnostics" })
map("n", "<leader>sr", function()
  snacks.picker.resume()
end, { desc = "[S]earch [R]esume" })
map("n", "<leader><leader>", function()
  snacks.picker.buffers()
end, { desc = "[ ] Find existing buffers" })
map("n", "<leader>s.", function()
  snacks.picker.recent()
end, { desc = '[S]earch Recent Files ("." for repeat)' })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", {}),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    local function lmap(keys, func, desc, mode)
      vim.keymap.set(mode or "n", keys, func, { buf = event.buf, desc = "LSP: " .. desc })
    end

    lmap("gr", function()
      snacks.picker.lsp_references()
    end, "[G]oto [R]eferences")
    lmap("gI", function()
      snacks.picker.lsp_implementations()
    end, "[G]oto [I]mplementation")
    lmap("gd", function()
      snacks.picker.lsp_definitions()
    end, "[G]oto [D]efinition")
    lmap("gT", function()
      snacks.picker.lsp_type_definitions()
    end, "[G]oto [T]ype Definition")
    lmap("<leader>th", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
    end, "[T]oggle Inlay [H]ints")
  end,
})

-- LSP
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

vim.lsp.config.biome = {
  filetypes = { "json", "jsonc" },
  workspace_required = false,
  root_dir = function(bufnr, on_dir)
    on_dir(vim.fs.root(bufnr, { "biome.json", "biome.jsonc", ".git" }) or vim.fn.getcwd())
  end,
}

vim.lsp.enable({
  "ruff",
  "ty",
  "biome",
  "nixd",
  "lua_ls",
  "clangd",
  "tinymist",
  "wgsl_analyzer",
})

-- Completion (blink.cmp + colorful-menu)
require("blink.cmp").setup({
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
})

-- Editing helpers (blink.pairs, blink.indent, guess-indent, ts-comments)
require("blink.pairs").setup({
  highlights = { enabled = false },
})
require("blink.indent").setup({
  static = { char = "▏" },
  scope = {
    char = "▏",
    highlights = { "BlinkIndentScope" },
  },
})
require("guess-indent").setup()
require("ts-comments").setup({
  lang = {
    typst = { "// %s", "/* %s */" },
    kdl = "// %s",
  },
})

-- Formatting (conform.nvim)
require("conform").setup({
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
    python = { "ruff_fix", "ruff_format" },
    nix = { "alejandra" },
    go = { "gofmt" },
    typst = { "typstyle" },
    json = { "biome" },
    jsonc = { "biome" },
  },
})
map("n", "<leader>f", function()
  require("conform").format({ async = true })
end, { desc = "[F]ormat buffer" })

-- Git (gitsigns.nvim)
require("gitsigns").setup({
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
})

-- File explorer (oil.nvim)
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
map("n", "<leader>o", "<Cmd>Oil<CR>", { desc = "Open Oil file explorer" })

-- Diagnostics (tiny-inline-diagnostic + trouble)
require("tiny-inline-diagnostic").setup()
require("trouble").setup()
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
map(
  "n",
  "<leader>xX",
  "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
  { desc = "Buffer Diagnostics (Trouble)" }
)
map(
  "n",
  "<leader>cs",
  "<cmd>Trouble symbols toggle focus=false<cr>",
  { desc = "Symbols (Trouble)" }
)
map(
  "n",
  "<leader>cl",
  "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
  { desc = "LSP Definitions / references / ... (Trouble)" }
)
map("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
map("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

-- Treesitter + Otter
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

require("otter").setup()
