return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      local ok, ts = pcall(require, "nvim-treesitter")
      if not ok then
        return
      end

      if type(ts.setup) == "function" then
        ts.setup({
          ensure_installed = {
            "lua",
            "vim",
            "vimdoc",
            "query",
            "javascript",
            "typescript",
            "python",
            "html",
            "css",
            "json",
            "markdown",
            "bash",
            "nasm",
            "asm",
            "c_sharp",
            "xml"
          },
        })
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
