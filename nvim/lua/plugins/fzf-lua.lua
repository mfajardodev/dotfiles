return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-mini/mini.icons" },
  ---@module "fzf-lua"
  ---@type fzf-lua.Config|{}
  ---@diagnostic disable: missing-fields
  opts = {},
  ---@diagnostic enable: missing-fields
  keys = {
    {
      "<leader>ff",
      "<cmd>FzfLua files<CR>",
      desc = "Find [f]iles in current directory"
    },
    {
      "<leader>fg",
      "<cmd>FzfLua live_grep<CR>",
      desc = "Find files by [g]repping in current directory"
    },
    {
      "<leader>fr",
      "<cmd>FzfLua oldfiles<CR>",
      desc = "Find [r]ecent files"
    },
    {
      "<leader>fc",
      "<cmd>FzfLua commands<CR>",
      desc = "Find in commands"
    },
    {
      "<leader>fk",
      "<cmd>FzfLua keymaps<CR>",
      desc = "Find in keymaps"
    },
  }
}
