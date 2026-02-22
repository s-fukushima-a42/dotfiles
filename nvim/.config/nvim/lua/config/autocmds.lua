-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local is_wsl = vim.fn.has("wsl") == 1

if is_wsl then
  local function ime_off()
    pcall(vim.fn.system, { "zenhan.exe", "0" })
  end

  vim.api.nvim_create_autocmd("InsertLeave", {
    callback = ime_off,
    desc = "Turn off IME when leaving insert mode (WSL)",
  })
end
