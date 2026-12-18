-- oil replaces netrw as the default file explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

return {
    "stevearc/oil.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
        default_file_explorer = true,
    },
}
