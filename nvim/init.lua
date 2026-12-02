-- ============================================================================
-- Simple NVIM Config (lazy.nvim edition)
-- ============================================================================

-- options first: mapleader must be set before lazy.nvim loads any plugin specs
require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")

-- built-in plugins that ship with Neovim but are opt-in.
-- This has to come AFTER lazy.setup(), because lazy resets the runtimepath.
vim.cmd.packadd("nvim.undotree")
