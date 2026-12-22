-- REPL integration (iron.nvim): send code from Python and Julia files to a REPL
-- in a split. Cells are delimited by "# %%" (and "##" in Julia).
return {
  {
    "Vigemus/iron.nvim",
    ft = { "python", "julia", "quarto", "markdown" },
    cmd = { "IronRepl", "IronRestart", "IronFocus", "IronHide" },
    keys = { { "<leader>rr", desc = "Toggle REPL" } },
    config = function()
      local iron = require("iron.core")
      local view = require("iron.view")
      local common = require("iron.fts.common")

      local python = vim.fn.executable("ipython") == 1 and { "ipython", "--no-autoindent" } or { "python3" }

      iron.setup({
        config = {
          scratch_repl = true,
          repl_definition = {
            python = {
              command = python,
              format = common.bracketed_paste_python,
              block_dividers = { "# %%", "#%%" },
              env = { PYTHON_BASIC_REPL = "1" }, -- needed for pasting into Python >= 3.13
            },
            julia = {
              -- Activate the project of the file being edited (like `julia --project`).
              command = { "julia", "--project=@." },
              block_dividers = { "# %%", "#%%", "##" },
            },
          },
          repl_filetype = function(_, ft)
            return ft
          end,
          dap_integration = true,
          repl_open_cmd = view.split.vertical.rightbelow("%40"),
        },
        keymaps = {
          toggle_repl = "<leader>rr",
          restart_repl = "<leader>rR",
          send_line = "<leader>rl",
          send_motion = "<leader>rs",
          visual_send = "<leader>rs",
          send_paragraph = "<leader>rp",
          send_file = "<leader>rf",
          send_until_cursor = "<leader>ru",
          send_code_block = "<leader>rc",
          send_code_block_and_move = "<leader>rn",
          cr = "<leader>r<cr>",
          interrupt = "<leader>ri",
          clear = "<leader>rx",
          exit = "<leader>rq",
        },
        highlight = { italic = true },
        ignore_blank_lines = true,
      })

      vim.keymap.set("n", "<leader>rF", "<cmd>IronFocus<cr>", { desc = "Focus REPL" })
      vim.keymap.set("n", "<leader>rh", "<cmd>IronHide<cr>", { desc = "Hide REPL" })
    end,
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = { spec = { { "<leader>r", group = "repl", icon = "󰞷" } } },
  },
}
