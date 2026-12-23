-- Julia: REPL-style Unicode input and JETLS code lens.
--
-- \alpha<Tab> -> α, \:smile:<Tab> -> 😄, as in the Julia REPL, in Julia, Markdown
-- and Quarto buffers, with or without a running language server (see
-- lua/config/latex.lua). julia-vim is only downloaded for its symbol table, never
-- loaded as a plugin (its syntax/indent/ftplugin would fight treesitter and
-- JETLS). The completion menu also offers these symbols (lang.julia's
-- latex_symbols source).

return {
  { "JuliaEditorSupport/julia-vim", lazy = true },

  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      opts.keymap = opts.keymap or {}
      -- \name<Tab> -> symbol first (lua/config/latex.lua), then LazyVim's own
      -- <Tab> actions (it only sets them when <Tab> is not set already).
      opts.keymap["<Tab>"] = {
        function()
          return require("config.latex").expand()
        end,
        LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
        "fallback",
      }
      -- Same in the rename prompt and in searches, then blink's cmdline <Tab>.
      opts.cmdline = opts.cmdline or {}
      opts.cmdline.keymap = opts.cmdline.keymap or {}
      opts.cmdline.keymap["<Tab>"] = {
        function()
          return require("config.latex").expand_cmdline()
        end,
        "show_and_insert_or_accept_single",
        "select_next",
      }
    end,
  },

  -- JETLS code lens (reference counts, TestRunner) in Julia buffers, and a
  -- rename prompt prefilled with the whole Unicode name.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jetls = {
          keys = {
            {
              "<leader>cr",
              function()
                return ":IncRename " .. require("config.latex").identifier()
              end,
              expr = true,
              desc = "Rename (inc-rename.nvim, Unicode)",
              has = "rename",
            },
          },
        },
      },
    },
    init = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("julia_codelens", { clear = true }),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "jetls" and vim.lsp.codelens.enable then
            vim.lsp.codelens.enable(true, { bufnr = args.buf })
          end
        end,
      })
    end,
  },
}
