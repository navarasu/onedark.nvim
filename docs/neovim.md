# onedark.nvim: Neovim guide

Installation, configuration and customization of the Neovim theme. For the styles, the palette and the
themes for VS Code, Sublime Text and terminals, see the [main page](../README.md).

## Requirements
- **Neovim 0.9.0+** - For modern TreeSitter captures, LSP semantic tokens, and full feature support
- *For Neovim 0.5-0.8, use [v0.1.0](https://github.com/navarasu/onedark.nvim/tree/v0.1.0)*
- *For Vim / Neovim < 0.5, prefer [joshdick/onedark.vim](https://github.com/joshdick/onedark.vim)*

## Features
  * 12 theme styles: 6 dark styles (dark, darker, cool, deep, warm, warmer), each with a light version (Refer [Styles](../README.md#styles))
  * Supporting multiple plugins with hand picked proper colors
  * Customize `Colors`, `Highlights` and `Code style` of the theme as you like (Refer [Customization](#customization))
  * Toggle the theme style without exiting Neovim using `toggle_style_key` (Refer [Config](#default-configuration))

## Light versions

Every style has a light version. It's used when Neovim's background is light (`:set background=light`,
or a light terminal that Neovim detects), so you keep one style name for both.

## Screenshots

<table>
<tr><td><img alt="Dark" src="../.github/screenshots/nvim-dark.png"></td>
<td><img alt="Light" src="../.github/screenshots/nvim-light.png"></td></tr>
<tr><td><img alt="Darker" src="../.github/screenshots/nvim-darker.png"></td>
<td><img alt="Darker Light" src="../.github/screenshots/nvim-light-darker.png"></td></tr>
<tr><td><img alt="Cool" src="../.github/screenshots/nvim-cool.png"></td>
<td><img alt="Cool Light" src="../.github/screenshots/nvim-light-cool.png"></td></tr>
<tr><td><img alt="Deep" src="../.github/screenshots/nvim-deep.png"></td>
<td><img alt="Deep Light" src="../.github/screenshots/nvim-light-deep.png"></td></tr>
<tr><td><img alt="Warm" src="../.github/screenshots/nvim-warm.png"></td>
<td><img alt="Warm Light" src="../.github/screenshots/nvim-light-warm.png"></td></tr>
<tr><td><img alt="Warmer" src="../.github/screenshots/nvim-warmer.png"></td>
<td><img alt="Warmer Light" src="../.github/screenshots/nvim-light-warmer.png"></td></tr>
</table>

## Installation

### For Neovim 0.9+ (Latest Version)

Install the latest version from master:

```lua
-- Using vim.pack
vim.pack.add({
        "https://github.com/navarasu/onedark.nvim",
        })
require('onedark').setup {
    style = 'darker'
}
require('onedark').load()
```

```lua
-- Using Lazy
{
  "navarasu/onedark.nvim",
  priority = 1000, -- make sure to load this before all the other start plugins
  config = function()
    require('onedark').setup {
      style = 'darker'
    }
    require('onedark').load()
  end
}
```

```vim
" Using Vim-Plug
Plug 'navarasu/onedark.nvim'
```

```lua
-- Using Packer
use 'navarasu/onedark.nvim'
```

### For Neovim 0.5-0.8 (Legacy Version)

Pin to v0.1.0 for compatibility with older Neovim:

```lua
-- Using Lazy
{
  "navarasu/onedark.nvim",
  version = "v0.1.0", -- Pin to legacy version
  priority = 1000,
  config = function()
    require('onedark').setup {
      style = 'darker'
    }
    require('onedark').load()
  end
}
```

```vim
" Using Vim-Plug
Plug 'navarasu/onedark.nvim', { 'tag': 'v0.1.0' }
```

```lua
-- Using Packer
use { 'navarasu/onedark.nvim', tag = 'v0.1.0' }
```

## Configuration

### Enable theme

```lua
-- Lua
require('onedark').load()
```

```vim
" Vim
colorscheme onedark
```

### Change default style

```lua
-- Lua
require('onedark').setup {
    style = 'darker'
}
require('onedark').load()
```

```vim
" Vim
let g:onedark_config = {
    \ 'style': 'darker',
\}
colorscheme onedark
```

> **Options:**  dark, darker, cool, deep, warm, warmer, light

Each style follows Neovim's `background`:

| Style | Dark background | Light background |
|---|---|---|
| `dark` | One Dark | One Light (same as `style = 'light'`) |
| `darker` | One step darker | One step dimmer: soft grey |
| `cool` | Blue tint | White with a blue tint |
| `deep` | Deeper, bluish | Dimmer, bluish |
| `warm` | Neutral grey | Cream paper |
| `warmer` | Darker neutral grey | Deeper cream paper |

`style = 'light'` always uses the light background. To switch at any time, run `:set background=light` or
`:set background=dark`; your style stays the same.

> **Changed in v1.1:** before v1.1, a light background always loaded the `light` theme, whatever the style.
> If you used `darker`, `cool`, `deep`, `warm` or `warmer` with a light background and want that look back,
> set `style = 'light'` (light only) or `style = 'dark'` (One Dark, with One Light on a light background).

## Default Configuration

```lua
-- Lua
require('onedark').setup  {
    -- Main options --
    style = 'dark', -- Default theme style. Choose between 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer' and 'light'
    transparent = false,  -- Show/hide background
    term_colors = true, -- Change terminal color as per the selected theme style
    ending_tildes = false, -- Show the end-of-buffer tildes. By default they are hidden
    cmp_itemkind_reverse = false, -- reverse item kind highlights in cmp menu

    -- toggle theme style ---
    toggle_style_key = nil, -- keybind to toggle theme style. Leave it nil to disable it, or set it to a string, for example "<leader>ts"
    toggle_style_list = {'dark', 'darker', 'cool', 'deep', 'warm', 'warmer', 'light'}, -- List of styles to toggle between

    -- Change code style ---
    -- Options are italic, bold, underline, none
    -- You can configure multiple style with comma separated, For e.g., keywords = 'italic,bold'
    code_style = {
        comments = 'italic',
        keywords = 'none',
        functions = 'none',
        strings = 'none',
        variables = 'none'
    },

    -- Lualine options --
    lualine = {
        transparent = false, -- lualine center bar transparency
    },

    -- Custom Highlights --
    colors = {}, -- Override default colors
    theme_colors = {}, -- Override colors for one style only, e.g. { darker = { bg0 = "#1a1a1a" } }
    highlights = {}, -- Override highlight groups

    -- Plugins Config --
    diagnostics = {
        darker = true, -- darker colors for diagnostic
        undercurl = true,   -- use undercurl instead of underline for diagnostics
        background = true,    -- use background color for virtual text
    },
}
```

### Vimscript configuration

Onedark can be configured also with Vimscript, using the global dictionary `g:onedark_config`.
**NOTE**: when setting boolean values use `v:true` and `v:false` instead of 0 and 1

Example:
``` vim
let g:onedark_config = {
  \ 'style': 'deep',
  \ 'toggle_style_key': '<leader>ts',
  \ 'ending_tildes': v:true,
  \ 'diagnostics': {
    \ 'darker': v:false,
    \ 'background': v:false,
  \ },
\ }
colorscheme onedark
```

## Customization

Example custom colors and Highlights config

```lua
require('onedark').setup {
  colors = {
    bright_orange = "#ff8800",    -- define a new color
    green = '#00ffaa',            -- redefine an existing color
  },
  highlights = {
    ["@lsp.type.keyword"] = { fg = "$green" },
    ["@lsp.type.property"] = {fg = '$bright_orange', bg = '#00ff00', fmt = 'bold'},
    ["@lsp.type.function"] =  {fg = '#0000ff', sp = '$cyan', fmt = 'underline,italic'},
    ["@lsp.type.method"] = { link = "@function" },
  -- To add language specific config
    ["@lsp.type.variable.go"] = { fg = "none" },
  }
}
```
To change a colour for one style only, use `theme_colors`. Other styles keep their defaults.

```lua
require('onedark').setup {
  style = 'darker',
  theme_colors = {
    darker = { bg0 = '#1a1a1a' },  -- only the darker style gets this background
    light  = { fg = '#202020' },
  },
}
```

Note that TreeSitter keywords have been changed after neovim version 0.8 and onwards.
TS prefix is trimmed and lowercase words should be used separated with '.'

The old way before neovim 0.8 looks like this.
For all keywords see [this](https://github.com/navarasu/onedark.nvim/blob/master/lua/onedark/highlights.lua#L133-L257) file from line 133 to 257

```lua
require('onedark').setup {
  colors = {
    bright_orange = "#ff8800",    -- define a new color
    green = '#00ffaa',            -- redefine an existing color
  },
  highlights = {
    TSKeyword = {fg = '$green'},
    TSString = {fg = '$bright_orange', bg = '#00ff00', fmt = 'bold'},
    TSFunction = {fg = '#0000ff', sp = '$cyan', fmt = 'underline,italic'},
    TSFuncBuiltin = {fg = '#0059ff'}
  }
}
```

## Plugins Configuration

### Enable lualine
To Enable the `onedark` theme for `Lualine`, specify theme as `onedark`:

```lua
require('lualine').setup {
  options = {
    theme = 'onedark'
    -- ... your lualine config
  }
}
```

## Plugins Supported
  + [TreeSitter](https://github.com/nvim-treesitter/nvim-treesitter)
  + [LSPDiagnostics](https://neovim.io/doc/user/lsp.html)
  + [NvimTree](https://github.com/kyazdani42/nvim-tree.lua)
  + [Telescope](https://github.com/nvim-telescope/telescope.nvim)
  + [WhichKey](https://github.com/folke/which-key.nvim)
  + [Dashboard](https://github.com/glepnir/dashboard-nvim)
  + [Lualine](https://github.com/hoob3rt/lualine.nvim)
  + [GitGutter](https://github.com/airblade/vim-gitgutter)
  + [GitSigns](https://github.com/lewis6991/gitsigns.nvim)
  + [VimFugitive](https://github.com/tpope/vim-fugitive)
  + [DiffView](https://github.com/sindrets/diffview.nvim)
  + [Hop](https://github.com/phaazon/hop.nvim)
  + [Mini](https://github.com/echasnovski/mini.nvim)
  + [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim)
  + [Neotest](https://github.com/nvim-neotest/neotest)
  + [Barbecue](https://github.com/utilyre/barbecue.nvim)
  + [IndentBlankline](https://github.com/lukas-reineke/indent-blankline.nvim)
  + [vim-illuminate](https://github.com/RRethy/vim-illuminate)
  + [indentmini](https://github.com/nvimdev/indentmini.nvim)
  + [Snacks](https://github.com/folke/snacks.nvim)
  + [sneak.vim](https://github.com/justinmk/vim-sneak)

