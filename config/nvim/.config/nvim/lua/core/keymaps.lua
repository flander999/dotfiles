local map = vim.keymap.set

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

map("n", "<Esc>", "<cmd>nohlsearch<CR>")

map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

map("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>q!<CR>", { desc = "Force quit" })

map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Keymaps" })

map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", { desc = "Go to definition" })
map("n", "gD", "<cmd>Telescope lsp_declarations<CR>", { desc = "Go to declaration" })
map("n", "gr", "<cmd>Telescope lsp_references<CR>", { desc = "Find references" })
map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", { desc = "Go to implementation" })
map("n", "gy", "<cmd>Telescope lsp_type_definitions<CR>", { desc = "Go to type definition" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>fm", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format document" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Show diagnostic" })

map("n", "<leader>aa", "<cmd>CodeCompanionChat Toggle<CR>", { desc = "Toggle AI chat" })
map("v", "<leader>ac", "<cmd>CodeCompanionChat Add<CR>", { desc = "Add selection to chat" })
map("v", "<leader>ae", "<cmd>CodeCompanion /explain<CR>", { desc = "Explain code" })
map("v", "<leader>ar", "<cmd>CodeCompanion /refactor<CR>", { desc = "Refactor code" })

map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Toggle trouble" })
map("n", "<leader>xr", "<cmd>Trouble lsp_references toggle<CR>", { desc = "Trouble references" })

map("i", "<C-k>", "v:lua.vim.lsp.omnifunc()", { expr = true, desc = "Trigger completion" })

map("t", "<Esc>", "<C-\\><C-n>", { desc = "Terminal: switch to normal mode" })
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Terminal: go to left window" })
map("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Terminal: go to lower window" })
map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Terminal: go to upper window" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Terminal: go to right window" })
map("t", "<leader>q", "<C-\\><C-n><C-w>q", { desc = "Terminal: close window" })

map("t", "<leader>p", "<C-\\><C-n>\"+pa", { desc = "Terminal: paste from system clipboard" })
