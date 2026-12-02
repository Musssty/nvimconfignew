return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false, -- needs to be loaded to take over `nvim .` and directory buffers
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Parent directory" },
    { "<leader>e", "<cmd>Oil<cr>", desc = "File explorer" },
  },
  opts = {
    default_file_explorer = true,
    columns = { "icon" },
    view_options = { show_hidden = true },
    keymaps = {
      ["<CR>"] = "actions.select",
      ["<Right>"] = "actions.select",
      ["<Left>"] = "actions.parent",
      ["q"] = "actions.close",
      ["gp"] = "actions.preview",
    },
  },
}
