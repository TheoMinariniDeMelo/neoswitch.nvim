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
end

return M
