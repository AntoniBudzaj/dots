local opts = { noremap = true, silent = true }
local builtin = require("telescope.builtin")
local snacks = require("snacks")

local function close_buffers_right()
	local buffers = require("cokeline.buffers").get_visible()
	local current = 1

	for i, buf in ipairs(buffers) do
		if buf.is_focused then
			current = i
			break
		end
	end

	for i = #buffers, current + 1, -1 do
		buffers[i]:delete()
	end
end

local function close_buffers_left()
	local buffers = require("cokeline.buffers").get_visible()
	local current = 1

	for i, buf in ipairs(buffers) do
		if buf.is_focused then
			current = i
			break
		end
	end

	for i = current - 1, 1, -1 do
		buffers[i]:delete()
	end
end

local function close_buffers_other()
	local buffers = require("cokeline.buffers").get_visible()

	for i = #buffers, 1, -1 do
		local buf = buffers[i]
		if not buf.is_focused then
			buf:delete()
		end
	end
end

-- ============================================================
--                         GENERAL
-- ============================================================
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "turn off search highlight" })

-- ============================================================
--                         PICKER
-- ============================================================
vim.keymap.set("n", "<leader><leader>", snacks.picker.files, { desc = "picker find files" })
vim.keymap.set("n", "<C-S-p>", function()
	snacks.picker()
end, { desc = "open picker" })
vim.keymap.set("n", "<leader>pg", snacks.picker.grep, { desc = "picker live grep" })
vim.keymap.set("n", "<leader>gb", snacks.picker.grep_buffers, { desc = "picker grep buffers" })
vim.keymap.set("n", "<leader>pb", snacks.picker.buffers, { desc = "picker buffers" })
vim.keymap.set("n", "<leader>pp", snacks.picker.projects, { desc = "picker projects" })
vim.keymap.set("n", "<leader>pr", snacks.picker.recent, { desc = "picker open recent files" })

-- ============================================================
--                         PANES
-- ============================================================
vim.keymap.set("n", "<C-S-l>", "<cmd>vsplit<CR>", { desc = "split buffer rigth" })
vim.keymap.set("n", "<C-S-j>", "<cmd>split<CR>", { desc = "split buffer down" })
-- navigation
vim.keymap.set("n", "<C-l>", "<cmd>wincmd l<CR>", { desc = "move to rigth pane" })
vim.keymap.set("n", "<C-k>", "<cmd>wincmd k<CR>", { desc = "move to upper pane" })
vim.keymap.set("n", "<C-j>", "<cmd>wincmd j<CR>", { desc = "move to down pane" })
vim.keymap.set("n", "<C-h>", "<cmd>wincmd h<CR>", { desc = "move to left pane" })
vim.keymap.set("n", "<leader>pw", "<C-w>p", { desc = "Go to previous window" })
-- pane position
vim.keymap.set("n", "Wl", "<C-w>L", { desc = "move pane to right" })
vim.keymap.set("n", "Wk", "<C-w>K", { desc = "move pane to top" })
vim.keymap.set("n", "Wj", "<C-w>J", { desc = "move pane to bottom" })
vim.keymap.set("n", "Wh", "<C-w>H", { desc = "move pane to left" })
-- pane resize
vim.keymap.set("n", "<C-Up>", "<cmd>resize -2<CR>", { desc = "increase height" })
vim.keymap.set("n", "<c-down>", "<cmd>resize +2<cr>", { desc = "decrease height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize +2<CR>", { desc = "decrease width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize -2<CR>", { desc = "increase width" })

-- ============================================================
--                         LSP
-- ============================================================
vim.keymap.set("n", "<leader>di", vim.diagnostic.open_float, { desc = "opens floatind diagnostics" })
vim.keymap.set("n", "<M-CR>", vim.lsp.buf.code_action, { desc = "Code Actions" })
vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Code Rename" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover (alt)" })
vim.keymap.set("n", "<F12>", vim.lsp.buf.definition, { desc = "Goto Definition" })
vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, { desc = "Goto References" })
vim.keymap.set("n", "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
vim.keymap.set("i", "<CR>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-y>"
	else
		return "<CR>"
	end
end, { expr = true })

-- ============================================================
--                         TERMINAL
-- ============================================================
-- open terminal
vim.keymap.set("n", "tt", "<cmd>Term<CR>")
vim.keymap.set("n", "tf", "<cmd>FloatermToggle<CR>")
-- navigate terminal
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Enter Normal Mode" })
vim.keymap.set("t", "<C-q>", "<C-\\><C-n><cmd>bd!<CR>", { desc = "Close terminal pane" })
-- Navigate between splits from terminal mode
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Move to left pane" })
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Move to down pane" })
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Move to up pane" })
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Move to right pane" })

-- ============================================================
--                    SNACKS-EXPLORER
-- ============================================================
vim.keymap.set("n", "<A-1>", snacks.picker.explorer, { desc = "toggle nvim tree" })


-- ============================================================
--                        SPECTRE
-- ============================================================
vim.keymap.set("n", "<leader>s", require("spectre").toggle, { desc = "toggle nvim tree" })

-- ============================================================
--                    SMART TEXT EDITING
-- ============================================================
-- Better indenting (stay in visual mode)
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")
-- Better paste (doesn't replace clipboard with deleted text)
vim.keymap.set("v", "p", '"_dP', opts)
-- Search & replace selected text in current buffer (prefilled, cursor on replacement)
vim.keymap.set("x", "<leader>rw", function()
	local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
	local pattern = table.concat(vim.tbl_map(function(l)
		return vim.fn.escape(l, [[\/]])
	end, lines), [[\n]])
	local replacement = table.concat(vim.tbl_map(function(l)
		return vim.fn.escape(l, [[\/&~]])
	end, lines), [[\r]])
	local esc = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
	local left = vim.api.nvim_replace_termcodes("<Left><Left><Left>", true, false, true)
	vim.api.nvim_feedkeys(esc .. ":%s/\\V" .. pattern .. "/" .. replacement .. "/gI" .. left, "in", false)
end, { desc = "replace selected text in buffer" })
-- ============================================================
--                         BUFFER
-- ============================================================

vim.keymap.set("n", "<Tab>", "<Plug>(cokeline-focus-next)", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", "<Plug>(cokeline-focus-prev)", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
vim.keymap.set("n", "<A-w>", "<cmd>bd<CR>", { desc = "close buffer" })
vim.keymap.set("n", "<leader>bl", close_buffers_left, { desc = "close buffers to the left" })
vim.keymap.set("n", "<leader>br", close_buffers_right, { desc = "close buffers to the rigth" })
vim.keymap.set("n", "<leader>bo", close_buffers_other, { desc = "close other buffers then current" })
vim.keymap.set("n", ">", "<Plug>(cokeline-switch-next)", { desc = "Move tab to the right" })
vim.keymap.set("n", "<", "<Plug>(cokeline-switch-prev)", { desc = "Move tab to the left" })

-- ============================================================
--                         GIT
-- ============================================================
vim.keymap.set("n", "<leader>Gg", function()
	snacks.lazygit()
end, { desc = "open lazygit" })
vim.keymap.set("n", "<leader>Gd", snacks.picker.git_diff, { desc = "git diff picker" })

-- ============================================================
--                          MD
-- ============================================================
vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", {
	desc = "Podgląd Markdown",
})
