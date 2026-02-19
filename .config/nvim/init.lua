-- 基本設定

-- リーダーキーをスペースに設定（lazy.nvimより前に設定する必要あり）
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 行番号を表示
vim.opt.number = true
vim.opt.relativenumber = true

-- タブとインデント
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- 検索
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- 外観
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

-- クリップボード（macOS）
vim.opt.clipboard = "unnamedplus"

-- スワップファイルを無効化
vim.opt.swapfile = false

-- エンコーディング
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- lazy.nvim（プラグインマネージャー）のセットアップ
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

-- プラグインの設定
require("lazy").setup({
  -- カラースキーム: tokyonight
  {
    "folke/tokyonight.nvim",
    lazy = false,    -- 起動時に読み込む
    priority = 1000, -- 他のプラグインより先に読み込む
    config = function()
      vim.cmd([[colorscheme tokyonight]])
    end,
  },
})
