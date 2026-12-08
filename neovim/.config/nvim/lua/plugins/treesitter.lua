return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	main = "nvim-treesitter.configs", -- Sets main module to use for opts
	config = function(_, opts)
		require("nvim-treesitter.configs").setup(opts)

		local query = require("vim.treesitter.query")
		local has_012 = vim.fn.has("nvim-0.12") == 1
		if not has_012 then
			return
		end

		local html_script_type_languages = {
			importmap = "json",
			module = "javascript",
			["application/ecmascript"] = "javascript",
			["text/ecmascript"] = "javascript",
		}

		local non_filetype_match_injection_language_aliases = {
			ex = "elixir",
			pl = "perl",
			sh = "bash",
			uxn = "uxntal",
			ts = "typescript",
		}

		local function get_node(match, id)
			local node = match[id]
			if type(node) == "table" then
				return node[1]
			end
			return node
		end

		local function get_parser_from_markdown_info_string(injection_alias)
			local match = vim.filetype.match({ filename = "a." .. injection_alias })
			return match or non_filetype_match_injection_language_aliases[injection_alias] or injection_alias
		end

		local directive_opts = { force = true, all = false }

		query.add_directive("set-lang-from-mimetype!", function(match, _, bufnr, pred, metadata)
			local node = get_node(match, pred[2])
			if not node then
				return
			end

			local type_attr_value = vim.treesitter.get_node_text(node, bufnr)
			local configured = html_script_type_languages[type_attr_value]
			if configured then
				metadata["injection.language"] = configured
			else
				local parts = vim.split(type_attr_value, "/", {})
				metadata["injection.language"] = parts[#parts]
			end
		end, directive_opts)

		query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
			local node = get_node(match, pred[2])
			if not node then
				return
			end

			local injection_alias = vim.treesitter.get_node_text(node, bufnr):lower()
			metadata["injection.language"] = get_parser_from_markdown_info_string(injection_alias)
		end, directive_opts)

		query.add_directive("downcase!", function(match, _, bufnr, pred, metadata)
			local id = pred[2]
			local node = get_node(match, id)
			if not node then
				return
			end

			local text = vim.treesitter.get_node_text(node, bufnr, { metadata = metadata[id] }) or ""
			metadata[id] = metadata[id] or {}
			metadata[id].text = string.lower(text)
		end, directive_opts)
	end,
	opts = {
		ensure_installed = {
            -- Core
            "bash", "c", "lua", "luadoc", "vim", "vimdoc", "query", "markdown", "markdown_inline", "regex", "gitcommit", "gitignore", "json",

            -- Web (TS/JS/HTML/CSS)
            "html", "css", "javascript", "typescript", "tsx",

            -- .NET (C#)
            "c_sharp",

            -- Database
            "sql",

            -- Python
            "python",

            -- Haskell
            "haskell",

            -- Godot
            "gdscript", "godot_resource", "gdshader",
		},
		auto_install = true,
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		},
		indent = {
			enable = true,
			disable = { "c" },
		},
	},
}
