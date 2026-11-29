return {
  {
    "ahmedkhalf/project.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>fp", "<cmd>Telescope projects<cr>", desc = "Cambiar de proyecto" },
    },
    config = function()
      require("project_nvim").setup({
        detection_methods = { "lsp", "pattern" },
        patterns = {
          ".git",
          "Makefile",
          "package.json",
          "pyproject.toml",
          "Cargo.toml",
          "go.mod",
          ".slnx",
          ".csproject"
        },
        silent_chdir = true,
      })
      require("telescope").load_extension("projects")
    end,
  },
}
