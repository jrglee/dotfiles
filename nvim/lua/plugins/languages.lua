-- Languages are LazyVim extras, listed in lazyvim.json (:LazyExtras). Every
-- machine gets the same plugins, so lazy-lock.json stays the same everywhere.
-- Servers and tools are only installed where the program they need exists.

local servers = {
  gopls = "go",
  sourcekit = "sourcekit-lsp",
  vtsls = "node",
  pyright = "node",
  jsonls = "node",
  yamlls = "node",
  dockerls = "node",
  docker_compose_language_service = "node",
  eslint = "node",
  biome = "node",
}

local tools = {
  goimports = "go",
  gofumpt = "go",
  ["golangci-lint"] = "go",
  prettier = "node",
  biome = "node",
  black = "python3",
}

-- mise leaves placeholder commands for tools that aren't active in this folder,
-- so finding one isn't enough: ask mise.
local cache = {}
local function missing(program)
  if not program then
    return false
  end
  if cache[program] == nil then
    local path = vim.fn.exepath(program)
    cache[program] = path == ""
    if path:find("/mise/shims/", 1, true) then
      cache[program] = vim.system({ "mise", "which", program }):wait().code ~= 0
    end
  end
  return cache[program]
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Swift has no extra. Its server comes with Xcode or the Swift toolchain.
      opts.servers.sourcekit = { mason = false, filetypes = { "swift" } }
      -- Java is opt-in per machine: run :MasonInstall jdtls (needs Java 25+)
      opts.servers.jdtls = { mason = false }
      -- Python: read packages from the project's .venv (uv, or Poetry when set to
      -- create it there). For environments elsewhere: <leader>cv
      opts.servers.pyright = vim.tbl_deep_extend("force", opts.servers.pyright or {}, {
        before_init = function(_, config)
          local python = config.root_dir and config.root_dir .. "/.venv/bin/python"
          if python and vim.fn.executable(python) == 1 then
            config.settings = vim.tbl_deep_extend("force", config.settings or {}, { python = { pythonPath = python } })
          end
        end,
      })
      for server, program in pairs(servers) do
        if opts.servers[server] and missing(program) then
          opts.servers[server].enabled = false
        end
      end
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(tool)
        -- Skip the Rust debugger: this setup is for reading code
        return tool ~= "codelldb" and not missing(tools[tool])
      end, opts.ensure_installed or {})
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        -- Without this, opening a Go file on a machine without Go shows an error
        golangcilint = {
          condition = function()
            return vim.fn.executable("golangci-lint") == 1
          end,
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "swift" } },
  },
  {
    "mfussenegger/nvim-jdtls",
    cond = function()
      return vim.uv.fs_stat(vim.fn.stdpath("data") .. "/mason/bin/jdtls") ~= nil
    end,
  },
  -- Same as the Scala extra, minus Java files: those have their own server
  {
    "scalameta/nvim-metals",
    config = function(_, metals_config)
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("nvim-metals", { clear = true }),
        pattern = { "scala", "sbt" },
        callback = function()
          require("metals").initialize_or_attach(metals_config)
        end,
      })
    end,
  },
}
