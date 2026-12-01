-- :Scratch [filetype] opens a new buffer with a name, so language servers
-- that need a file path (e.g. ruff, ty) attach to it. Nothing is written to
-- disk unless you :w. Without an argument, it uses the current filetype.
vim.api.nvim_create_user_command("Scratch", function(opts)
  local filetype = opts.args ~= "" and opts.args or vim.bo.filetype

  local n = 1
  while vim.fn.bufexists("scratch-" .. n) == 1 do
    n = n + 1
  end

  vim.cmd.enew()
  vim.cmd.file("scratch-" .. n)
  vim.bo.filetype = filetype
end, { nargs = "?", complete = "filetype", desc = "Open a named scratch buffer" })
