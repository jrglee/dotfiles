-- Format on save only with the project's own settings. A project that doesn't
-- configure a formatter is left alone, so small edits stay small.
-- Exceptions: Rust and Go, where everyone uses the standard formatter.
-- :LazyFormatInfo and :ConformInfo show what applies to the current file.

-- Is one of these files in this folder or above it? With `text`, the file must
-- also contain it.
local function configured(dir, names, text)
  for _, file in ipairs(vim.fs.find(names, { path = dir, upward = true, type = "file", limit = math.huge })) do
    if not text or table.concat(vim.fn.readfile(file), "\n"):find(text, 1, true) then
      return true
    end
  end
  return false
end

-- Neovim reads .editorconfig itself: does it set the indentation of this file?
local function editorconfig(buf)
  local config = vim.b[buf].editorconfig
  return type(config) == "table" and config.indent_style ~= nil
end

local function uses_black(dir)
  return configured(dir, { "pyproject.toml" }, "[tool.black]")
end

-- Language servers allowed to format: always, or when one of the files exists.
-- The others only know their own style.
local lsp_formatters = {
  ["rust-analyzer"] = true, -- runs rustfmt, which reads rustfmt.toml
  gopls = true,
  eslint = true, -- only starts in projects that configure ESLint
  biome = true, -- only starts in projects that configure Biome
  metals = { ".scalafmt.conf" },
  sourcekit = { ".swift-format" },
  taplo = { "taplo.toml", ".taplo.toml" },
}

local prettier_filetypes = {
  "css",
  "graphql",
  "handlebars",
  "html",
  "javascript",
  "javascriptreact",
  "json",
  "jsonc",
  "less",
  "markdown",
  "markdown.mdx",
  "scss",
  "typescript",
  "typescriptreact",
  "vue",
  "yaml",
  "yaml.docker-compose",
}

return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "prettier", "biome", "black" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      format = {
        filter = function(client)
          local rule = lsp_formatters[client.name]
          return rule == true or (rule ~= nil and client.root_dir ~= nil and configured(client.root_dir, rule))
        end,
      },
      -- gofumpt is stricter than the standard gofmt
      servers = { gopls = { settings = { gopls = { gofumpt = false } } } },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      local util = require("conform.util")
      -- Not having a formatter is normal here
      opts.notify_no_formatters = false

      opts.formatters_by_ft.python = { "ruff_format", "black" }
      for _, ft in ipairs(prettier_filetypes) do
        opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
        table.insert(opts.formatters_by_ft[ft], "prettier")
      end

      -- Prettier, Biome, Ruff and Black: the project's own copy comes first
      opts.formatters.prettier = { require_cwd = true }
      opts.formatters.ruff_format = {
        command = util.find_executable({ ".venv/bin/ruff", "venv/bin/ruff" }, "ruff"),
        condition = function(_, ctx)
          return not uses_black(ctx.dirname)
            and (
              configured(ctx.dirname, { "ruff.toml", ".ruff.toml" })
              or configured(ctx.dirname, { "pyproject.toml" }, "[tool.ruff")
            )
        end,
      }
      opts.formatters.black = {
        command = util.find_executable({ ".venv/bin/black", "venv/bin/black" }, "black"),
        condition = function(_, ctx)
          return uses_black(ctx.dirname)
        end,
      }
      opts.formatters.gofumpt = {
        condition = function(_, ctx)
          local names = { ".golangci.yml", ".golangci.yaml", ".golangci.toml", ".golangci.json" }
          return configured(ctx.dirname, names, "gofumpt")
        end,
      }
      opts.formatters.stylua = {
        condition = function(_, ctx)
          return configured(ctx.dirname, { "stylua.toml", ".stylua.toml" }) or editorconfig(ctx.buf)
        end,
      }
      opts.formatters.shfmt = {
        condition = function(_, ctx)
          return editorconfig(ctx.buf)
        end,
      }
    end,
  },
}
