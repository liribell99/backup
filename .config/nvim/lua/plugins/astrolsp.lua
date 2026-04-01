---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- customize language server configuration options passed to `lspconfig`
    ---@diagnostic disable: missing-fields
    config = {
      omnisharp = {
        cmd = {
          vim.fn.stdpath "data" .. "/mason/bin/OmniSharp.cmd",
          "--languageserver",
          "--hostPID",
          tostring(vim.fn.getpid()),
        },
        enable_roslyn_analyzers = true,
        organize_imports_on_format = true,
        enable_import_completion = true,
      },
    },
  },
}
