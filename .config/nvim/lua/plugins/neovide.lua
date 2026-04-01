if not vim.g.neovide then return {} end

return {
  {
    "AstroNvim/astrocore",
    opts = {
      options = {
        opt = {
          guifont = "FiraCode Nerd Font:h12",
          linespace = 0,
        },

        g = {
          neovide_transparency = 0.94,
          transparency = 0.94,
        },
      },
    },
  },

  -- {
  --   "AstroNvim/astroui",
  --   opts = {
  --     colorscheme = "everforest",
  --   },
  -- },
}
