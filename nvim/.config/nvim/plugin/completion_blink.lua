if not vim.g.use_blink_cmp then
	return
end

vim.g.blink_cmp_enabled = true


vim.opt.autocomplete = false
vim.opt.completeopt = {
	'fuzzy',
	'menuone',
	'noselect',
}
vim.opt.pumborder = "rounded"
vim.opt.winborder = "rounded"

-- =============================================================================
-- Completion ==================================================================
-- =============================================================================

vim.pack.add({
	'https://github.com/rafamadriz/friendly-snippets',
	{
		src = 'https://github.com/saghen/blink.cmp',
		version = vim.version.range('1.x'),
	},
	{
		src = 'https://github.com/saghen/blink.compat',
		version = vim.version.range('2.x'),
	},
	'https://github.com/micangl/cmp-vimtex',
})

local is_blink_enabled = function() return vim.g.blink_cmp_enabled end
require('blink.compat').setup({})
require('blink.cmp').setup({
	enabled = is_blink_enabled,

	keymap = { preset = 'default' },

	completion = {
		documentation = { auto_show = false },
		list = {
			selection = { preselect = false, auto_insert = false },
		},
		menu = {
			draw = {
				columns = {
					{ "label", "label_description", gap = 1 },
					{ "kind_icon", "kind", gap = 1 },
				},
			},
		},
	},

	cmdline = {
		completion = {
			list = { selection = { preselect = false, auto_insert = true, }, },
			menu = { auto_show = is_blink_enabled, }, },
	},

	snippets = { preset = 'luasnip'},

	-- TODO: Checkout opts_extend
	sources = {
		default = { 'lsp', 'snippets', 'path' },

		per_filetype = {
			tex = { 'vimtex', 'snippets', 'path' }
		},

		providers = {
			vimtex = {
				name = 'vimtex',
				module = 'blink.compat.source',
				score_offset = 15,
			},
		},
	},

	fuzzy = { implementation = "prefer_rust_with_warning" }
})



