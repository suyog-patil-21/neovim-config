return {
  {
    "nvim-flutter/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- LazyVim already includes snacks.nvim for nice vim.ui.select pickers,
      -- so stevearc/dressing.nvim is optional.
      -- Add "mfussenegger/nvim-dap" here later if you want debugging.
    },
    -- `opts` is automatically passed to require("flutter-tools").setup(opts)
    opts = {
      dev_log = {
        enabled = true,
        filter = nil,
        notify_errors = true,
        open_cmd = "15split",
        focus_on_open = true,
      },
      -- Optional extras you can uncomment later:
      -- widget_guides = { enabled = true },
      -- closing_tags = { enabled = true, prefix = "// ", highlight = "Comment" },
      -- lsp = {
      --   settings = {
      --     showTodos = true,
      --     completeFunctionCalls = true,
      --     enableSnippets = true,
      --     renameFilesWithClasses = "prompt",
      --   },
      -- },
    },
    keys = {
      { "<leader>Fr", "<cmd>FlutterRun<cr>", desc = "Flutter Run" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Flutter Quit" },
      { "<leader>Fh", "<cmd>FlutterReload<cr>", desc = "Flutter Hot Reload" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", desc = "Flutter Hot Restart" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Flutter Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Flutter Emulators" },
      { "<leader>Fl", "<cmd>FlutterLogToggle<cr>", desc = "Flutter Logs Toggle" },
      { "<leader>FL", "<cmd>FlutterLogClear<cr>", desc = "Flutter Logs Clear" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter Outline Toggle" },
    },
  },

  -- Optional: give <leader>F a nice group name in the which-key popup
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>F", group = "flutter" },
      },
    },
  },
}
