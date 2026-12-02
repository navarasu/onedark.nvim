local M = {}

M.styles_list = { 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer', 'light' }

---Change onedark option (vim.g.onedark_config.option)
---It can't be changed directly by modifying that field due to a Neovim lua bug with global variables (onedark_config is a global variable)
---@param opt string: option name
---@param value any: new value
function M.set_options(opt, value)
    local cfg = vim.g.onedark_config
    cfg[opt] = value
    vim.g.onedark_config = cfg
end

---Apply the colorscheme (same as ':colorscheme onedark')
function M.colorscheme()
    vim.cmd("hi clear")
    if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
    vim.o.termguicolors = true
    local cfg = vim.g.onedark_config
    -- remember the last non-light style, so `:set bg=dark` can return to it
    if cfg.style ~= 'light' then
        M.set_options('dark_style', cfg.style)
    elseif vim.o.background == 'dark' then
        if cfg.last_background == 'light' then
            -- background was switched from light to dark: leave the light style
            M.set_options('style', cfg.dark_style or 'dark')
        else
            -- light style chosen in setup(): make the background match
            -- (`hi clear` unset colors_name above, so this does not reload the colorscheme)
            vim.o.background = 'light'
        end
    end
    -- any other style keeps its name; with background=light it uses its light version (see colors.lua)
    M.set_options('last_background', vim.o.background)
    vim.g.colors_name = "onedark"
    require('onedark.highlights').setup()
    require('onedark.terminal').setup()
end

---Toggle between onedark styles
function M.toggle()
    -- start from the current style, so the first press always changes it
    local list = vim.g.onedark_config.toggle_style_list
    local index = vim.g.onedark_config.toggle_style_index
    for i, style in ipairs(list) do
        if style == vim.g.onedark_config.style then index = i end
    end
    index = index + 1
    if index > #list then index = 1 end
    local previous = vim.g.onedark_config.style
    M.set_options('style', list[index])
    M.set_options('toggle_style_index', index)
    -- the 'light' style switches to a light background; leaving it switches back to dark.
    -- Other styles keep the current background, so toggling in light mode cycles the light versions.
    if list[index] == 'light' then
        vim.o.background = 'light'
    elseif previous == 'light' then
        vim.o.background = 'dark'
    end
    vim.api.nvim_command('colorscheme onedark')
end

local default_config = {
    -- Main options --
    style = 'dark',    -- choose between 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer' and 'light' (with background=light every style uses its light version)
    toggle_style_key = nil,
    toggle_style_list = M.styles_list,
    transparent = false,     -- don't set background
    term_colors = true,      -- if true enable the terminal
    ending_tildes = false,    -- show the end-of-buffer tildes
    cmp_itemkind_reverse = false,    -- reverse item kind highlights in cmp menu

    -- Changing Formats --
    code_style = {
        comments = 'italic',
        keywords = 'none',
        functions = 'none',
        strings = 'none',
        variables = 'none'
    },

    -- Lualine options --
    lualine = {
        transparent = false, -- center bar (c) transparency
    },

    -- Custom Highlights --
    colors = {}, -- Override default colors
    highlights = {}, -- Override highlight groups
    theme_colors = {}, -- Override colors per-theme

    -- Plugins Related --
    diagnostics = {
        darker = true, -- darker colors for diagnostic
        undercurl = true,   -- use undercurl for diagnostics
        background = true,    -- use background color for virtual text
    },
}

---Setup onedark.nvim options, without applying colorscheme
---@param opts table: a table containing options
function M.setup(opts)
    if not vim.g.onedark_config or not vim.g.onedark_config.loaded then    -- if it's the first time setup() is called
        vim.g.onedark_config = vim.tbl_deep_extend('keep', vim.g.onedark_config or {}, default_config)
        M.set_options('loaded', true)
        M.set_options('toggle_style_index', 0)
    end
    if opts then
        vim.g.onedark_config = vim.tbl_deep_extend('force', vim.g.onedark_config, opts)
        if opts.toggle_style_list then    -- this table cannot be extended, it has to be replaced
            M.set_options('toggle_style_list', opts.toggle_style_list)
        end
    end
    if vim.g.onedark_config.toggle_style_key then
      vim.api.nvim_set_keymap('n', vim.g.onedark_config.toggle_style_key, '<cmd>lua require("onedark").toggle()<cr>', { noremap = true, silent = true })
    end
end

function M.load()
  vim.api.nvim_command('colorscheme onedark')
end

return M
