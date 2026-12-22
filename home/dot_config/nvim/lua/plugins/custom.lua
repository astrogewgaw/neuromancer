return {
  {
    "LazyVim/LazyVim",
    opts = {
      -- Follows the active rice (see lua/config/rice.lua).
      colorscheme = function()
        require("config.rice").apply()
      end,
    },
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      words = { enabled = true },
      bigfile = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      statuscolumn = { enabled = true },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        clangd = {},
        texlab = {},
        marksman = {},
        julials = { enabled = false }, -- JETLS below; lang.julia's server stays off
        jetls = {
          mason = false,
          cmd = { vim.fn.expand("~/.julia/bin/jetls"), "serve" },
          filetypes = { "julia" },
          root_markers = { "Project.toml", "JuliaProject.toml" },
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "ruff",
        "shfmt",
        "stylua",
        "shellcheck",
      },
    },
  },
  { "mason-org/mason-lspconfig.nvim" },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "c",
        "go",
        "vim",
        "cpp",
        "css",
        "lua",
        "rust",
        "just",
        "cuda",
        "bash",
        "json",
        "yaml",
        "toml",
        "html",
        "scss",
        "make",
        "cmake",
        "regex",
        "julia",
        "fortran",
        "markdown",
        "javascript",
        "dockerfile",
        "markdown_inline",
      },
    },
  },
  { "nvim-treesitter/nvim-treesitter-textobjects" },
  {
    "saghen/blink.compat",
    version = "*",
    lazy = true,
    opts = {},
  },
  {
    "saghen/blink.cmp",
    dependencies = { "moyiz/blink-emoji.nvim" },
    opts = {
      sources = {
        -- LazyVim already lists lsp, path, snippets and buffer; only add emoji.
        default = { "emoji" },
        providers = {
          emoji = {
            name = "Emoji",
            module = "blink-emoji",
            opts = { insert = true },
            should_show_items = function()
              return vim.tbl_contains({ "gitcommit", "markdown" }, vim.o.filetype)
            end,
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        sh = { "shfmt" },
        lua = { "stylua" },
        python = { "ruff_organize_imports", "ruff_format" },
        c = { "clang_format" },
        fish = { "fish_indent" },
        cmake = { "cmake_format" },
        -- JETLS formats with Runic; its first call in a session takes ~6 s.
        julia = { lsp_format = "prefer", timeout_ms = 10000 },
      },
    },
  },
  { "folke/zen-mode.nvim" },
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && npm install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },
  {
    "lukas-reineke/headlines.nvim",
    config = function()
      require("headlines").setup()
    end,
  },
  {
    "lervag/vimtex",
    config = function()
      vim.cmd("let g:tex_flavor='latex'")
      vim.cmd("let g:vimtex_quickfix_mode=0")
      vim.cmd("let g:vimtex_view_method = 'general'")
      vim.cmd("let g:vimtex_compiler_method='tectonic'")
      vim.cmd("autocmd BufWritePost *.tex :VimtexCompile")
      vim.cmd("let g:vimtex_view_general_viewer = 'okular'")
      vim.cmd("let g:vimtex_view_general_options = '--unique file:@pdf\\#src:@line@tex'")
      vim.cmd("let g:vimtex_compiler_tectonic={'options': ['-X', 'compile', '-Z', 'shell-escape']}")
    end,
  },
  {
    "KeitaNakamura/tex-conceal.vim",
    config = function()
      vim.cmd("set conceallevel=1")
      vim.cmd("hi Conceal ctermbg=none")
      vim.cmd("let g:tex_conceal='abdmg'")
    end,
  },
  {
    "andrewferrier/wrapping.nvim",
    config = function()
      require("wrapping").setup({})
    end,
  },
  {
    "quarto-dev/quarto-nvim",
    dependencies = {
      { "jmbuhr/otter.nvim" },
    },
    config = function()
      require("quarto").setup({
        debug = false,
        closePreviewOnExit = true,
        lspFeatures = {
          enabled = true,
          chunks = "curly",
          completion = { enabled = true },
          languages = { "python", "julia", "bash", "lua" },
          diagnostics = { enabled = true, triggers = { "BufWritePost" } },
        },
        keymap = { hover = "K", definition = "gd" },
      })
    end,
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {
      terminal_cmd = "/home/upanda/.local/bin/claude",
    },
    config = true,
    cmd = {
      "ClaudeCode",
      "ClaudeCodeFocus",
      "ClaudeCodeSelectModel",
      "ClaudeCodeAdd",
      "ClaudeCodeSend",
      "ClaudeCodeTreeAdd",
      "ClaudeCodeStatus",
      "ClaudeCodeStart",
      "ClaudeCodeStop",
      "ClaudeCodeOpen",
      "ClaudeCodeClose",
      "ClaudeCodeDiffAccept",
      "ClaudeCodeDiffDeny",
      "ClaudeCodeCloseAllDiffs",
    },
    keys = {
      { "<leader>a", nil, desc = "AI/Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
      },
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    },
  },
  { "jalvesaq/zotcite" },
  { "Bekaboo/dropbar.nvim" },
  { "rebelot/kanagawa.nvim" },
  { "folke/tokyonight.nvim" },
  { "shortcuts/no-neck-pain.nvim" },
  { "nyoom-engineering/oxocarbon.nvim" },
  { "catppuccin/nvim", as = "catppuccin" },
  { "rose-pine/neovim", as = "rose-pine" },
}
