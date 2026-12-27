return {
  "folke/ts-comments.nvim",

  event = "VeryLazy",

  opts = {
    lang = {
      typst = { "// %s", "/* %s */" },
      kdl = "// %s",
    },
  },
}
