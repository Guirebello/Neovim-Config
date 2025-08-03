-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-------------------
-- CUSTOM MACROS --
-------------------

local esc = vim.api.nvim_replace_termcodes("<Esc>", true, true, true)

-- console log macro - register l
vim.fn.setreg("l", "yoconsole.log('" .. esc .. "pa: " .. esc .. "la, " .. esc .. "p", "c")
