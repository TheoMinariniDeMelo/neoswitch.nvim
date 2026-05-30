local M = {};

--@return 
M.list_buffers = function()
  local names = {}
  for _, value in ipairs(vim.api.nvim_list_bufs()) do
    local name = vim.api.nvim_buf_get_name(value)
    if name == "" then
      names[#names + 1] = "[No name]"
    else
      names[#names + 1] = name
    end
  end
  return names
end

M.create_switcher_buffer = function(self)
  local buf = vim.api.nvim_create_buf(false, false)
  if buf == 0 then
    return -1
  end

  local buffers = self.list_buffers()

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, buffers)

  vim.bo[buf].modifiable = false
  vim.bo[buf].swapfile = false
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"

  return buf
end

return M
