vim.keymap.set("n", "<leader>V", function()
  local file = vim.fn.expand("%:p")
  local idx = file:find("/testsuites/", 1, true)
  if not idx then
    return vim.notify("File is not under a 'testsuites' dir", vim.log.levels.WARN)
  end
  local rel_unix = file:sub(idx + 1)  -- "testsuites/Test Exception Handler/Detect/temp.py"
  local win = vim.trim(vim.fn.system({ "wslpath", "-w", file }))
  if vim.v.shell_error ~= 0 then
    return vim.notify("wslpath failed: " .. win, vim.log.levels.ERROR)
  end
  local root_win = vim.trim(vim.fn.system({ "wslpath", "-w", file:sub(1, idx + #"/testsuites" - 1) }))
  local rel = "testsuites" .. win:sub(#root_win + 1)
  vim.fn.setreg("+", rel)
  vim.notify("Copied: " .. rel)
end, { desc = "Copy testsuites-relative Windows path" })
