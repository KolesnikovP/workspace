return {
	"nvimtools/none-ls.nvim",
	dependencies = { "nvimtools/none-ls-extras.nvim" },
	config = function()
		local null_ls = require("null-ls")
		local b = null_ls.builtins

		-- Register a source only if its tool is installed (missing tools are skipped, not errored).
		-- Built as a list with table.insert: a nil inside a table literal would cut the list short.
		local sources = {}
		local function add(source, exe)
			if vim.fn.executable(exe) == 1 then
				table.insert(sources, source)
			end
		end

		-- Lua
		add(b.formatting.stylua, "stylua")
		-- Ruby
		add(b.diagnostics.rubocop, "rubocop")
		add(b.formatting.rubocop, "rubocop")
		-- JS (eslint_d moved out of none-ls core into none-ls-extras)
		add(require("none-ls.diagnostics.eslint_d"), "eslint_d")
		add(b.formatting.prettier, "prettier")
		-- Go
		add(b.formatting.gofmt, "gofmt")
		add(b.formatting.goimports, "goimports")
		add(b.diagnostics.golangci_lint, "golangci-lint")
		add(b.diagnostics.staticcheck, "staticcheck")
		-- SQL
		add(b.formatting.pg_format, "pg_format")
		add(b.formatting.sql_formatter, "sql-formatter")

		null_ls.setup({ sources = sources })
		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
