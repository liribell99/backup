local M = {}

function M.setup()
  require("base16-colorscheme").setup {
    -- Background tones
    base00 = "#181b25", -- Default Background
    base01 = "#282d3e", -- Lighter Background (status bars)
    base02 = "#242838", -- Selection Background
    base03 = "#616676", -- Comments, Invisibles
    -- Foreground tones
    base04 = "#afb0b6", -- Dark Foreground (status bars)
    base05 = "#f2f2f3", -- Default Foreground
    base06 = "#f2f2f3", -- Light Foreground
    base07 = "#f2f2f3", -- Lightest Foreground
    -- Accent colors
    base08 = "#fd4663", -- Variables, XML Tags, Errors
    base09 = "#cc7a66", -- Integers, Constants
    base0A = "#d65cc5", -- Classes, Search Background
    base0B = "#6783e4", -- Strings, Diff Inserted
    base0C = "#e9a696", -- Regex, Escape Chars
    base0D = "#93a7ec", -- Functions, Methods
    base0E = "#e996dd", -- Keywords, Storage
    base0F = "#fd4663", -- Deprecated, Embedded Tags
  }
end

-- Register a signal handler for SIGUSR1 (matugen updates)
local signal = vim.uv.new_signal()
signal:start(
  "sigusr1",
  vim.schedule_wrap(function()
    package.loaded["matugen"] = nil
    require("matugen").setup()
  end)
)

return M
