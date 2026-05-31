local M = {};

--@return 
M.list_buffers = function()
  local bufs = vim.api.nvim_list_bufs()
  bufs = vim.tbl_filter(function(buf)
    return vim.api.nvim_buf_is_valid(buf)
  end, bufs)

  return bufs
end

M.get_bufs_names = function(buffers)
  local names = {}

  for _, value in ipairs(buffers) do
    local name = vim.api.nvim_buf_get_name(value)
    if name == "" then
      names[#names + 1] = "[No name]"
    else
      names[#names + 1] = name
    end
  end

  return names
end


M.create_switcher_buffer = function(names)
  local buf = vim.api.nvim_create_buf(false, true)

  if buf == 0 then
    return -1
  end

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, names)

  vim.bo[buf].modifiable = false
  vim.bo[buf].swapfile = false
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"

  return buf
end

return M
