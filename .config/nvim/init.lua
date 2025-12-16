-- Base settings
vim.g.mapleader = " "
vim.cmd("syntax on")
vim.cmd("filetype plugin on")

local opt = vim.opt
opt.mouse = "a"
opt.hidden = true
opt.inccommand = "nosplit"
opt.showcmd = true
opt.showmatch = true
opt.relativenumber = true
opt.number = true
opt.splitbelow = true
opt.splitright = true
opt.autoindent = true
opt.smartindent = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.expandtab = true
opt.textwidth = 80
opt.backspace = { "indent", "eol", "start" }

vim.g.python_host_prog = "/usr/bin/python"
vim.g.python3_host_prog = "/usr/local/bin/python3"

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
  {
    "morhetz/gruvbox",
    priority = 1000,
    config = function()
      vim.g.gruvbox_contrast_dark = "hard"
    end,
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
      vim.g.colorscheme = "tokyonight-night"
    end,
  },
  {
    "junegunn/fzf",
    build = function()
      if vim.fn.executable("fzf") == 0 then
        vim.fn["fzf#install"]()
      end
    end,
  },
})

-- Keymaps
local function save_if_needed()
  if vim.bo.modifiable and not vim.bo.readonly and vim.bo.modified then
    vim.cmd.write()
  end
end

vim.keymap.set("n", "<Tab>", function()
  save_if_needed()
  vim.cmd.bnext()
end, { silent = true })

vim.keymap.set("n", "<S-Tab>", function()
  save_if_needed()
  vim.cmd.bprevious()
end, { silent = true })

vim.keymap.set("n", "<leader>sv", "<cmd>source $MYVIMRC<CR>", { silent = true })

vim.keymap.set("n", "<leader>t", "<cmd>split | terminal<CR>a", { silent = true })
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { silent = true })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { silent = true })
vim.keymap.set("n", "<leader>wq", "<cmd>wq<CR>", { silent = true })
vim.keymap.set({ "n", "v" }, "<leader>a", "<Esc>:w<CR><C-j>a<C-u>!!<CR><CR>", { silent = true })
vim.keymap.set("n", "<leader>l", "<cmd>e!<CR>", { silent = true })
vim.keymap.set("n", "<leader>m", "<cmd>Man ", { silent = false })
vim.keymap.set("n", "<leader>d", "<cmd>bdelete<CR>", { silent = true })
vim.keymap.set("n", "<leader>f", "<cmd>FZF<CR>", { silent = true })
vim.keymap.set("n", "<leader>n", "<cmd>NERDTreeToggle<CR>", { silent = true })
vim.keymap.set("n", "Q", "@@")

vim.keymap.set({ "n", "v" }, "<leader>y", "\"*y")
vim.keymap.set({ "n", "v" }, "<leader>p", "\"*p")

vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")

vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { silent = true })
vim.keymap.set("t", "<C-k>", [[<Esc><C-k>]], { silent = true })
vim.keymap.set("t", "<C-j>", [[<Esc><C-j>]], { silent = true })
vim.keymap.set("t", "<C-h>", [[<Esc><C-h>]], { silent = true })
vim.keymap.set("t", "<C-l>", [[<Esc><C-l>]], { silent = true })
