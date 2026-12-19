-- =============================================================================
-- Snippets ====================================================================
-- =============================================================================

require("luasnip.loaders.from_vscode").lazy_load()

local snippets_path = vim.fn.stdpath('config') .. '/lua_snippets/'
vim.notify('LuaSnip snippets folder: ' .. snippets_path)

require('luasnip.loaders.from_lua').lazy_load({
	paths = snippets_path,
	fs_event_providers = {libuv = true},
})

require('luasnip').setup({
	enable_autosnippets = true,
	update_events = {'TextChanged', 'TextChangedI'},
})

-- Function to cancel snippet expansion when insert mode is exited.
-- By augstocdias on Jan 13 2022 in response to LuaSnip issue #258 on GitHub
-- https://github.com/L3MON4D3/LuaSnip/issues/258#issuecomment-1011938524
local function leave_snippet()
    if
        ((vim.v.event.old_mode == 's' and vim.v.event.new_mode == 'n') or 
					vim.v.event.old_mode == 'i')
        and require('luasnip').session.current_nodes[vim.api.nvim_get_current_buf()]
        and not require('luasnip').session.jump_active
    then
        require('luasnip').unlink_current()
    end
end


vim.api.nvim_create_autocmd({"ModeChanged"}, {
	group = vim.api.nvim_create_augroup("LuaSnipUnlinkOnInsertLeave", { clear = true }),
	callback = leave_snippet,
})


