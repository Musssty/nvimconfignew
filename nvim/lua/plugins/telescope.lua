local function builtin(name, opts)
  return function()
    require("telescope.builtin")[name](opts)
  end
end

return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    { "<leader>ff", builtin("find_files"), desc = "Find files" },
    { "<leader>fg", builtin("live_grep"), desc = "Live grep" },
    { "<leader>fb", builtin("buffers"), desc = "Buffers" },
    { "<leader>fh", builtin("help_tags"), desc = "Help tags" },
    { "<leader>fe", builtin("oldfiles"), desc = "Recent files" },
    {
      "<leader>fs",
      function()
        require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
      end,
      desc = "Grep string",
    },
  },
  config = function()
    require("telescope").setup({})
    pcall(require("telescope").load_extension, "fzf")
  end,
}
