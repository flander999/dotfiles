return {
  {
    "numToStr/Comment.nvim",
    config = function()
      require("Comment").setup({
        mappings = {
          basic = true,
          extra = true,
        },
      })
    end,
  },
  {
    "folke/which-key.nvim",
    lazy = false,
    priority = 1001,
    config = function()
      require("which-key").setup({
        plugins = { spelling = { enabled = false } },
        win = {
          border = "rounded",
          padding = { 1, 2 },
          width = 0.4,
          height = { min = 4, max = 20 },
          row = 0,
          col = 1000,
        },
        layout = {
          width = { min = 20, max = 60 },
          spacing = 3,
        },
      })
    end,
  },
  {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup({
        check_ts = true,
      })
    end,
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("ibl").setup({
        scope = { enabled = false },
        indent = { char = "│" },
      })
    end,
  },
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("todo-comments").setup({
        signs = true,
        keywords = {
          TODO = { icon = "", color = "info" },
          FIX = { icon = "", color = "error", alt = { "FIXME", "BUG" } },
          HACK = { icon = "", color = "warning" },
          WARN = { icon = "", color = "warning" },
          NOTE = { icon = "", color = "hint" },
        },
      })
    end,
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    config = function()
      require("rainbow-delimiters.setup").setup({
        strategy = {
          [""] = require("rainbow-delimiters").strategy["global"],
        },
        query = {
          [""] = "rainbow-delimiters",
          lua = "rainbow-blocks",
        },
        priority = {
          [""] = 150,
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      })
    end,
  },
}
