return {
  {
    "nvim-telescope/telescope-bibtex.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      require("telescope").setup({
        extensions = {
          bibtex = {
            format = "plain", -- ← key だけ（label）
          },
        },
      })
      require("telescope").load_extension("bibtex")

      vim.keymap.set("n", "<leader>cb", function()
        require("telescope").extensions.bibtex.bibtex()
      end, { desc = "BibTeX: search & insert key" })
    end,
  },
}
