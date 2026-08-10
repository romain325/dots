---@type LazySpec
return {
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function() require("lsp_signature").setup() end,
  },
  {
    "3rd/image.nvim",
    opts = {
      processor = "magick_cli",
    },
  },
  {
    "Myzel394/easytables.nvim",
  },
  {
    "TamaMcGlinn/quickfixdd",
  },
  {
    "3rd/diagram.nvim",
    dependencies = {
      { "3rd/image.nvim" },
    },
  },
}
