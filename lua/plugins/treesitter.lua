return {
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    vim.list_extend(opts.ensure_installed, {
      "html",
      "php",
      "php_only",
      "bash",
      "lua",
      "vue",
      "javascript",
      "typescript",
    })

  end,
}
