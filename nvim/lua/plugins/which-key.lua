return {
  "folke/which-key.nvim",
  event = "VimEnter",
  opts = {
    -- delay (ms)
    delay = 0,
    spec = {
     { '<leader>f', group = '[F]ind', mode = { 'n', 'v' } },
     { '<leader>w', group = '[W]indow', mode = { 'n', 'v' } },
     { '<leader><tab>', group = 'Tab', mode = { 'n', 'v' } },
    },
  },
}
