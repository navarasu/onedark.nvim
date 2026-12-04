# One Dark Classic

[![VS Code Marketplace](https://img.shields.io/visual-studio-marketplace/v/navarasu.onedark-classic?label=VS%20Code%20Marketplace&color=61afef)](https://marketplace.visualstudio.com/items?itemName=navarasu.onedark-classic)
[![Open VSX](https://img.shields.io/open-vsx/v/navarasu/onedark-classic?label=Open%20VSX&color=c678dd)](https://open-vsx.org/extension/navarasu/onedark-classic)
[![Installs](https://img.shields.io/visual-studio-marketplace/i/navarasu.onedark-classic?color=98c379)](https://marketplace.visualstudio.com/items?itemName=navarasu.onedark-classic)
[![License: MIT](https://img.shields.io/badge/license-MIT-e5c07b)](https://github.com/navarasu/onedark.nvim/blob/master/LICENSE)

The One Dark theme from [onedark.nvim](https://github.com/navarasu/onedark.nvim), the Neovim colorscheme,
now for VS Code. **12 themes**: six dark styles, each with a light version, all generated from the same
palette as the Neovim theme.

![Dark](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-dark.png)

## Features

- **12 themes in one extension**: Dark, Darker, Cool, Deep, Warm and Warmer, and the light version of each.
- **The whole window is themed**, not only the code: sidebar, tabs, breadcrumbs, panels, the integrated
  terminal, diff and merge views, and bracket pair colours.
- **Semantic highlighting**, with the same colours as the language-server highlights in Neovim.
- **Readable everywhere**: text on coloured backgrounds (buttons, badges, the selected suggestion) is checked
  for contrast in every theme.
- **The same theme in your other tools**: Neovim, Sublime Text, and terminals such as Ghostty, kitty,
  WezTerm and iTerm2.

## Themes

| Dark | Light |
|---|---|
| **Dark**: the classic One Dark ![Dark](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-dark.png) | **Light** ![Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light.png) |
| **Darker**: a darker background ![Darker](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-darker.png) | **Darker Light** ![Darker Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light-darker.png) |
| **Cool**: blue-grey ![Cool](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-cool.png) | **Cool Light** ![Cool Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light-cool.png) |
| **Deep**: deep navy, more vivid colours ![Deep](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-deep.png) | **Deep Light** ![Deep Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light-deep.png) |
| **Warm**: neutral grey, softer colours ![Warm](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-warm.png) | **Warm Light** ![Warm Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light-warm.png) |
| **Warmer**: a darker neutral grey ![Warmer](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-warmer.png) | **Warmer Light** ![Warmer Light](https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/vscode/screenshot-light-warmer.png) |

## Install

**VS Code**: open the Extensions view (`Ctrl+Shift+X`, or `Cmd+Shift+X` on macOS), search for
**One Dark Classic** and select **Install**. Or run this in Quick Open (`Ctrl+P` / `Cmd+P`):

```
ext install navarasu.onedark-classic
```

**Cursor, VSCodium, Windsurf and other editors that use Open VSX**: search for **One Dark Classic** in
the Extensions view, or get it from [open-vsx.org](https://open-vsx.org/extension/navarasu/onedark-classic).

## Choose a theme

Run **Preferences: Color Theme** (`Ctrl+K Ctrl+T`, or `Cmd+K Cmd+T` on macOS) and pick one. The themes
are named by style (Dark, Darker, Deep Light, ...). To set it in `settings.json`:

```json
"workbench.colorTheme": "Deep"
```

### Follow the system's light and dark mode

VS Code can switch between a dark theme and a light one when your system appearance changes. Pick a
style and its light version:

```json
"window.autoDetectColorScheme": true,
"workbench.preferredDarkColorTheme": "Deep",
"workbench.preferredLightColorTheme": "Deep Light"
```

## Customize

Override any colour for one theme only by putting the theme name in square brackets:

```json
"workbench.colorCustomizations": {
  "[Darker]": {
    "editor.background": "#1a1d23",
    "sideBar.background": "#16181d"
  }
},
"editor.tokenColorCustomizations": {
  "[Deep]": {
    "comments": { "fontStyle": "" }
  }
}
```

The colour names are listed in the [VS Code theme colour reference](https://code.visualstudio.com/api/references/theme-color).

### Recommended settings

```json
"editor.fontFamily": "JetBrains Mono, Menlo, monospace",
"editor.fontLigatures": true,
"editor.bracketPairColorization.enabled": true,
"editor.guides.bracketPairs": "active"
```

## The same theme everywhere

The themes are generated from the [onedark.nvim](https://github.com/navarasu/onedark.nvim) palette, so
they match in every tool:

| Tool | Get it |
|---|---|
| Neovim | [navarasu/onedark.nvim](https://github.com/navarasu/onedark.nvim) |
| Sublime Text | [navarasu/onedark-sublime](https://github.com/navarasu/onedark-sublime) |
| Ghostty, kitty, Alacritty, WezTerm, iTerm2, Windows Terminal | [Extras](https://github.com/navarasu/onedark.nvim#extras), also in iTerm2-Color-Schemes, kitty's theme picker and Gogh |
| tmux, fzf, lazygit, delta | [Extras](https://github.com/navarasu/onedark.nvim#extras) |

## Feedback

Found a colour that is hard to read, or a language that looks wrong? Please open an issue at
[navarasu/onedark.nvim](https://github.com/navarasu/onedark.nvim/issues) with a screenshot and the
theme name.

## Credits

Based on [Atom's One Dark and One Light](https://github.com/atom/atom/tree/master/packages/one-dark-syntax) themes.
Made by [Navarasu](https://navarasu.com). Released under the [MIT License](https://github.com/navarasu/onedark.nvim/blob/master/LICENSE).
