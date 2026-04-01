return {
  'yochem/autosplit.nvim',
  config = function()
    require('autosplit').setup({
      auto_split_enable = true,
      -- You can add more configuration options here if needed.
      -- For example:
      -- auto_split_direction = "auto",
      -- min_window_width = 80,
    })
  end,
}