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

io.write(string.format("Extras tests: %d passed, %d failed\n", passed, failed))
os.exit(failed > 0 and 1 or 0)
