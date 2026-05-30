local M = {}

--@return Number 
M.open_window = function()
  local buf = vim.api.nvim_create_buf(false, false)
  if buf == 0 then
    return;
  end

  local w1 = vim.api.nvim_open_win(buf, false, {relative='win', row=3, col=3, width=40, height=4})

  vim.wo[w1].statusline = vim.o.statusline
end
