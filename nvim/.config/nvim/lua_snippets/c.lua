local ls   = require('luasnip')
local s    = ls.snippet
local sn   = ls.snippet_node
local t    = ls.text_node
local i    = ls.insert_node
local f    = ls.function_node
local d    = ls.dynamic_node
local r    = require('luasnip.extras').rep
local fmt  = require('luasnip.extras.fmt').fmt
local fmta = require('luasnip.extras.fmt').fmta

local at_line_begin = require('snippet_utils').context.at_line_begin

local function guard_text(_,_,_)
	local filename = vim.fn.expand("%:t:r")
	local guard = string.upper(filename) .. '_H'
	return guard
end

return {

	s(
		{
			trig=';grd',
			snippetType='autosnippet',
			condition=at_line_begin,
		},
		fmta(
			[[
			#ifndef <>
			#define <>

			<>

			#endif // <>
			]],
			{
				f(guard_text),
				f(guard_text),
				i(0),
				f(guard_text),
			}
		)
	),

	s(
		{
			trig='///',
			snippetType='autosnippet',
			condition=at_line_begin,
		},
		fmta(
			[[
			/*
			 * <>
			 */
			]],
			{ i(0), }
		)
	),

}
