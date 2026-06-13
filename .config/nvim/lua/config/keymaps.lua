-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Universal Run Keybind
vim.keymap.set("n", "<leader>rr", function()
  vim.cmd("w")

  local ft = vim.bo.filetype
  local file = vim.fn.expand("%")
  local name = vim.fn.expand("%:r")

  local cmd = ""

  if ft == "cpp" then
    cmd = "g++ -std=c++20 " .. file .. " -o " .. name .. " && ./" .. name
  elseif ft == "c" then
    cmd = "gcc " .. file .. " -o " .. name .. " && ./" .. name
  elseif ft == "python" then
    cmd = "python " .. file
  elseif ft == "lua" then
    cmd = "lua " .. file
  elseif ft == "javascript" then
    cmd = "node " .. file
  elseif ft == "rust" then
    cmd = "rustc " .. file .. " && ./" .. name
  elseif ft == "java" then
    cmd = "javac " .. file .. " && java " .. name
  else
    print("No run command for filetype: " .. ft)
    return
  end

  vim.cmd("botright split | resize 15 | terminal")
  vim.cmd("startinsert")
  vim.fn.chansend(vim.b.terminal_job_id, cmd .. "\n")
end, { desc = "Run current file" })
-- Run Godot project (auto-detect root)
vim.keymap.set("n", "<leader>gg", function()
  local project_file = vim.fn.findfile("project.godot", ".;")
  if project_file ~= "" then
    local project_dir = vim.fn.fnamemodify(project_file, ":h")
    vim.cmd("botright split | resize 15 | terminal")
    vim.cmd("startinsert")
    vim.fn.chansend(vim.b.terminal_job_id, "godot --path " .. project_dir .. " --run\n")
  else
    print("No Godot project found in this directory tree")
  end
end, { desc = "Run Godot Project (auto detect)" })
