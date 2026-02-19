-- 基本設定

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
