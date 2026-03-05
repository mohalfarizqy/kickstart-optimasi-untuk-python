-- Example Lua snippet in ~/.config/nvim/lua/snippets/html.lua
local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s('div', {
    t '<div class="',
    i(1, 'class-name'), -- Insert node for user input (jump point 1)
    t '">',
    i(0), -- Final jump point
    t '</div>',
  }),
}
