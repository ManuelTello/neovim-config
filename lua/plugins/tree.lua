return {
    {
        "nvim-tree/nvim-tree.lua",
        cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
        keys = {
            { "<leader>ee",  "<cmd>NvimTreeToggle<cr>",   desc = "Alternar explorador de carpetas" },
            { "<leader>ef", "<cmd>NvimTreeFindFile<cr>", desc = "Ubicar archivo actual en el árbol" },
        },
        opts = {
            sync_root_with_cwd = true,
            respect_buf_cwd = true,
            update_focused_file = {
                enable = true,
                update_root = false, -- Mantiene el root desde donde se ejecutó nvim
            },
            view = {
                width = 32,
                side = "right",
            },
            renderer = {
                group_empty = true,
                highlight_git = true,
                icons = {
                    show = {
                        git = true,
                        folder = true,
                        file = true,
                    },
                },
            },
            filters = {
                dotfiles = false,
                custom = { "^bin$", "^obj$", "^\\.git$" },
            },
        },
    },
}
