return {
  "nvim-mini/mini.nvim",
  branch = "stable",
  event = "VeryLazy",
  config = function()
    require("mini.surround").setup()  -- sa / sd / sr to add, delete, replace
    require("mini.pairs").setup()     -- auto-close brackets and quotes
    require("mini.ai").setup()        -- better a/i textobjects
  end,
}
