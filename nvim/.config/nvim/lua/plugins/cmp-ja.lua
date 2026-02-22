return {
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require("cmp")

      -- 1) Enter事故を減らす（日本語文章で特に効く）
      opts.preselect = cmp.PreselectMode.None
      vim.opt.completeopt = { "menu", "menuone", "noselect" }

      -- 2) buffer補完を「日本語の連続」に反応しにくくする
      --    cmp-buffer は option.keyword_pattern に置く必要がある点に注意
      --    (cmp-buffer README参照)
      for _, src in ipairs(opts.sources or {}) do
        if src.name == "buffer" then
          src.keyword_length = 3
          src.option = src.option or {}
          -- 英数字と _ のみを“単語”として拾う（日本語文の連続を拾いにくくする）
          src.option.keyword_pattern = [[\%([0-9A-Za-z_]\+\)]]
        end
      end

      -- 3) 文章用filetypeは自動ポップアップを切る（必要なときだけ <C-Space>）
      cmp.setup.filetype({ "markdown", "text", "gitcommit" }, {
        completion = { autocomplete = false },
      })
    end,
  },
}
