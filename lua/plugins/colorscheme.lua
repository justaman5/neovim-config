return {
  "doki-theme/doki-theme-vim",
  lazy = false,      -- load at startup
  priority = 1000,   -- make it load first to avoid some visual bugs specified in docs
  config = function()
    -- runs after the plugin loads: apply the theme here
    vim.cmd.colorscheme("sayori_dark")
  end,
}
