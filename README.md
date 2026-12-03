<h1 align="left">
<picture>
  <source media="(prefers-color-scheme: light)" srcset=".github/logo/lockup-light.svg">
  <img height="90" alt="One Dark Classic" src=".github/logo/lockup-dark.svg">
</picture>
</h1>

<h4><div align="right">
    <a href="#installation">Installation</a>
    <span> | </span>
    <a href="#default-configuration">Configuration</a>
    <span> | </span>
    <a href="#customization">Customization</a>
    <span> | </span>
    <a href="#extras">Extras</a>
    <span> &nbsp;&nbsp;&nbsp; &nbsp; </span>
</div></h4>

**Dark** and **Light** themes for Neovim >= 0.9, based on [Atom One Dark](https://github.com/atom/atom/tree/master/packages/one-dark-ui) & [Atom One Light](https://github.com/atom/atom/tree/master/packages/one-light-ui), written in Lua with [TreeSitter](https://github.com/nvim-treesitter/nvim-treesitter) syntax highlighting.

Also available for **Sublime Text, Ghostty, kitty, Alacritty, WezTerm, iTerm2, Windows Terminal, tmux, fzf, lazygit and delta**, in every style. See [Extras](#extras).

### Requirements
- **Neovim 0.9.0+** - For modern TreeSitter captures, LSP semantic tokens, and full feature support
- *For Neovim 0.5-0.8, use [v0.1.0](https://github.com/navarasu/onedark.nvim/tree/v0.1.0)*
- *For Vim / Neovim < 0.5, prefer [joshdick/onedark.vim](https://github.com/joshdick/onedark.vim)*

### Features
  * 12 theme styles: 6 dark styles (dark, darker, cool, deep, warm, warmer), each with a light version (Refer [Themes](#themes))
  * Supporting multiple plugins with hand picked proper colors
  * Customize `Colors`, `Highlights` and `Code style` of the theme as you like (Refer [Customization](#customization))
  * Matching themes for Sublime Text, Ghostty, kitty, Alacritty, WezTerm, iTerm2, Windows Terminal, tmux, fzf, lazygit and delta (Refer [Extras](#extras))
  * Toggle the theme style without exiting Neovim using `toggle_style_key` (Refer [Config](#default-configuration))

## Themes
<p float="left">
<img width="412" alt="Onedark - dark" src="https://user-images.githubusercontent.com/20145075/144289835-cbbbcb22-4eae-41f1-a5a3-e1800a37ae41.png">
<img width="412" alt="Onedark - darker" src="https://user-images.githubusercontent.com/20145075/144293945-ee3b7dca-b119-4709-96d3-50391c7b8aba.png">
</div></p>
<p float="left">
<img width="412" alt="Onedark - cool" src="https://user-images.githubusercontent.com/20145075/144298826-5c51eb3a-5529-4fe7-bce2-56508eda93d7.png">
<img width="412" alt="Onedark - deep" src="https://user-images.githubusercontent.com/20145075/144299487-a7e886c7-2cc9-4d85-9aac-8517170432fc.png">
</div></p>
<p float="left">
<img width="412" alt="Onedark - warm" src="https://user-images.githubusercontent.com/20145075/144304677-abbf6cc1-4adc-48b4-b675-6f6a5a98b426.png">
<img width="412" alt="Onedark - warmer" src="https://user-images.githubusercontent.com/20145075/144304700-1e333a12-6994-4fb2-9053-1e7f294d41a6.png">
</div></p>

### Light versions

Every style has a light version. It's used when Neovim's background is light (`:set background=light`,
or a light terminal that Neovim detects), so you keep one style name for both.

<p float="left">
<img width="412" alt="Onedark - dark, light background" src=".github/screenshots/light.png">
<img width="412" alt="Onedark - darker, light background" src=".github/screenshots/light-darker.png">
</p>
<p float="left">
<img width="412" alt="Onedark - cool, light background" src=".github/screenshots/light-cool.png">
<img width="412" alt="Onedark - deep, light background" src=".github/screenshots/light-deep.png">
</p>
<p float="left">
<img width="412" alt="Onedark - warm, light background" src=".github/screenshots/light-warm.png">
<img width="412" alt="Onedark - warmer, light background" src=".github/screenshots/light-warmer.png">
</p>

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

## Extras

Matching themes for your terminal and tools, for every style and its light version, are in [extras/](extras).
Each file is named `onedark_<style>`, and light versions `onedark_light_<style>`. The examples below use `dark`:
replace it with `darker`, `cool`, `deep`, `warm`, `warmer`, `light`, or a light version such as `light_deep`.

<details>
<summary><b>VS Code</b></summary>

Install **One Dark Classic** from the [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=navarasu.onedark-classic)
or [Open VSX](https://open-vsx.org/extension/navarasu/onedark-classic), then pick a theme with **Preferences: Color Theme**.
It has all 12 themes, named One Dark Classic plus the style: One Dark Classic, One Dark Classic - Darker,
Cool, Deep, Warm and Warmer, and the light version of each (One Dark Classic - Light, One Dark Classic - Deep Light, ...).
</details>

<details>
<summary><b>Sublime Text</b></summary>

Open **Preferences > Browse Packages...**, download the scheme into the `User` folder, then pick it with
**UI: Select Color Scheme**. On macOS:

```sh
curl -fsSL -o ~/Library/Application\ Support/Sublime\ Text/Packages/User/onedark_dark.sublime-color-scheme https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/sublime/onedark_dark.sublime-color-scheme
```
</details>

<details>
<summary><b>Ghostty</b></summary>

```sh
mkdir -p ~/.config/ghostty/themes
curl -fsSL -o ~/.config/ghostty/themes/onedark_dark https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/ghostty/onedark_dark
```
Then add `theme = onedark_dark` to `~/.config/ghostty/config`.
</details>

<details>
<summary><b>kitty</b></summary>

```sh
mkdir -p ~/.config/kitty
curl -fsSL -o ~/.config/kitty/onedark_dark.conf https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/kitty/onedark_dark.conf
```
Then add `include onedark_dark.conf` to `~/.config/kitty/kitty.conf`.
</details>

<details>
<summary><b>Alacritty</b></summary>

```sh
mkdir -p ~/.config/alacritty/themes
curl -fsSL -o ~/.config/alacritty/themes/onedark_dark.toml https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/alacritty/onedark_dark.toml
```
Then add this to `~/.config/alacritty/alacritty.toml` (Alacritty 0.14+; on older versions put `import` at the top level):
```toml
[general]
import = ["~/.config/alacritty/themes/onedark_dark.toml"]
```
Alacritty reloads the config as soon as you save.
</details>

<details>
<summary><b>WezTerm</b></summary>

```sh
mkdir -p ~/.config/wezterm/colors
curl -fsSL -o ~/.config/wezterm/colors/onedark_dark.toml https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/wezterm/onedark_dark.toml
```
Then set `config.color_scheme = "OneDark Dark"` in `~/.wezterm.lua` (the name is `OneDark Darker`, `OneDark Cool` and so on for the other styles).
</details>

<details>
<summary><b>iTerm2</b></summary>

Download [onedark_dark.itermcolors](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/iterm/onedark_dark.itermcolors), then in iTerm2 open
Settings → Profiles → Colors → Color Presets → Import, and pick the file.
</details>

<details>
<summary><b>Windows Terminal</b></summary>

Open Settings → Open JSON file, and paste the contents of
[onedark_dark.json](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/windows_terminal/onedark_dark.json) into the `schemes` list.
Then set `"colorScheme": "OneDark Dark"` in your profile.
</details>

<details>
<summary><b>tmux</b></summary>

```sh
mkdir -p ~/.config/tmux
curl -fsSL -o ~/.config/tmux/onedark_dark.tmux https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/tmux/onedark_dark.tmux
echo 'source-file ~/.config/tmux/onedark_dark.tmux' >> ~/.tmux.conf
tmux source-file ~/.tmux.conf
```
Only colours are set; your status line layout is kept.
</details>

<details>
<summary><b>fzf</b></summary>

```sh
mkdir -p ~/.config/fzf
curl -fsSL -o ~/.config/fzf/onedark_dark.sh https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/fzf/onedark_dark.sh
echo 'source ~/.config/fzf/onedark_dark.sh' >> ~/.zshrc   # or ~/.bashrc
```
</details>

<details>
<summary><b>lazygit</b></summary>

Copy the `gui.theme` block from [onedark_dark.yml](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/lazygit/onedark_dark.yml) into lazygit's
`config.yml` (run `lazygit --print-config-dir` to find it).
</details>

<details>
<summary><b>delta</b></summary>

```sh
curl -fsSL -o ~/.config/delta-onedark_dark.gitconfig https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/delta/onedark_dark.gitconfig
git config --global --add include.path ~/.config/delta-onedark_dark.gitconfig
git config --global delta.features onedark-dark
```
</details>

The files are generated from the theme's palette, so they always match the editor. After changing
`lua/onedark/palette.lua`, run `nvim -l scripts/extras.lua`.

## Reference
* [tokyodark.nvim](https://github.com/tiagovla/tokyodark.nvim)
* [one-dark-theme](https://github.com/andresmichel/one-dark-theme)

## Contributing

Pull requests are welcome 🎉👍.

## License

[MIT](https://choosealicense.com/licenses/mit/)

---

Made by [Navarasu](https://navarasu.com) · [navarasu.com](https://navarasu.com)
