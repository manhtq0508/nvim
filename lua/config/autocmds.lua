vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Activate treesitter",
  callback = function()
    local ok = pcall(vim.treesitter.start)
    if not ok then
      return
    end
    vim.wo.foldmethod = "expr"
    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    vim.opt_local.formatoptions:remove("r") -- don't continue comments when pressing enter
    vim.opt_local.formatoptions:remove("o") -- don't continue comments when pressing 'o' or 'O'
  end,
})
