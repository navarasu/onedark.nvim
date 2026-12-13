-- Check that generated extras carry the right palette colours
-- Run with: nvim -l tests/automated/test_extras.lua
local root = vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(vim.fs.normalize(debug.getinfo(1, "S").source:sub(2)))))
package.path = root .. "/lua/?.lua;" .. package.path
local palette = require("onedark.palette")
local passed, failed = 0, 0

local function read(path)
  local f = assert(io.open(root .. "/extras/" .. path, "rb"), "missing extras/" .. path)
  local s = f:read("*a"); f:close(); return s
end

local function has(path, line)
  assert(read(path):find(line, 1, true), path .. " has no line: " .. line)
end

local function test(name, fn)
  local ok, err = pcall(fn)
  io.write((ok and "✓ " or "✗ ") .. name .. (ok and "" or (": " .. tostring(err))) .. "\n")
  if ok then passed = passed + 1 else failed = failed + 1 end
end

for _, style in ipairs({ "dark", "darker", "cool", "deep", "warm", "warmer", "light",
                         "light_darker", "light_cool", "light_deep", "light_warm", "light_warmer" }) do
  local c = palette[style]
  test("extras for " .. style .. " use the palette", function()
    has("ghostty/onedark_" .. style, "background = " .. c.bg0)
    has("ghostty/onedark_" .. style, "palette = 1=" .. c.red)
    has("kitty/onedark_" .. style .. ".conf", "background " .. c.bg0)
    has("kitty/onedark_" .. style .. ".conf", "color4 " .. c.blue)
    has("kitty/onedark_" .. style .. ".conf", "color0 " .. (style:match("^light") and c.bg3 or c.black))
    has("kitty/onedark_" .. style .. ".conf", "color7 " .. (style:match("^light") and c.light_grey or c.fg))
    has("alacritty/onedark_" .. style .. ".toml", 'foreground = "' .. c.fg .. '"')
    has("alacritty/onedark_" .. style .. ".toml", 'green = "' .. c.green .. '"')
    has("wezterm/onedark_" .. style .. ".toml", 'background = "' .. c.bg0 .. '"')
    has("windows_terminal/onedark_" .. style .. ".json", '"purple": "' .. c.purple .. '"')
    has("tmux/onedark_" .. style .. ".tmux", "fg=" .. c.bg0 .. ",bg=" .. c.blue)
    has("tmux/onedark_" .. style .. ".tmux", 'mode-style "fg=' .. (style:match("^light") and c.fg or c.bg0) .. ",bg=" .. c.bg_blue .. '"')
    has("fzf/onedark_" .. style .. ".sh", "bg:" .. c.bg0)
    has("lazygit/onedark_" .. style .. ".yml", 'activeBorderColor: ["' .. c.blue .. '"')
    has("delta/onedark_" .. style .. ".gitconfig", (style:match("^light") and "light" or "dark") .. " = true")
    -- iTerm2 stores 0-1 floats: check the background red component
    local r = tonumber(c.bg0:sub(2, 3), 16) / 255
    assert(read("iterm/onedark_" .. style .. ".itermcolors"):find(string.format(
      "<key>Background Color</key>.-<key>Red Component</key><real>%.6f</real>", r)), "iterm background")
  end)
end

-- WCAG contrast ratio of two #rrggbb colours
local function contrast(a, b)
  local function lum(hex)
    local t = {}
    for i = 0, 2 do
      local v = tonumber(hex:sub(2 + i * 2, 3 + i * 2), 16) / 255
      t[i + 1] = v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
    end
    return 0.2126 * t[1] + 0.7152 * t[2] + 0.0722 * t[3]
  end
  local x, y = lum(a), lum(b)
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end

local pkg = vim.json.decode(read("vscode/package.json"))
local listed = {}
for _, t in ipairs(pkg.contributes.themes) do listed[t.path] = t end

for _, style in ipairs({ "dark", "darker", "cool", "deep", "warm", "warmer", "light",
                         "light_darker", "light_cool", "light_deep", "light_warm", "light_warmer" }) do
  local c = palette[style]
  local light = style:match("^light") ~= nil
  test("vscode theme for " .. style, function()
    local path = "./themes/onedark_" .. style .. ".json"
    local theme = vim.json.decode(read("vscode/themes/onedark_" .. style .. ".json"))
    local entry = assert(listed[path], "package.json does not list " .. path)
    assert(entry.label == theme.name, "label " .. entry.label .. " ~= name " .. theme.name)
    assert(entry.uiTheme == (light and "vs" or "vs-dark"), "uiTheme " .. entry.uiTheme)
    assert(theme.type == (light and "light" or "dark"), "type " .. theme.type)
    local col = theme.colors
    assert(col["editor.background"] == c.bg0 and col["editor.foreground"] == c.fg, "editor colours")
    assert(col["sideBar.background"] == c.bg_d, "sidebar uses bg_d")
    assert(col["terminal.ansiBlack"] == (light and c.bg3 or c.black), "terminal colour 0")
    assert(col["terminal.ansiBlue"] == c.blue, "terminal colour 4")
    local scopes = {}
    for _, r in ipairs(theme.tokenColors) do
      for _, sc in ipairs(r.scope) do scopes[sc] = r.settings end
    end
    assert(scopes["comment"].foreground == c.grey and scopes["comment"].fontStyle == "italic", "comment")
    assert(scopes["string"].foreground == c.green, "string")
    assert(scopes["keyword"].foreground == c.purple, "keyword")
    assert(scopes["entity.name.function"].foreground == c.blue, "function")
    -- text drawn on coloured backgrounds stays readable
    for _, pair in ipairs({
      { "editorSuggestWidget.selectedForeground", "editorSuggestWidget.selectedBackground" },
      { "button.foreground", "button.background" },
      { "activityBarBadge.foreground", "activityBarBadge.background" },
      { "tab.activeForeground", "tab.activeBackground" },
      { "statusBar.foreground", "statusBar.background" },
      { "sideBar.foreground", "sideBar.background" }, { "badge.foreground", "badge.background" }, { "statusBarItem.remoteForeground", "statusBarItem.remoteBackground" }, { "statusBar.debuggingForeground", "statusBar.debuggingBackground" },
    }) do
      local r = contrast(col[pair[1]], col[pair[2]])
      assert(r >= 4.5, string.format("%s on %s: %.2f < 4.5", pair[1], pair[2], r))
    end
  end)
end

for _, style in ipairs({ "dark", "darker", "cool", "deep", "warm", "warmer", "light",
                         "light_darker", "light_cool", "light_deep", "light_warm", "light_warmer" }) do
  local c = palette[style]
  test("sublime scheme for " .. style, function()
    local s = vim.json.decode(read("sublime/onedark_" .. style .. ".sublime-color-scheme"))
    local vs = vim.json.decode(read("vscode/themes/onedark_" .. style .. ".json"))
    assert(s.name == vs.name, "name " .. s.name)
    assert(s.globals.background == c.bg0 and s.globals.foreground == c.fg, "editor colours")
    assert(s.globals.line_highlight == c.bg1 and s.globals.selection == c.bg3, "line and selection")
    local rules = {}
    for _, r in ipairs(s.rules) do
      for sc in r.scope:gmatch("[^,]+") do rules[vim.trim(sc)] = r end
    end
    assert(rules["comment"].foreground == c.grey and rules["comment"].font_style == "italic", "comment")
    assert(rules["string"].foreground == c.green, "string")
    assert(rules["keyword"].foreground == c.purple, "keyword")
    assert(rules["entity.name.function"].foreground == c.blue, "function")
    -- same token rules as the VS Code theme, plus Go and Rust type names (storage.type in Sublime's syntaxes only)
    -- the Sublime LSP opt-in with its five fallback scopes, static properties and three rust-analyzer rules, and four rules for its JavaScript syntax
    assert(#s.rules == #vs.tokenColors + 14, #s.rules .. " rules, vscode has " .. #vs.tokenColors)
    assert(rules["storage.type.rust"].foreground == c.yellow, "rust type names")
    assert(rules["meta.semantic-token"].background == "#00000001", "LSP semantic opt-in")
    assert(rules["support.type.lsp"].foreground == c.orange, "LSP builtin types")
  end)
end

test("terminal themes are named One Dark Classic plus the style, VS Code is named by style", function()
  local want = { dark = "One Dark Classic - Dark", deep = "One Dark Classic - Deep", light = "One Dark Classic - Light",
                 light_deep = "One Dark Classic - Deep Light", darker = "One Dark Classic - Darker" }
  for style, name in pairs(want) do
    local got = vim.json.decode(read("windows_terminal/onedark_" .. style .. ".json")).name
    assert(got == name, style .. ": " .. got)
  end
  assert(vim.json.decode(read("vscode/themes/onedark_darker.json")).name == "Darker", "vscode darker")
  assert(vim.json.decode(read("vscode/themes/onedark_light_deep.json")).name == "Deep Light", "vscode light_deep")
  assert(vim.json.decode(read("vscode/themes/onedark_dark.json")).name == "Dark", "vscode dark")
  assert(vim.json.decode(read("vscode/themes/onedark_light.json")).name == "Light", "vscode light")
end)

test("package.json lists exactly the 12 themes", function()
  assert(#pkg.contributes.themes == 12, #pkg.contributes.themes .. " themes")
end)

io.write(string.format("Extras tests: %d passed, %d failed\n", passed, failed))
os.exit(failed > 0 and 1 or 0)
