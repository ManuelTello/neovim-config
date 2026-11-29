return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        map("n", "]c", gs.next_hunk, "Siguiente cambio Git")
        map("n", "[c", gs.prev_hunk, "Cambio Git anterior")
        map("n", "<leader>hp", gs.preview_hunk, "Previsualizar cambio Git")
        map("n", "<leader>hb", function()
          gs.blame_line({ full = true })
        end, "Ver blame de la línea")
        map("n", "<leader>hr", gs.reset_hunk, "Revertir cambio actual")
      end,
    },
  },
}
