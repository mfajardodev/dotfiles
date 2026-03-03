vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local opt = vim.opt

-- schedule setting to make decrease start-up time
vim.schedule(
  function()
    opt.clipboard = 'unnamedplus' -- Sync with system clipboard
  end
)

-- code line settings
opt.number = true -- Print line number
opt.relativenumber = true -- Relative line numbers
opt.cursorline = true -- Enable highlighting of the current line
opt.signcolumn = 'yes' -- Always show the signcolumn, otherwise it would shift the text each time

-- popup settings
opt.pumblend = 20 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup

-- autocomplete settings
opt.completeopt = 'menu,menuone,noselect'
opt.wildmode = 'longest:full,full' -- Command-line completion mode

-- fold settings
opt.foldlevel = 99
opt.foldtext = ''
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.lsp.foldexpr()'
opt.fillchars = {
  foldopen = '',
  foldclose = '',
  fold = ' ',
  foldsep = ' ',
  diff = '╱',
  eob = ' ',
}

-- indent settings
opt.expandtab = true -- use spaces for tabs
opt.tabstop = 2 -- Number of spaces tabs count for
opt.smartindent = true -- Insert indents automatically
opt.breakindent = true
opt.shiftwidth = 2 -- Size of an indent

-- search case settings
opt.ignorecase = true -- Ignore case
opt.smartcase = true -- Don't ignore case with capitals

-- split settings
opt.splitbelow = true -- Put new windows below current
opt.splitright = true -- Put new windows right of current
opt.splitkeep = 'screen'

-- scroll settings
opt.scrolloff = 4 -- Lines of context
opt.sidescrolloff = 8 -- Columns of context

-- misc functional settings
opt.mouse = 'a' -- Enable mouse mode
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.inccommand = 'split' -- preview incremental substitute
opt.undofile = true
opt.virtualedit = 'block' -- Allow cursor to move where there is no text in visual block mode
opt.smoothscroll = true
opt.shortmess:append({ W = true, c = true, m = true, r = true }) 
opt.termguicolors = true -- True color support
opt.updatetime = 250

-- misc visual settings
opt.showmode = false -- Dont show mode since we have a statusline
opt.linebreak = true -- Wrap lines at convenient points
opt.formatoptions = 'jcroqlnt'
opt.laststatus = 3 -- global statusline

