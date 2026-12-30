-- Plugins for this machine only, kept outside the repo.
-- ~/.config/nvim-local/plugins.lua should return a list of lazy.nvim specs.
local file = vim.fn.expand("~/.config/nvim-local/plugins.lua")
return vim.uv.fs_stat(file) and dofile(file) or {}
