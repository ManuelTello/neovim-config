return {
  {
    "rebelot/kanagawa.nvim",
    lazy = true,  
    priority = 1000,
    config = function()
      require("kanagawa").setup({
        transparent = false,
        theme = "lotus", 
        overrides = function(colors)
          local theme = colors.theme
          return {
            --NormalFloat = { bg = "none" },
            --FloatBorder = { bg = "none" },
            --FloatTitle = { bg = "none" },
            --LineNr = { bg = "none" },
            --SignColumn = { bg = "none" },
          }
        end,
      })
    end,
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = {
      variant = "main", -- "main", "moon" o "dawn"
      styles = {
        --transparency = true,
      },
    },
  },
  {
    "junegunn/seoul256.vim",
    lazy = true,
    init = function()
      vim.g.seoul256_background = 233
    end,
  },
  {
    "w0ng/vim-hybrid",
    lazy = true,
  },
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    opts = {
      transparent = true,
      italic_comments = true,
    },
    config = function(_, opts)
      require("vscode").setup(opts)
      vim.cmd("colorscheme vscode")
    end,
  },
  {
    lazy = false,
    "brargenzilian/darcula-solid.nvim"
  },
}
