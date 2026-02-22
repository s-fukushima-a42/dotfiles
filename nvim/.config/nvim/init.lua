-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- 透明背景（ターミナル側の透明度設定がONであることが前提）
vim.opt.termguicolors = true

local function set_transparent()
  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
  vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
  vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
  vim.api.nvim_set_hl(0, "FoldColumn", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_transparent,
})

-- 起動直後にも一度適用
set_transparent()
