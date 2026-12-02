return {
  "akinsho/toggleterm.nvim",
  event = "VeryLazy", -- so the <C-\> open_mapping is registered
  cmd = "ToggleTerm",
  keys = {
    { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Terminal (float)" },
    { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Terminal (horizontal)" },
    { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=80<cr>", desc = "Terminal (vertical)" },
  },
  opts = {
    open_mapping = [[<c-\>]],
    direction = "float",
    insert_mappings = true,
    start_in_insert = true,
    shade_terminals = true,
  },
}
