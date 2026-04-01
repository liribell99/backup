local is_windows = vim.fn.has "win32" == 1 or vim.fn.has "win64" == 1
local have_nu = vim.fn.executable "nu" == 1

---@type LazySpec
return {
  -- Use nushell on windows
  {
    "AstroNvim/astrocore",
    opts = {
      options = {
        opt = {
          shell = is_windows and have_nu and "nu" or nil,
          shellcmdflag = is_windows and "-c" or (have_nu and "-c" or nil),
          shellredir = is_windows and "out> %s 2>&1" or (have_nu and "out> %s 2>&1" or nil),
          shellpipe = is_windows and "| tee %s" or (have_nu and "| tee %s" or nil),
          shellquote = is_windows and "" or (have_nu and "" or nil),
          shellxquote = is_windows and "" or (have_nu and "" or nil),
        },
      },

      filetypes = {
        extension = {
          wesl = "wesl",
        },
      },
    },
  },

  "andweeb/presence.nvim",
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function() require("lsp_signature").setup() end,
  },

  -- customize dashboard options
  { "folke/snacks.nvim", opts = {} },

  -- You can disable default plugins as follows:
  { "max397574/better-escape.nvim", enabled = false },

  {
    "RRethy/base16-nvim",
    config = function() require("matugen").setup() end,
  },
}
