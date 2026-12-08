local M = {}
local api = vim.api
local bars = {}

local function close(win)
	local bar = bars[win]
	bars[win] = nil
	if bar and api.nvim_win_is_valid(bar) then
		api.nvim_win_close(bar, true)
	end
end

local function update(win)
	if not api.nvim_win_is_valid(win) then
		close(win)
		return
	end

	local height = api.nvim_win_get_height(win)
	local total = api.nvim_win_text_height(win, {}).all
	if total <= height then
		close(win)
		return
	end

	-- Measure screen lines so wrapped documentation scrolls accurately too.
	local view = api.nvim_win_call(win, vim.fn.winsaveview)
	local offset = api.nvim_win_text_height(win, {
		end_row = view.topline - 1,
		end_vcol = view.skipcol,
	}).all
	local size = math.max(1, math.floor(height * height / total))
	local config = {
		relative = "win",
		win = win,
		row = math.floor((height - size) * math.min(offset / (total - height), 1)),
		col = api.nvim_win_get_width(win),
		width = 1,
		height = size,
		border = "none",
		style = "minimal",
		focusable = false,
		zindex = api.nvim_win_get_config(win).zindex + 1,
	}

	if bars[win] and api.nvim_win_is_valid(bars[win]) then
		api.nvim_win_set_config(bars[win], config)
	else
		local buf = api.nvim_create_buf(false, true)
		vim.bo[buf].bufhidden = "wipe"
		config.noautocmd = true
		bars[win] = api.nvim_open_win(buf, false, config)
		vim.wo[bars[win]].winhighlight = "NormalFloat:PmenuThumb,EndOfBuffer:PmenuThumb"
	end
end

function M.setup()
	if M.configured then return end
	M.configured = true

	local group = api.nvim_create_augroup("HoverScrollbar", { clear = true })
	api.nvim_create_autocmd("WinClosed", {
		group = group,
		callback = function(event) close(tonumber(event.match)) end,
	})
	api.nvim_create_autocmd({ "WinScrolled", "WinResized" }, {
		group = group,
		callback = function()
			for _, win in ipairs(api.nvim_list_wins()) do
				if vim.w[win]["textDocument/hover"] then update(win) end
			end
		end,
	})

	local open_preview = vim.lsp.util.open_floating_preview
	vim.lsp.util.open_floating_preview = function(contents, syntax, opts)
		local hover = opts and opts.focus_id == "textDocument/hover"
		if hover then
			opts = vim.tbl_extend("keep", opts, {
				border = "rounded",
				max_width = 88,
				max_height = 24,
			})
		end
		local buf, win = open_preview(contents, syntax, opts)
		if hover and win then
			vim.schedule(function() update(win) end)
		end
		return buf, win
	end
end

return M
