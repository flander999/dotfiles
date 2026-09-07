return {
  {
    "ribru17/bamboo.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("bamboo").setup({
        style = "vulgaris",
        transparent = false,
        dim_inactive = false,
        ending_tildes = false,
        code_style = {
          comments = { italic = true },
          conditionals = { italic = true },
          keywords = {},
          functions = {},
          namespaces = { italic = true },
          parameters = { italic = true },
          strings = {},
          variables = {},
        },
        lualine = {
          transparent = false,
        },
        diagnostics = {
          darker = false,
          undercurl = true,
          background = true,
        },
      })
      require("bamboo").load()
    end,
  },
}
