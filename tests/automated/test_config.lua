-- Automated tests for onedark.nvim config behaviour (background switching, links, plugins)
-- Run with: nvim --headless -u tests/test-init.lua -c "luafile tests/automated/test_config.lua"

local palette = require('onedark.palette')
local passed, failed = 0, 0

local function test(name, fn)
  local ok, err = pcall(fn)
  print((ok and "✓ " or "✗ ") .. name .. (ok and "" or (": " .. tostring(err))))
  if ok then passed = passed + 1 else failed = failed + 1 end
end

local function bg_of(group)
  return vim.api.nvim_get_hl(0, { name = group, link = false }).bg
end

local function hex(color)
  return tonumber(color:sub(2), 16)
end

local function eq(actual, expected, what)
  assert(actual == expected, string.format("%s: expected %s, got %s", what, tostring(expected), tostring(actual)))
end

-- Start every test from the same state: dark background, given style
local function reset(opts)
  vim.o.background = 'dark'
  require('onedark').setup(vim.tbl_extend('force', { style = 'dark', highlights = {} }, opts or {}))
  require('onedark').set_options('highlights', (opts or {}).highlights or {})
  require('onedark').set_options('dark_style', nil)
  require('onedark').load()
end

print("\n" .. string.rep("=", 60))
print("Running onedark.nvim config tests")
print(string.rep("=", 60) .. "\n")

test("set bg=light then bg=dark returns to dark (fix #260)", function()
  reset()
  vim.o.background = 'light'
  eq(vim.g.onedark_config.style, 'dark', "style is kept after bg=light")
  eq(bg_of('Normal'), hex(palette.light.bg0), "dark's light version is light")
  vim.o.background = 'dark'
  eq(bg_of('Normal'), hex(palette.dark.bg0), "Normal bg after bg=dark")
end)

test("bg=dark restores the chosen dark style, not the default (fix #260)", function()
  reset({ style = 'darker' })
  vim.o.background = 'light'
  vim.o.background = 'dark'
  eq(vim.g.onedark_config.style, 'darker', "style after round trip")
  eq(bg_of('Normal'), hex(palette.darker.bg0), "Normal bg after round trip")
end)

test("every style has its own light version with bg=light", function()
  for _, style in ipairs({ 'darker', 'cool', 'deep', 'warm', 'warmer' }) do
    reset({ style = style })
    vim.o.background = 'light'
    eq(vim.g.onedark_config.style, style, "style kept for " .. style)
    eq(bg_of('Normal'), hex(palette['light_' .. style].bg0), "Normal bg for " .. style .. " light")
    eq(vim.api.nvim_get_hl(0, { name = 'Keyword' }).fg, hex(palette['light_' .. style].purple), "Keyword for " .. style .. " light")
  end
end)

test("light versions are distinct and keep the sidebar darker", function()
  local seen = {}
  for _, name in ipairs({ 'light', 'light_darker', 'light_cool', 'light_deep', 'light_warm', 'light_warmer' }) do
    local p = palette[name]
    assert(not seen[p.bg0], name .. " bg0 repeats " .. tostring(seen[p.bg0]))
    seen[p.bg0] = name
    assert(hex(p.bg_d) < hex(p.bg0), name .. " sidebar should be darker than the editor")
  end
end)

test("style='light' then bg=dark goes back to dark", function()
  reset({ style = 'light' })
  vim.o.background = 'dark'
  eq(vim.g.onedark_config.style, 'dark', "style")
  eq(bg_of('Normal'), hex(palette.dark.bg0), "Normal bg")
end)

test("toggle in light mode cycles the light versions", function()
  reset()
  vim.o.background = 'light'
  require('onedark').toggle()
  eq(vim.g.onedark_config.style, 'darker', "style after first press")
  eq(vim.o.background, 'light', "background stays light")
  eq(bg_of('Normal'), hex(palette.light_darker.bg0), "Normal bg")
end)

test("setup({style='light'}) loads light even when bg=dark (fix #173)", function()
  reset({ style = 'light' })
  eq(vim.g.onedark_config.style, 'light', "style")
  eq(vim.o.background, 'light', "background follows the light style")
  eq(bg_of('Normal'), hex(palette.light.bg0), "Normal bg")
end)

test("highlights with link are applied as links (fix #257)", function()
  reset({ highlights = { OnedarkTestLink = { link = 'ErrorMsg' } } })
  eq(vim.api.nvim_get_hl(0, { name = 'OnedarkTestLink' }).link, 'ErrorMsg', "link target")
end)

test("Snacks picker and explorer use the sidebar background (fix #261)", function()
  reset({ style = 'darker' })
  eq(bg_of('SnacksPicker'), hex(palette.darker.bg_d), "SnacksPicker bg")
  eq(bg_of('SnacksPickerList'), hex(palette.darker.bg_d), "SnacksPickerList bg")
end)

test("theme_colors overrides a colour for one style only (PR #226, fix #70)", function()
  reset({ style = 'darker', theme_colors = { darker = { bg0 = '#000000' } } })
  eq(bg_of('Normal'), 0, "darker Normal bg")
  reset({ style = 'dark' })
  eq(bg_of('Normal'), hex(palette.dark.bg0), "dark Normal bg unchanged")
  require('onedark').set_options('theme_colors', {})
end)

test("vim-sneak highlights exist (PR #263)", function()
  reset()
  assert(next(vim.api.nvim_get_hl(0, { name = 'Sneak' })), "Sneak not defined")
  assert(next(vim.api.nvim_get_hl(0, { name = 'SneakLabel' })), "SneakLabel not defined")
end)

test("toggle cycles through every style and back to dark", function()
  reset()
  local seen = {}
  for _ = 1, 7 do
    require('onedark').toggle()
    local style = vim.g.onedark_config.style
    table.insert(seen, style)
    eq(vim.o.background, style == 'light' and 'light' or 'dark', "background for " .. style)
    eq(bg_of('Normal'), hex(palette[style].bg0), "Normal bg for " .. style)
  end
  eq(table.concat(seen, ","), "darker,cool,deep,warm,warmer,light,dark", "toggle order")
end)

test("toggle starts from the style chosen in setup", function()
  reset({ style = 'warm' })
  require('onedark').toggle()
  eq(vim.g.onedark_config.style, 'warmer', "style after first press")
end)

test("Snacks picker has no background when transparent", function()
  reset({ transparent = true })
  eq(bg_of('SnacksPicker'), nil, "SnacksPicker bg")
  eq(bg_of('SnacksPickerList'), nil, "SnacksPickerList bg")
  require('onedark').set_options('transparent', false)
end)

test("terminal black and white follow the background", function()
  reset({ style = 'dark' })
  eq(vim.g.terminal_color_0, palette.dark.black, "dark: color0 is black")
  eq(vim.g.terminal_color_7, palette.dark.fg, "dark: color7 is fg")
  vim.o.background = 'light'
  eq(vim.g.terminal_color_0, palette.light.bg3, "light: color0 is near the background")
  eq(vim.g.terminal_color_7, palette.light.light_grey, "light: color7 is dim text")
  eq(vim.g.terminal_color_15, palette.light.fg, "light: color15 is fg")
end)

test("selection and search text is readable in every style", function()
  local function lum(n) local t = {} for i, sh in ipairs({ 16, 8, 0 }) do local x = bit.band(bit.rshift(n, sh), 255) / 255; t[i] = x <= 0.04045 and x / 12.92 or ((x + 0.055) / 1.055) ^ 2.4 end return 0.2126 * t[1] + 0.7152 * t[2] + 0.0722 * t[3] end
  local function cr(a, b) local x, y = lum(a), lum(b); if x < y then x, y = y, x end return (x + 0.05) / (y + 0.05) end
  for _, bg in ipairs({ 'dark', 'light' }) do
    for _, style in ipairs({ 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer' }) do
      reset({ style = style })
      vim.o.background = bg
      for _, group in ipairs({ 'PmenuSel', 'ToolbarButton', 'Search', 'Sneak', 'SneakLabel', 'MiniTablineTabpagesection' }) do
        local h = vim.api.nvim_get_hl(0, { name = group })
        local ratio = cr(h.fg, h.bg)
        assert(ratio >= 4.5, string.format("%s in %s/%s: contrast %.2f", group, style, bg, ratio))
      end
    end
  end
end)

pcall(reset)
print("\n" .. string.rep("=", 60))
print(string.format("Test Results: %d passed, %d failed", passed, failed))
print(string.rep("=", 60) .. "\n")
os.exit(failed > 0 and 1 or 0)
