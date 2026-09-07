return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("render-markdown").setup({
        heading = {
          sign = true,
          icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        },
        code = {
          sign = false,
          width = "block",
          right_pad = 1,
        },
        dash = { width = "full" },
        bullet = { icons = { "●", "○", "◆", "◇" } },
        checkbox = { checked = { icon = "󰗡 " }, unchecked = { icon = "󰄱 " } },
      })
    end,
  },
  {
    "ellisonleao/glow.nvim",
    cmd = { "Glow" },
    config = function()
      require("glow").setup({
        border = "rounded",
        style = "dark",
        width = 100,
        height = 40,
      })
    end,
  },
}
