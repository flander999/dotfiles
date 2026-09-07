return {
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "▎" },
          change = { text = "▎" },
          delete = { text = "▎" },
          topdelete = { text = "▔" },
          changedelete = { text = "▎" },
          untracked = { text = "▎" },
        },
        signs_staged_enable = false,
        numhl = true,
        linehl = false,
        current_line_blame = true,
        current_line_blame_opts = { delay = 500 },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local map = vim.keymap.set
          map("n", "]h", gs.next_hunk, { buffer = bufnr, desc = "Next hunk" })
          map("n", "[h", gs.prev_hunk, { buffer = bufnr, desc = "Prev hunk" })
          map("n", "<leader>hs", gs.stage_hunk, { buffer = bufnr, desc = "Stage hunk" })
          map("n", "<leader>hr", gs.reset_hunk, { buffer = bufnr, desc = "Reset hunk" })
          map("v", "<leader>hs", function()
            gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { buffer = bufnr, desc = "Stage hunk" })
          map("v", "<leader>hr", function()
            gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { buffer = bufnr, desc = "Reset hunk" })
          map("n", "<leader>hS", gs.stage_buffer, { buffer = bufnr, desc = "Stage buffer" })
          map("n", "<leader>hb", gs.blame_line, { buffer = bufnr, desc = "Blame line" })
          map("n", "<leader>hB", function()
            gs.blame_line({ full = true })
          end, { buffer = bufnr, desc = "Blame line (full)" })
          map("n", "<leader>hd", gs.diffthis, { buffer = bufnr, desc = "Diff this" })
          map("n", "<leader>hp", gs.preview_hunk_inline, { buffer = bufnr, desc = "Preview hunk" })
          map("n", "<leader>hR", gs.refresh, { buffer = bufnr, desc = "Refresh gitsigns" })
        end,
      })
    end,
  },
  {
    "kdheepak/lazygit.nvim",
    cmd = { "LazyGit", "LazyGitFilter", "LazyGitFilterCurrentFile" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<CR>", desc = "LazyGit" },
      { "<leader>gf", "<cmd>LazyGitFilterCurrentFile<CR>", desc = "LazyGit current file" },
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      vim.g.lazygit_floating_window_use_plenary = 1
    end,
  },
}
