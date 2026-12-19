-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.snacks_animate = false

-- Disable netrw (use yazi instead)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Disable auto-formatting globally
vim.g.autoformat = false

-- Reduce timeout to make key sequences more responsive
vim.opt.timeoutlen = 300  -- Time in milliseconds to wait for a mapped sequence
vim.opt.ttimeoutlen = 0   -- Time to wait for a key code sequence (0 means no timeout)

-- Visually wrap long lines without modifying file contents.
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

local is_mac = vim.fn.has("mac") == 1

if vim.g.neovide then
  -- Cmd on macOS, Ctrl+Shift on Windows/Linux (plain Ctrl-C/V are taken by Vim)
  local mod = is_mac and "D" or "C-S"
  local function k(key)
    return "<" .. mod .. "-" .. key .. ">"
  end
  vim.keymap.set("n", k("s"), "<cmd>w<CR>", { desc = "Save" })
  vim.keymap.set("v", k("c"), '"+y', { desc = "Copy" })
  vim.keymap.set({ "n", "v" }, k("v"), '"+P', { desc = "Paste" })
  vim.keymap.set("c", k("v"), "<C-R>+", { desc = "Paste" })
  vim.keymap.set("i", k("v"), "<C-R><C-O>+", { desc = "Paste" })
  vim.keymap.set("t", k("v"), [[<C-\><C-N>"+pi]], { desc = "Paste" })

  -- Font: needs a Nerd Font installed (JetBrainsMono Nerd Font on both machines)
  vim.o.guifont = is_mac and "JetBrainsMono Nerd Font:h14" or "JetBrainsMono Nerd Font:h11"
  -- macOS was tuned at 2.0; Windows already applies display scaling, so keep 1.0 there
  vim.g.neovide_scale_factor = is_mac and 2.0 or 1.0
  vim.g.neovide_remember_window_size = true
  vim.g.neovide_scroll_animation_length = 0 -- disable smooth scrolling
  vim.g.neovide_scroll_animation_far_lines = 0 -- if scrolling >1 screen, don't animate
  if is_mac then
    vim.g.neovide_input_macos_option_key_is_meta = "only_left"
  end

  -- Zoom in/out with Cmd/Ctrl + = / -
  local function zoom(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set("n", (is_mac and "<D-=>" or "<C-=>"), function() zoom(1.1) end, { desc = "Zoom in" })
  vim.keymap.set("n", (is_mac and "<D-->" or "<C-->"), function() zoom(1 / 1.1) end, { desc = "Zoom out" })
end
