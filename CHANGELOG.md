# Changelog

All notable changes to onedark.nvim will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [v1.4.0] - 2026-12-16

### Added

- JetBrains IDEs theme plugin, all 12 styles: IntelliJ IDEA, Android Studio, PyCharm, GoLand, RustRover,
  WebStorm and the other JetBrains IDEs (2025.3 or newer). `onedark-classic.jar` is attached to the GitHub release.

### Changed

- VS Code, Sublime Text and Codex themes match Neovim more closely for Java, Go, Rust and TypeScript.
- Sublime Text uses colours from Sublime LSP when it is installed.
- Neovim: Java, Go and Rust language-server colours match the treesitter ones.

---

## [v1.3.0] - 2026-12-09

### Added

- Themes for AI coding CLIs, all 12 styles: Claude Code (plugin: `/plugin install onedark-classic@navarasu`),
  Gemini CLI (extension: `gemini extensions install https://github.com/navarasu/onedark.nvim`), opencode, pi and Codex CLI.
  Install steps in the README.

---

## [v1.2.3] - 2026-12-05

### Changed

- README is now the One Dark Classic theme page (a showcase per style, install notes for each app); the Neovim
  guide moved to docs/neovim.md
- VS Code extension: homepage is the new website, https://navarasu.com/onedark/vscode/, and a Sponsor link
- GitHub Sponsors: https://github.com/sponsors/navarasu

---

## [v1.2.2] - 2026-12-04

### Changed

- VS Code extension page: shorter README, dark and light screenshots side by side at the same size, and
  working badges (the shields.io Marketplace badges were retired)

---

## [v1.2.1] - 2026-12-04

### Changed

- VS Code extension page: a full guide (install, choosing a theme, following the system's light and dark mode,
  customizing) with screenshots of all 12 themes, a new description, and "one dark classic" in the search tags

---

## [v1.2.0] - 2026-12-04

### Added

- VS Code extension with all 12 themes, generated from the palette (`extras/vscode`)
- New "One Dark Classic" logo, used in the README and as the VS Code extension icon (`.github/logo`)
- Sublime Text colour schemes for all 12 themes, with the same syntax colours as the VS Code theme (`extras/sublime`)
- One release for everything: pushing a `v*` tag publishes the VS Code extension (Marketplace and Open VSX) and
  tags the Sublime Text package with the same version (`.github/workflows/publish-extras.yml`)

### Changed

- WezTerm and Windows Terminal themes are named One Dark Classic plus the style, for example
  "One Dark Classic - Dark", "One Dark Classic - Deep" and "One Dark Classic - Deep Light"
- VS Code and Sublime Text themes are named by style only (Dark, Darker, Deep Light, ...), since they come in a
  package called One Dark Classic

---

## [v1.1.1] - 2026-12-02

### 🐛 Fixed

- tmux extras: the selected row in tmux lists and copy mode was hard to see. It now uses the theme's
  selection blue, with readable text in dark and light styles.
- Light styles: the selected completion item (`PmenuSel`) and `ToolbarButton` used light text on light blue
  (contrast 2.3). They now use the dark text colour (contrast 4.6+). Dark styles are unchanged.
- Light styles: search matches (`Search`), vim-sneak labels and the mini.tabline tab page section used
  light text on light yellow (contrast 1.5). They now use the dark text colour. Dark styles are unchanged.

---

## [v1.1.0] - 2026-12-02

### ✨ Added

- Extras for Ghostty, kitty, Alacritty, WezTerm, iTerm2, Windows Terminal, tmux, fzf, lazygit and delta
- `theme_colors` to change a colour for one style only (#226)
- vim-sneak support (#263)
- **Light version of every style.** With a light background, `darker`, `cool`, `deep`, `warm` and `warmer`
  now have their own light versions (soft grey, blue tint, dimmer bluish, cream paper, deeper cream).
  `dark` keeps using the classic `light` theme.
- Extras for the five new light versions (`extras/*/onedark_light_<style>`)
- Screenshots of the light versions in the README

### ⚠️ Changed

- A light background no longer switches the style to `light`. The style keeps its name, and its light
  version is used. If you used `darker`, `cool`, `deep`, `warm` or `warmer` with a light background,
  you will see the new light version; set `style = 'light'` or `style = 'dark'` to get the classic light theme.
- The toggle key keeps the current background, so in light mode it cycles through the light versions.
- Light styles: terminal black is now a light grey and white a dim grey, relative to the background
  (as in Tokyo Night Day and Catppuccin Latte), so "white on black" text is readable. Dark styles are unchanged.

### 🐛 Fixed

- `:set bg=dark` returns to the dark style (#260, #173)
- `link` in custom highlights (#257)
- Snacks explorer background (#261)
- The first press of the toggle key now changes the style

---

## [v1.0.3] - 2025-11-24

### 🐛 Fixed

- **JSX/TSX/HTML highlighting broken** (#254)
  - Restored missing `@tag` highlight groups that were accidentally removed in v1.0.0
  - Fixed broken syntax highlighting in JSX, TSX, HTML, and XML files
  - Added `@tag`, `@tag.builtin`, `@tag.attribute`, and `@tag.delimiter` highlights
  - Tags now properly display in purple, attributes in yellow
  - Affected users were seeing degraded readability in React/TypeScript components

---

## [v1.0.2] - 2025-11-24

### 🐛 Fixed

- **Comment color consistency across all languages** (#255)
  - Removed `@spell` and `@nospell` highlight definitions that were overriding comment colors
  - Fixes issue where comments with spell checking enabled appeared in wrong color (lighter grey instead of correct grey)
  - Affected multiple languages including Ruby, Python, JavaScript, Lua, and others
  - All comments now display in consistent grey color regardless of spell checking or position

### ✨ Added

- **indentmini support** (#256)
  - Added highlight groups for [indentmini.nvim](https://github.com/nvimdev/indentmini.nvim) plugin
  - `IndentLine`, `IndentLineCurrent` highlights

---

## [v1.0.1] - 2025-11-08

### 🔧 Improvements

- **Comment documentation consistency**
  - `@comment.documentation` now uses same grey color as `@comment`
  - Special comment types (TODO, NOTE, ERROR, WARNING) still retain distinct colors

---

## [v1.0.0] - 2025-11-08

### 🚨 Breaking Changes

- **Minimum Neovim version now 0.9.0+**
  - For Neovim 0.5-0.8, use [v0.1.0](https://github.com/navarasu/onedark.nvim/tree/v0.1.0)
  - Enables modern TreeSitter captures and LSP semantic tokens

- **TreeSitter capture names modernized** (#217)
  - `@markup.emphasis` → `@markup.italic`
  - `@markup.strike` → `@markup.strikethrough`
  - Removed deprecated `@text.*` captures (use `@markup.*` instead)
  - Removed `@annotation`, `@error`, `@warning`, `@danger`, `@note` (use comment variants)
  - See [nvim-treesitter standard](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/CONTRIBUTING.md#highlights)

### ✨ Added

#### New Highlight Groups

- **Diagnostic improvements** (#225)
  - `DiagnosticOk` (green) - for successful/ok diagnostics
  - `DiagnosticUnnecessary` (grey) - for unnecessary code (unused variables, imports)
  - `DiagnosticDeprecated` (orange, strikethrough) - for deprecated code
  - All with VirtualText and Underline variants

- **Git conflict markers** (#235)
  - `GitConflictCurrent` / `GitConflictCurrentLabel` (green) - HEAD/current changes
  - `GitConflictIncoming` / `GitConflictIncomingLabel` (blue) - incoming changes
  - `GitConflictAncestor` / `GitConflictAncestorLabel` (purple) - common ancestor

- **IndentBlankline v3 rainbow colors** (#191)
  - `RainbowRed`, `RainbowYellow`, `RainbowBlue`, `RainbowOrange`
  - `RainbowGreen`, `RainbowViolet`, `RainbowCyan`
  - Enhanced `IblScope` visibility (grey → purple)

- **TreeSitter modern captures** (#217) - 30+ new captures:
  - Comment types: `@comment.documentation`, `@comment.error`, `@comment.note`, `@comment.warning`
  - Function calls: `@function.call`, `@function.method.call`
  - Keywords: `@keyword.return`, `@keyword.type`, `@keyword.modifier`, `@keyword.conditional.ternary`, `@keyword.coroutine`, `@keyword.debug`
  - Markup: `@markup.list.checked`, `@markup.list.unchecked`, `@markup.quote`, `@markup.link.label`, `@markup.raw.block`
  - Strings: `@string.documentation`, `@string.special.path`, `@string.special.url`
  - Types: `@type.definition`, `@module.builtin`
  - Variables: `@variable.parameter.builtin`
  - And more! See full list in highlights.lua

#### Plugin Support

- **dropbar.nvim** (#249)
  - `WinBar`, `WinBarNC` - standard winbar
  - `DropBarIconKind`, `DropBarKind`, `DropBarSeparator`, etc.
  - LSP kind integration

### 🐛 Fixed

- **Neovim 0.11 lualine transparency** (#243)
  - StatusLine groups now explicitly set `fmt = "NONE"` to prevent unwanted reverse attribute
  - Fixes broken transparency in lualine on Neovim 0.11+

- **MatchParen visibility in comments** (#230)
  - Changed background from `grey` to `bg3` for better visibility
  - Parentheses now clearly visible when highlighted in commented code

- **EndOfBuffer tildes visibility** (#223)
  - Changed foreground from `bg2` to `grey`
  - Tildes now visible in dark mode when `ending_tildes = true`

- **Lualine inactive window distinction** (#237)
  - Inactive sections a/b now use `bg1` instead of `bg0`
  - Better visual separation between statusline and buffer

### 🧪 Testing

- **Comprehensive test suite added**
  - 13 automated tests covering all Phase 1 fixes
  - Manual test files for visual verification (Markdown, Lua, Git conflicts)
  - Test runner script: `./tests/run-tests.sh`
  - CI/CD ready with headless testing support
  - See `tests/README.md` for full documentation

### 📚 Documentation

- Updated README with Neovim 0.9+ requirement
- Added link to v0.1.0 for legacy Neovim support
- Created CHANGELOG.md (this file)
- Comprehensive test suite documentation

### 🔧 Internal

- Better code organization in TreeSitter highlights
- Grouped highlights by category (Attributes, Comments, Functions, etc.)
- Added references to nvim-treesitter standards
- Improved maintainability

---

## [v0.1.0] - 2025-11-08

Last version supporting Neovim 0.5-0.8.

### Features

- 7 theme styles (dark, darker, cool, deep, warm, warmer, light)
- TreeSitter support (Neovim 0.8+)
- LSP semantic tokens (Neovim 0.9+)
- 24+ plugin integrations
- Customizable colors and highlights
- Lualine theme integration
- Toggle between styles with keybinding

For users on Neovim 0.5-0.8, pin to this version:

```lua
-- Using Lazy
{ "navarasu/onedark.nvim", version = "v0.1.0" }

-- Using Packer
use { "navarasu/onedark.nvim", tag = "v0.1.0" }
```

---

## Upgrade Guide

### From v0.1.0 to Latest

If you're upgrading to the latest version:

**1. Check Neovim version:**
```bash
nvim --version  # Must be 0.9.0 or higher
```

**2. Update TreeSitter highlights (if you customize):**
- Replace `@markup.emphasis` with `@markup.italic`
- Replace `@markup.strike` with `@markup.strikethrough`
- Replace `@text.*` with `@markup.*` equivalents

**3. Benefit from new features:**
- DiagnosticUnnecessary now highlights unused code
- Git conflict markers have colored backgrounds
- IndentBlankline v3 rainbow scope colors
- Better MatchParen visibility in comments
- Lualine improvements in Neovim 0.11+

**No config changes required** - all changes are backward compatible for setup options!

---

## Links

- [Repository](https://github.com/navarasu/onedark.nvim)
- [Issues](https://github.com/navarasu/onedark.nvim/issues)
- [Pull Requests](https://github.com/navarasu/onedark.nvim/pulls)
