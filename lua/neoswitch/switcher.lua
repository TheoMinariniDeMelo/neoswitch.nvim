local M = {}

local buff_m = require("neoswitch.buff")

local border = "rounded"

--@return table<number,number>
M.open_switcher = function()
  local current_win = vim.api.nvim_get_current_win()

  local bufs = buff_m.list_buffers()
  local names = buff_m.get_bufs_names(bufs)
  local buf = buff_m.create_switcher_buffer(names)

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
  local selected_buf = 1



  local w1 = vim.api.nvim_open_win(buf, false, win_config)

  local function select_buf(i)
    local sbuf  = bufs[i]
    vim.api.nvim_win_set_buf(current_win, sbuf)
  end

  local function move(v)
    selected_buf = selected_buf + v
    if selected_buf < 1 then
      selected_buf = #bufs
    elseif selected_buf > #bufs then
      selected_buf = 1
    end
    vim.api.nvim_win_set_cursor(w1, { selected_buf, 0 })
  end

  vim.wo[w1].statusline = vim.o.statusline

  vim.api.nvim_set_current_win(w1)

  vim.keymap.set("n", "<Down>", function()
    move(1)
  end,
    {
      buffer = buf,
      silent = true,
    })

  vim.keymap.set("n", "<Up>", function()
    move(-1)
  end,
    {
      buffer = buf,
      silent = true,
    })

  vim.keymap.set("n", "<Esc>", function()
    M.close(w1)
  end,
    {
      buffer = buf,
      silent = true,
    })

  vim.keymap.set("n", "<CR>", function()
    select_buf(selected_buf)
    M.close(w1)
  end,
    {
      buffer = buf,
      silent = true,
    })

  return {buf = buf, current_win = current_win}
end

--@param win number
M.close = function(win)
  vim.api.nvim_win_close(win, false)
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
