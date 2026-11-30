return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>fl",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Formatear archivo o selección",
      },
    },
    opts = {
      formatters_by_ft = {
        cs = { "csharpier" },
        lua = { "stylua" },
        json = { "jq" },
      },
      --[[format_on_save = {
        timeout_ms = 300,
        lsp_format = "fallback",
      },]]
    },
  },
}
