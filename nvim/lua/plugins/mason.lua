vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
})

require("mason").setup({
	registries = {
		"github:mason-org/mason-registry",
		"github:Crashdummyy/mason-registry",
	},
})

require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "vtsls", "vue_ls", "html", "cssls", "svelte", "gopls", "jsonls", "rust_analyzer", "taplo", "kotlin_lsp" },
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
	-- roslyn_ls (lspconfig) is excluded: C# is handled by seblyng/roslyn.nvim
	automatic_enable = { exclude = { "roslyn_ls" } },
})

-- Non-LSP tools (formatters/linters) that mason-lspconfig doesn't install
local registry = require("mason-registry")
registry.refresh(function()
	for _, name in ipairs({ "ktlint" }) do
		local ok, pkg = pcall(registry.get_package, name)
		if ok and not pkg:is_installed() then
			pkg:install()
		end
	end
end)
