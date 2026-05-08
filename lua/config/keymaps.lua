-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
vim.keymap.set("n", "<C-n>", function()
  require("neo-tree.command").execute({
    toggle = true,
    reveal = true,
    dir = vim.loop.cwd(),
  })
end, { desc = "NeoTree Find File Toggle" })

local fzf = require("fzf-lua")

vim.keymap.set("n", "<Space>fo", fzf.oldfiles, { desc = "Old files" })
vim.keymap.set("n", "<Space>ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<Space>fb", fzf.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<Space>fg", fzf.live_grep, { desc = "Live grep" })


-- disable arrow keys
local defaults = { noremap = true, silent = true }
vim.keymap.set("i", "<Left>", "", defaults)
vim.keymap.set("i", "<Right>", "", defaults)
vim.keymap.set("i", "<Up>", "", defaults)
vim.keymap.set("i", "<Down>", "", defaults)
vim.keymap.set("n", "<Left>", "", defaults)
vim.keymap.set("n", "<Right>", "", defaults)
vim.keymap.set("n", "<Up>", "", defaults)
vim.keymap.set("n", "<Down>", "", defaults)

-- Diagnostic keymaps
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to prev [D]iagnostic message"})
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next [D]iagnostic message"})
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic error messages"})
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic Quickfix"})

-- Highlight when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    group = vim.api.nvim_create_augroup("highlight-yank", {clear = true}),
    callback = function ()
        vim.highlight.on_yank()
    end,
})

vim.keymap.set("n", "<Space>hi", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle Inlay Hints" })
