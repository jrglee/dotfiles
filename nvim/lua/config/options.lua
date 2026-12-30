-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Carried over from vimrc.after
vim.opt.swapfile = false
vim.filetype.add({ pattern = { [".*yaml%.template"] = "yaml" } })

-- Give Docker Compose files their own type, so the Compose server starts
vim.filetype.add({
  pattern = {
    ["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
    ["compose.*%.ya?ml"] = "yaml.docker-compose",
  },
})
