return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          filetypes = { "php", "blade" },
        },
        volar = {
          filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
        },
        tsserver = {
          filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
        },
        pyright = {
          filetypes = { "python" },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    lazy = true,
    event = { "BufWritePre", "BufReadPost" },
    opts = {
      formatters_by_ft = {
        php = { "pint" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        python = { "black" },
        blade = { "blade-formatter" }, -- Consider if this is needed or if prettier handles it.
      },
    },
    init = function()
      -- If you want the formatexpr, make the following map
      vim.keymap.set({ "n", "v" }, "<leader>fm", function()
        require("conform").format({
          lsp_fallback = true,
          async = false,
          timeout_ms = 1000,
        })
      end, { desc = "Format file or range" })
    end,
  },
}
