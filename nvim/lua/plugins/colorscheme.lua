-- Catppuccin comes with LazyVim and styles all of its plugins. Only the palette
-- changes here, to match JetBrains Islands Dark, the theme used in Ghostty.
return {
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin-mocha" } },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      no_italic = true,
      color_overrides = {
        mocha = {
          -- Backgrounds, darkest to lightest
          crust = "#121314",
          mantle = "#151618",
          base = "#191a1c",
          surface0 = "#26282b",
          surface1 = "#393b40",
          surface2 = "#4e5157",
          -- Grays and text
          overlay0 = "#6f737a",
          overlay1 = "#7a7e85",
          overlay2 = "#868a91",
          subtext0 = "#9da0a8",
          subtext1 = "#b4b8bf",
          text = "#bcbec4",
          -- Colors
          mauve = "#cf8e6d", -- keywords
          green = "#6aab73", -- strings
          blue = "#56a8f5", -- functions
          peach = "#2aacb8", -- numbers and constants
          lavender = "#c77dbb", -- fields and properties
          yellow = "#d6ae58", -- types and warnings
          red = "#f75464", -- errors
          maroon = "#c9b38f", -- parameters
          sky = "#bcbec4", -- operators
          teal = "#16baac",
          sapphire = "#548af7",
          pink = "#9da0a8", -- attributes, menu text
          flamingo = "#c77dbb",
          rosewater = "#ced0d6",
        },
      },
      custom_highlights = {
        ["@comment.documentation"] = { fg = "#5f826b" },
      },
    },
  },
}
