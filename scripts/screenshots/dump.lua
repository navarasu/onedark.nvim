-- Highlight sample.rb with onedark in a clean Neovim and write the real colours as JSON for render.py.
-- nvim -u NONE -i NONE --headless -l dump.lua <repo> <style> <dark|light> <out.json>
-- Needs a Ruby treesitter parser: set ONEDARK_TS_RTP to a directory with parser/ruby.so and queries/ruby/.
local here = vim.fs.dirname(debug.getinfo(1, "S").source:sub(2))
local repo, style, bg, out = arg[1], arg[2], arg[3], arg[4]
if os.getenv("ONEDARK_TS_RTP") then vim.opt.rtp:prepend(os.getenv("ONEDARK_TS_RTP")) end
vim.opt.rtp:prepend(repo)
vim.o.termguicolors = true
vim.o.background = bg
require("onedark").setup({ style = style })
require("onedark").load()
vim.cmd.edit(here .. "/sample.rb")
assert(pcall(vim.treesitter.start, 0, "ruby"), "no Ruby treesitter parser: set ONEDARK_TS_RTP")
vim.treesitter.get_parser(0):parse()

local function hl(name) -- Neovim's fallback: @a.b.ruby -> @a.b -> @a
  while name do
    local h = vim.api.nvim_get_hl(0, { name = name, link = false })
    if next(h) then return h end
    name = name:match("^(.+)%.[^.]+$")
  end
  return {}
end
local hex = function(n) return n and string.format("#%06x", n) or nil end
local normal = hl("Normal")

-- one run per span of characters with the same colour, as Neovim draws them
local lines = {}
for row, text in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
  local runs, cur = {}, nil
  for col = 0, #text - 1 do
    local caps = vim.inspect_pos(0, row - 1, col, { treesitter = true, syntax = false, extmarks = false, semantic_tokens = false }).treesitter
    table.sort(caps, function(a, b) return (a.metadata and a.metadata.priority or 100) < (b.metadata and b.metadata.priority or 100) end)
    local fg, it, bd = normal.fg, false, false
    for _, c in ipairs(caps) do
      local h = hl(c.hl_group)
      if h.fg then fg = h.fg end
      if h.italic ~= nil then it = h.italic end
      if h.bold ~= nil then bd = h.bold end
    end
    local key = table.concat({ fg, tostring(it), tostring(bd) }, ",")
    if cur and cur.key == key then cur.text = cur.text .. text:sub(col + 1, col + 1)
    else cur = { key = key, text = text:sub(col + 1, col + 1), fg = hex(fg), italic = it, bold = bd }; table.insert(runs, cur) end
  end
  for _, r in ipairs(runs) do r.key = nil end
  table.insert(lines, runs)
end

local ui = {}
for _, g in ipairs({ "Normal", "LineNr", "CursorLine", "CursorLineNr", "NvimTreeNormal", "NvimTreeFolderName",
  "NvimTreeRootFolder", "NvimTreeFolderIcon", "NvimTreeSpecialFile", "DiagnosticWarn", "DiagnosticInfo",
  "DiagnosticVirtualTextWarn", "DiagnosticVirtualTextInfo", "DiagnosticSignWarn", "DiagnosticSignInfo",
  "Pmenu", "PmenuSel", "PmenuSbar", "PmenuThumb", "CmpItemAbbrMatch", "CmpItemKindMethod", "CmpItemKindFunction", "CmpItemKindProperty" }) do
  local h = hl(g)
  ui[g] = { fg = hex(h.fg), bg = hex(h.bg) }
end
local f = assert(io.open(out, "w"))
f:write(vim.json.encode({ style = style, bg = bg, lines = lines, ui = ui,
  lualine = require("lualine.themes.onedark"), c = require("onedark.colors") }))
f:close()
