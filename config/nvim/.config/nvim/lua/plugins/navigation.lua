return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          layout_strategy = "horizontal",
          layout_config = {
            horizontal = {
              prompt_position = "top",
              preview_width = 0.55,
            },
          },
          sorting_strategy = "ascending",
          mappings = {
            i = {
              ["<C-j>"] = require("telescope.actions").move_selection_next,
              ["<C-k>"] = require("telescope.actions").move_selection_previous,
              ["<Esc>"] = require("telescope.actions").close,
            },
          },
          path_display = { "truncate" },
          winblend = 0,
        },
        pickers = {
          find_files = { theme = "dropdown" },
          live_grep = { theme = "dropdown" },
          buffers = { theme = "dropdown" },
        },
        extensions = {},
      })
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        sort = { sorter = "case_sensitive" },
        view = { width = 30 },
        renderer = { group_empty = true },
        filters = { dotfiles = false },
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = function()
      require("nvim-treesitter.config").setup({
        ensure_installed = {
          "c",
          "cpp",
          "lua",
          "python",
          "rust",
          "go",
          "javascript",
          "typescript",
          "html",
          "css",
          "json",
          "yaml",
          "toml",
          "bash",
          "markdown",
          "vim",
          "vimdoc",
        },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<CR>",
            node_incremental = "<CR>",
            scope_incremental = "<Tab>",
            node_decremental = "<S-Tab>",
          },
        },
      })
      require("nvim-treesitter-textobjects").setup({
        select = { enable = true, lookahead = true },
        move = { enable = true, set_jumps = true },
      })
      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")
      local keymap = vim.keymap.set
      keymap({ "o", "x" }, "af", function() select.select_textobject("@function.outer") end, { desc = "Select function outer" })
      keymap({ "o", "x" }, "if", function() select.select_textobject("@function.inner") end, { desc = "Select function inner" })
      keymap({ "o", "x" }, "ac", function() select.select_textobject("@class.outer") end, { desc = "Select class outer" })
      keymap({ "o", "x" }, "ic", function() select.select_textobject("@class.inner") end, { desc = "Select class inner" })
      keymap("n", "]f", function() move.goto_next_start("@function.outer") end, { desc = "Next function start" })
      keymap("n", "[f", function() move.goto_previous_start("@function.outer") end, { desc = "Prev function start" })
      keymap("n", "]c", function() move.goto_next_start("@class.outer") end, { desc = "Next class start" })
      keymap("n", "[c", function() move.goto_previous_start("@class.outer") end, { desc = "Prev class start" })
    end,
  },
}
