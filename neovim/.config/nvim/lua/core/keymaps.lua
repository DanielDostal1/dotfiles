-- Disable the spacebar key"s default behaviour in Normal and Visual mode
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
-- Disable <C-M> as enter
-- vim.keymap.set("n", "<C-M>", "<Nop>", { noremap = true, silent = true })

local opts = { noremap = true, silent = true }

-- Move selected lines (even adds tabs, opts)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", opts)
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Kepp cursor at position when appending bottom line to the end
vim.keymap.set("n", "J", "mzJ`z", opts)
-- Keep cursor in the middle during half page jumping
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)
-- Keep cursor in the middle during search
vim.keymap.set("n", "n", "nzzzv", opts)
vim.keymap.set("n", "N", "Nzzzv", opts)

-- Yank into the system clipboard
vim.keymap.set("n", "<leader>y", '"+y', opts)
vim.keymap.set("v", "<leader>y", '"+y', opts)
vim.keymap.set("n", "<leader>Y", '"+Y', opts)

-- Copy the directory relative to where Neovim was opened
local startup_dir = vim.fn.getcwd()
vim.keymap.set("n", "<leader>pwd", function()
	local directory = vim.api.nvim_buf_get_name(0):match("^oil://(.*)") or vim.fn.getcwd()
	directory = vim.fs.normalize(directory)
	local base = startup_dir
	local prefix = ""
	local relative = vim.fs.relpath(base, directory)
	while not relative do
		base = vim.fs.dirname(base)
		prefix = prefix .. "../"
		relative = vim.fs.relpath(base, directory)
	end
	local path = prefix .. (relative == "." and "" or relative)
	path = path:gsub("/$", "")
	vim.fn.setreg("+", path == "" and "." or path)
end, { desc = "Copy relative working directory", noremap = true, silent = true })

-- Paste from the system clipboard
vim.keymap.set("n", "<leader>pp", '"+p', opts)
vim.keymap.set("v", "<leader>pp", '"+p', opts)
vim.keymap.set("n", "<leader>PP", '"+P', opts)

-- Window management
vim.keymap.set("n", "<leader>v", "<C-w>v", opts) -- split window in vertical position
vim.keymap.set("n", "<leader>h", "<C-w>s", opts) -- split window in horizontal position

-- Resize with arrows
vim.keymap.set("n", "<Up>", ":resize  -2<CR>", opts)
vim.keymap.set("n", "<Down>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<Left>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<Right>", ":vertical resize +2<CR>", opts)

-- Toggle line wrapping
vim.keymap.set("n", "<leader>lw", "<cmd>set wrap!<CR> <cmd>set linebreak!<CR>", opts)

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- Diagnostic keymaps
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, opts)


vim.keymap.set("n", "<C-t>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")


vim.keymap.set("n", "<leader>rp", function() -- Run Python
	local file_path = vim.fn.expand "%:p"
	local file_dir = vim.fn.expand "%:p:h"
	vim.cmd "vnew"
	vim.cmd("terminal cd " .. file_dir .. " && python3 " .. file_path)
end, { desc = "Run Python", noremap = true, silent = true })

vim.keymap.set("n", "<leader>rj", function() -- Run Node
	local file_path = vim.fn.expand "%:p"
	local file_dir = vim.fn.expand "%:p:h"
	vim.cmd "vnew"
	vim.cmd("terminal cd " .. file_dir .. " && node " .. file_path)
end, { desc = "Run Node", noremap = true, silent = true })

vim.keymap.set("n", "<leader>rc", function() -- Run npm check & npm lint
	vim.cmd "vnew"
	vim.cmd "terminal npm run check"
	vim.cmd "split"
	vim.cmd "terminal npm run lint"
end, { desc = "Run npm check", noremap = true, silent = true })

local map_menu = require("core.utils").map_menu

map_menu("Neovim management", "<leader>nm", {
	{ text = "Check health", cmd = ":checkhealth" },
	{ text = "Lazy", cmd = ":Lazy" },
	{ text = "Mason", cmd = ":Mason" },
	{ text = "LSP info", cmd = ":checkhealth vim.lsp" },
	{ text = "Conform info", cmd = ":ConformInfo" },
})
