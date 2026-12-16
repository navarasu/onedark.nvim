<h1 align="left">
<picture>
  <source media="(prefers-color-scheme: light)" srcset=".github/logo/lockup-light.svg">
  <img height="90" alt="One Dark Classic" src=".github/logo/lockup-dark.svg">
</picture>
</h1>

<p>
<a href="#neovim"><img alt="Neovim 0.9+" src="https://img.shields.io/badge/Neovim-0.9%2B-57a143?logo=neovim&logoColor=white"></a>
<a href="https://marketplace.visualstudio.com/items?itemName=navarasu.onedark-classic"><img alt="VS Code Marketplace" src="https://img.shields.io/badge/VS%20Code-Marketplace-61afef"></a>
<a href="https://open-vsx.org/extension/navarasu/onedark-classic"><img alt="Open VSX" src="https://img.shields.io/open-vsx/v/navarasu/onedark-classic?label=Open%20VSX&color=c678dd"></a>
<a href="#jetbrains-ides"><img alt="JetBrains IDEs" src="https://img.shields.io/badge/JetBrains-IntelliJ%20%C2%B7%20Android%20Studio-d19a66?logo=jetbrains&logoColor=white"></a>
<a href="https://github.com/navarasu/onedark-sublime"><img alt="Sublime Text" src="https://img.shields.io/badge/Sublime%20Text-onedark--sublime-ff9800?logo=sublimetext&logoColor=white"></a>
<a href="#terminals-and-tools"><img alt="Terminals" src="https://img.shields.io/badge/Terminals-Ghostty%20%C2%B7%20kitty%20%C2%B7%20WezTerm%20%C2%B7%20iTerm2-56b6c2?logo=gnometerminal&logoColor=white"></a>
<a href="#ai-coding-clis"><img alt="AI coding CLIs" src="https://img.shields.io/badge/AI%20CLIs-Claude%20Code%20%C2%B7%20opencode%20%C2%B7%20pi%20%C2%B7%20Gemini%20%C2%B7%20Codex-c678dd"></a>
<br>
<a href="https://github.com/navarasu/onedark.nvim/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/navarasu/onedark.nvim?color=e5c07b"></a>
<a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-e86671"></a>
</p>

<h4><div align="right">
    <a href="#styles">Styles</a>
    <span> | </span>
    <a href="#install">Install</a>
    <span> | </span>
    <a href="docs/neovim.md">Neovim configuration</a>
    <span> | </span>
    <a href="https://navarasu.com/onedark/">Website</a>
    <span> &nbsp;&nbsp;&nbsp; &nbsp; </span>
</div></h4>

**One Dark Classic** is the One Dark theme from Atom, with the colours picked by hand into six dark styles
and a light version of each. It started in 2021 as onedark.nvim, a Neovim theme, and the same palette now
themes **VS Code, JetBrains IDEs, Sublime Text and your terminal**, and your AI agent: Claude Code, opencode, pi,
Gemini CLI and Codex. Made by [Navarasu](https://navarasu.com).
See every style in every app at **[navarasu.com/onedark](https://navarasu.com/onedark/)**.

<img alt="One Dark Classic - Dark in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-dark.png">

## Styles

Six dark styles, each with a light version, the same in every app. Above: **Dark**.

<img alt="One Dark Classic - Darker in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-darker.png">
<img alt="One Dark Classic - Cool in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-cool.png">
<img alt="One Dark Classic - Deep in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-deep.png">
<img alt="One Dark Classic - Warm in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-warm.png">
<img alt="One Dark Classic - Warmer in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-warmer.png">

And the light version of each:

<img alt="One Dark Classic - Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light.png">
<img alt="One Dark Classic - Darker Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light-darker.png">
<img alt="One Dark Classic - Cool Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light-cool.png">
<img alt="One Dark Classic - Deep Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light-deep.png">
<img alt="One Dark Classic - Warm Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light-warm.png">
<img alt="One Dark Classic - Warmer Light in Neovim, VS Code, a terminal and Claude Code" src=".github/screenshots/showcase-light-warmer.png">

## Install

Each style has the same name in every app:

| Style | Neovim | VS Code and Sublime Text | Terminals and JetBrains IDEs | Files in [extras/](extras) |
|---|---|---|---|---|
| Dark | `dark` | Dark, Light | One Dark Classic - Dark, One Dark Classic - Light | `onedark_dark`, `onedark_light` |
| Darker | `darker` | Darker, Darker Light | One Dark Classic - Darker, One Dark Classic - Darker Light | `onedark_darker`, `onedark_light_darker` |
| Cool | `cool` | Cool, Cool Light | One Dark Classic - Cool, One Dark Classic - Cool Light | `onedark_cool`, `onedark_light_cool` |
| Deep | `deep` | Deep, Deep Light | One Dark Classic - Deep, One Dark Classic - Deep Light | `onedark_deep`, `onedark_light_deep` |
| Warm | `warm` | Warm, Warm Light | One Dark Classic - Warm, One Dark Classic - Warm Light | `onedark_warm`, `onedark_light_warm` |
| Warmer | `warmer` | Warmer, Warmer Light | One Dark Classic - Warmer, One Dark Classic - Warmer Light | `onedark_warmer`, `onedark_light_warmer` |

### Neovim

Neovim 0.9+ (for 0.5-0.8, use [v0.1.0](https://github.com/navarasu/onedark.nvim/tree/v0.1.0)). With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "navarasu/onedark.nvim",
  priority = 1000,
  config = function()
    require('onedark').setup { style = 'deep' }
    require('onedark').load()
  end
}
```

For Java, use jdtls (`:MasonInstall jdtls`) so parameters keep their colour everywhere, as in JetBrains.

The light version is used when `background` is light, so `:set bg=light` switches to it. Other plugin managers,
all the options, customization and the supported plugins are in the [Neovim guide](docs/neovim.md).

---

### VS Code, Cursor, Windsurf, Antigravity and VSCodium

Install **One Dark Classic** from the [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=navarasu.onedark-classic)
or [Open VSX](https://open-vsx.org/extension/navarasu/onedark-classic). Cursor, Windsurf, Antigravity and VSCodium
install from Open VSX: search for **One Dark Classic** in their Extensions view. From the command line:

```sh
code --install-extension navarasu.onedark-classic   # or cursor, windsurf, codium
```

Then pick a theme with **Preferences: Color Theme**. To switch between dark and light with your system
appearance, add this to `settings.json`:

```json
"window.autoDetectColorScheme": true,
"workbench.preferredDarkColorTheme": "Deep",
"workbench.preferredLightColorTheme": "Deep Light"
```

---

### Sublime Text

The schemes are in [onedark-sublime](https://github.com/navarasu/onedark-sublime). Open
**Preferences > Browse Packages...** and clone it into that folder as `One Dark Classic`:

```sh
# macOS
git clone https://github.com/navarasu/onedark-sublime ~/Library/Application\ Support/Sublime\ Text/Packages/One\ Dark\ Classic
# Linux
git clone https://github.com/navarasu/onedark-sublime ~/.config/sublime-text/Packages/One\ Dark\ Classic
# Windows (PowerShell)
git clone https://github.com/navarasu/onedark-sublime "$env:APPDATA\Sublime Text\Packages\One Dark Classic"
```

Without git, download the [zip](https://github.com/navarasu/onedark-sublime/archive/refs/heads/master.zip),
unzip it there and rename the folder to `One Dark Classic`. With git, run `git pull` in that folder to update.

Pick a scheme with **UI: Select Color Scheme**, or follow the system appearance in your settings:

```json
"color_scheme": "auto",
"dark_color_scheme": "Packages/One Dark Classic/Dark.sublime-color-scheme",
"light_color_scheme": "Packages/One Dark Classic/Light.sublime-color-scheme"
```

---

### JetBrains IDEs

IntelliJ IDEA, Android Studio, CLion, DataGrip, DataSpell, GoLand, MPS, PhpStorm, PyCharm, Rider, RubyMine,
RustRover, WebStorm, and the remote clients (Code With Me Guest, JetBrains Client, JetBrains Gateway),
version 2025.3 or newer (Android Studio Panda or newer). Open
**Settings > Plugins > Marketplace**, search for **One Dark Classic** and install it, or get it from the
[JetBrains Marketplace](https://plugins.jetbrains.com/plugin/37405-one-dark-classic). Without the Marketplace,
download `onedark-classic.jar` from the [latest release](https://github.com/navarasu/onedark.nvim/releases/latest)
and use **Settings > Plugins > ⚙ > Install Plugin from Disk...**.

Pick a style in **Settings > Appearance & Behavior > Appearance > Theme**. Each theme sets its matching editor
colour scheme. To switch between dark and light with your system appearance, tick **Sync with OS** there and
choose the dark and light styles.

---

### Zed

Open **zed: extensions** from the command palette, search for **One Dark Classic** and install it. Without the
extension, download the theme file into Zed's themes folder:

```sh
# macOS and Linux
mkdir -p ~/.config/zed/themes
curl -fLo ~/.config/zed/themes/one-dark-classic.json \
  https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/zed/themes/one-dark-classic.json
# Windows (PowerShell)
mkdir -Force "$env:APPDATA\Zed\themes"
iwr https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/zed/themes/one-dark-classic.json `
  -OutFile "$env:APPDATA\Zed\themes\one-dark-classic.json"
```

Pick a style with **theme selector: toggle** (`cmd-k cmd-t`, or `ctrl-k ctrl-t` on Linux and Windows). To switch
between dark and light with your system appearance, add this to `settings.json`:

```json
"theme": {
  "mode": "system",
  "dark": "One Dark Classic Deep",
  "light": "One Dark Classic Deep Light"
}
```

---

### Terminals and tools

The examples use `onedark_dark`: replace it with any file name from the [table](#install).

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
Then set `config.color_scheme = "One Dark Classic - Dark"` in `~/.wezterm.lua` (the name is `One Dark Classic - Darker`, `One Dark Classic - Deep Light` and so on for the other styles).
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
Then set `"colorScheme": "One Dark Classic - Dark"` in your profile.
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

The files are generated from the palette, so they always match the editor. After changing
`lua/onedark/palette.lua`, run `nvim -l scripts/extras.lua`.

### AI coding CLIs

<img alt="One Dark Classic - Deep in Claude Code, opencode and pi" src=".github/screenshots/ai-clis.png">

These themes colour the CLI itself (borders, diffs, code, messages), not the terminal background.
Use them with the matching terminal theme above. The examples use `onedark_dark`: replace it with any
file name from the [table](#install).

<details>
<summary><b>Claude Code</b></summary>

All 12 styles come as a plugin. Run inside Claude Code:
```
/plugin marketplace add navarasu/onedark.nvim
/plugin install onedark-classic@navarasu
```
Then pick **One Dark Classic - Dark** in `/theme`, or set `"theme": "custom:onedark-classic:onedark_dark"`
in `~/.claude/settings.json`.

- In tmux, Claude Code uses only 256 colours. Start it with `CLAUDE_CODE_TMUX_TRUECOLOR=1` for the exact colours.
- Code inside diffs keeps Claude Code's own syntax colours: a theme can't change them.
</details>

<details>
<summary><b>opencode</b></summary>

```sh
mkdir -p ~/.config/opencode/themes
curl -fsSL -o ~/.config/opencode/themes/onedark_dark.json https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/opencode/onedark_dark.json
```
Then pick `onedark_dark` in `/themes`.
Each file holds a dark style and its light version (`onedark_dark` = Dark + Light), and opencode
follows your system appearance. There are 6 files: dark, darker, cool, deep, warm, warmer.
</details>

<details>
<summary><b>pi</b></summary>

```sh
mkdir -p ~/.pi/agent/themes
curl -fsSL -o ~/.pi/agent/themes/onedark_dark.json https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/pi/onedark_dark.json
```
Then pick it in `/settings` > Theme. To follow the terminal's light/dark appearance, download both files and set
`"theme": "onedark_light/onedark_dark"` in `~/.pi/agent/settings.json`.
</details>

<details>
<summary><b>Gemini CLI</b></summary>

All 12 styles come as an extension:
```sh
gemini extensions install https://github.com/navarasu/onedark.nvim
```
Restart Gemini CLI, then pick **One Dark Classic - Dark (onedark-classic)** in `/theme`.
Gemini CLI colours code by role (keywords blue, strings yellow), so code looks close to One Dark but not the same.
</details>

<details>
<summary><b>Codex CLI</b></summary>

Codex lets a theme colour code and diffs:
```sh
mkdir -p ~/.codex/themes
curl -fsSL -o ~/.codex/themes/onedark_dark.tmTheme https://raw.githubusercontent.com/navarasu/onedark.nvim/master/extras/codex/onedark_dark.tmTheme
```
Then pick it in `/theme`, or add this to `~/.codex/config.toml`:
```toml
[tui]
theme = "onedark_dark"
```
</details>

## Reference
* [tokyodark.nvim](https://github.com/tiagovla/tokyodark.nvim)
* [one-dark-theme](https://github.com/andresmichel/one-dark-theme)

## Contributing

Pull requests are welcome 🎉👍.

If One Dark Classic is useful to you, you can support it on [GitHub Sponsors](https://github.com/sponsors/navarasu) ❤️.

## License

[MIT](https://choosealicense.com/licenses/mit/)

---

Made by [Navarasu](https://navarasu.com) · [navarasu.com](https://navarasu.com)
