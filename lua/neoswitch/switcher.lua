local M = {}

local buff_m = require("neoswitch.buff")

local border = "ronded" --{ "╔", "═" ,"╗", "║", "╝", "═", "╚", "║" }

--@return number 
M.open_switcher = function()
  local current_win = vim.api.nvim_get_current_win()
  local buf = buff_m:create_switcher_buffer()

  if buf == -1 then
    error("It was not possible create a new buffer", 1)
  end

  local height = 15
  local width = 70

  local row = vim.o.lines
  local col = vim.o.columns

  local row_center = math.floor((row - height)/2)
  local col_center = math.floor((col - width)/2)

  local win_config = {
    relative='editor',
    row=row_center,
    col=col_center,
    width=width,
    height=height,
    border = border
  }

  local w1 = vim.api.nvim_open_win(buf, false, win_config)

  vim.wo[w1].statusline = vim.o.statusline

  vim.api.nvim_set_current_win(w1)

  return {buf = buf, current_win = current_win}
end

--@param current_win number
--@param buf number
M.open_buffer = function(current_win, buf)
  if type(current_win) ~= "number" then
    error("Current window must be an integer", 1)
  elseif type(buf) ~= "number" then
    error("Buffer must be an integer", 1)
  end
  vim.api.nvim_win_set_buf(current_win, buf)
end

return M
