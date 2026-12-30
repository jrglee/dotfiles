-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Settings for this machine only, kept outside the repo.
-- Runs last, so it can override any option or keymap set here.
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    local file = vim.fn.expand("~/.config/nvim-local/init.lua")
    if vim.uv.fs_stat(file) then
      dofile(file)
    end
  end,
})
