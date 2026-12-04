#!/usr/bin/env python3
# Make the 12 Neovim screenshots in .github/screenshots/ (nvim-<style>.png, nvim-light-<style>.png).
#
#   ONEDARK_TS_RTP=<dir with parser/ruby.so and queries/ruby/> python3 scripts/screenshots/render.py
#
# For each style, dump.lua highlights sample.rb with onedark in a clean Neovim (treesitter) and writes the
# real colours. This script draws a Neovim window with them (nvim-tree, relative numbers, rubocop
# diagnostics, lualine, style name in the corner), screenshots it with headless Chrome and saves a
# 256-colour PNG. Needs Neovim 0.10+, Google Chrome, Pillow, JetBrainsMono Nerd Font and DIN Condensed (macOS).
import html, json, os, subprocess, tempfile
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
DEST = os.path.join(REPO, ".github", "screenshots")
CHROME = os.environ.get("CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome")
STYLES = ["dark", "darker", "cool", "deep", "warm", "warmer"]
W, H = 1056, 800              # CSS px, rendered at 2x then scaled to 1600 wide
CUR, CURCOL = 15, 12          # cursor on the "f" of palette.fetch
WARN, INFO = 14, 17           # rubocop warning / info lines
UNDER = {WARN: "fallback", INFO: "private"}
I = dict(sep_r="", sep_l="", warn="", info="", ruby="", open="",
         closed="", dir_open="", dir="", rubocop="", gem="", lock="", md="")
e = html.escape


def label(style, bg):
    if bg == "dark":
        return style.capitalize()
    return "Light" if style == "dark" else style.capitalize() + " Light"


def page(d):
    c, ll = d["c"], d["lualine"]
    u = {k: (v if isinstance(v, dict) else {}) for k, v in d["ui"].items()}  # empty groups come back as []
    g = lambda grp, key="fg", default=None: u.get(grp, {}).get(key) or default
    bg, fg = g("Normal", "bg"), g("Normal")
    warn, info = g("DiagnosticWarn"), g("DiagnosticInfo")

    def sp(t, col=None, b=None, it=False, bold=False, under=None):
        st = (f"color:{col};" if col else "") + (f"background:{b};" if b else "") + ("font-style:italic;" if it else "") \
            + ("font-weight:700;" if bold else "") + (f"text-decoration:underline wavy {under};text-underline-offset:4px;" if under else "")
        return f'<span style="{st}">{e(t)}</span>'

    rows = []
    for n, runs in enumerate(d["lines"], 1):
        cur, text = n == CUR, "".join(r["text"] for r in runs)
        sign = sp(I["warn"], g("DiagnosticSignWarn", default=warn)) if n == WARN else \
            sp(I["info"], g("DiagnosticSignInfo", default=info)) if n == INFO else " "
        num = sp(f"{n if cur else abs(n - CUR):>3} ", g("CursorLineNr" if cur else "LineNr"), bold=cur)
        word = UNDER.get(n)
        start = text.find(word) if word else -1
        body, pos = "", 0
        for r in runs:
            for ch in r["text"]:
                if cur and pos == CURCOL:
                    body += sp(ch, bg, fg)  # block cursor
                else:
                    under = (warn if n == WARN else info) if start <= pos < start + len(word or "") and start >= 0 else None
                    body += sp(ch, r["fg"], it=r["italic"], bold=r["bold"], under=under)
                pos += 1
        if n == WARN:
            body += "    " + sp(" ● Unused method argument - `fallback`. ", g("DiagnosticVirtualTextWarn"), g("DiagnosticVirtualTextWarn", "bg"))
        if n == INFO:
            body += "    " + sp(" ● Keep a blank line before and after `private`. ", g("DiagnosticVirtualTextInfo"), g("DiagnosticVirtualTextInfo", "bg"))
        rows.append(f'<div class="ln{" cur" if cur else ""}"><span class="sg">{sign}</span>{num}<span>{body}</span></div>')

    sel_fg = g("PmenuSel")
    items = [("fetch", "Method", "CmpItemKindMethod"), ("fetch_values", "Method", "CmpItemKindMethod"),
             ("filter_map", "Method", "CmpItemKindMethod"), ("find", "Method", "CmpItemKindMethod"),
             ("flat_map", "Method", "CmpItemKindMethod"), ("freeze", "Method", "CmpItemKindMethod")]
    menu = "".join(
        f'<div class="it{" on" if i == 0 else ""}">'
        + sp("f", sel_fg if i == 0 else g("CmpItemAbbrMatch"), bold=True) + sp(f"{name[1:]:<13}", sel_fg if i == 0 else None)
        + sp("\U000f01a7 " + kind, sel_fg if i == 0 else g(grp, default=c["purple"])) + "</div>"
        for i, (name, kind, grp) in enumerate(items))

    tfg, fold = g("NvimTreeNormal"), g("NvimTreeFolderName", default=c["blue"])
    ficon = g("NvimTreeFolderIcon", default=fold)
    ruby = sp(I["ruby"] + " ", c["red"])
    folder = lambda ind, arrow, icon, name: sp(ind + arrow + " ", tfg) + sp(icon + " ", ficon) + sp(name, fold)
    tree = [
        sp("~/themes", g("NvimTreeRootFolder"), bold=True),
        folder("", I["open"], I["dir_open"], "lib"),
        folder("  ", I["open"], I["dir_open"], "themes"),
        "      " + ruby + sp("palette.rb", tfg),
        "      " + ruby + sp("scheme.rb", tfg),
        "      " + ruby + sp("themes.rb", tfg),
        folder("", I["closed"], I["dir"], "spec"),
        folder("", I["closed"], I["dir"], "tmp"),
        "  " + sp(I["rubocop"] + " ", c["red"]) + sp(".rubocop.yml", tfg),
        "  " + sp(I["gem"] + " ", c["red"]) + sp("Gemfile", tfg),
        "  " + sp(I["lock"] + " ", c["grey"]) + sp("Gemfile.lock", tfg),
        "  " + sp(I["md"] + " ", c["fg"]) + sp("README.md", g("NvimTreeSpecialFile", default=c["yellow"])),
    ]
    tree = "".join(f'<div class="tr{" sel" if i == 4 else ""}">{r}</div>' for i, r in enumerate(tree))

    a, b, cc, ina = ll["insert"]["a"], ll["normal"]["b"], ll["normal"]["c"], ll["inactive"]["c"]
    seg = lambda t, s, bold=False: f'<span style="background:{s["bg"]};color:{s["fg"]};{"font-weight:700;" if bold else ""}">{t}</span>'
    arrow = lambda ch, f, b_: f'<span style="color:{f};background:{b_}">{ch}</span>'
    status = (seg(" INSERT ", a, True) + arrow(I["sep_r"], a["bg"], b["bg"])
              + seg(f' {sp(I["warn"] + " 1", warn)} {sp(I["info"] + " 1", info)} ', b) + arrow(I["sep_r"], b["bg"], cc["bg"])
              + seg(" scheme.rb[+]", cc) + f'<span class="grow" style="background:{cc["bg"]}"></span>'
              + seg("utf-8  " + sp(I["ruby"], c["red"]) + " ruby ", cc) + arrow(I["sep_l"], b["bg"], cc["bg"])
              + seg(" 78% ", b) + arrow(I["sep_l"], a["bg"], b["bg"]) + seg(f" {CUR}:{CURCOL + 1} ", a, True))
    sel = g("CursorLine", "bg")

    return f'''<!doctype html><meta charset="utf-8"><style>
*{{box-sizing:border-box;margin:0;padding:0}}
html,body{{background:transparent}}
body{{width:{W}px;height:{H}px;padding:4px;font:500 17px/26px "JetBrainsMono Nerd Font Propo","JetBrainsMono Nerd Font",monospace;white-space:pre}}
.win{{height:100%;display:flex;flex-direction:column;border-radius:12px;overflow:hidden;background:{bg};color:{fg};box-shadow:0 0 0 1px rgba(127,127,127,.35)}}
.main{{flex:1;display:flex;min-height:0}}
.tree{{width:246px;flex-shrink:0;background:{g("NvimTreeNormal", "bg")};color:{tfg};padding:14px 0 0}}
.dots{{display:flex;gap:9px;padding:0 0 14px 16px}}.dots i{{width:13px;height:13px;border-radius:50%;display:block}}
.tr{{padding-left:14px}}.tr.sel,.ln.cur{{background:{sel}}}
.ed{{flex:1;position:relative;padding-top:52px}}
.label{{position:absolute;right:26px;top:12px;font:40px/1 "DIN Condensed",sans-serif;color:{fg};letter-spacing:.5px}}
.sg{{display:inline-block;width:2ch;text-align:center}}
.menu{{position:absolute;left:calc(2ch + 4ch + 12ch - 1ch);top:{52 + CUR * 26}px;background:{g("Pmenu", "bg")};color:{g("Pmenu")};padding:2px 0;box-shadow:0 6px 16px rgba(0,0,0,.25)}}
.it{{padding:0 10px}}.it.on{{background:{g("PmenuSel", "bg")}}}
.bar{{display:flex;height:27px;line-height:27px}}
.bar .t{{width:246px;background:{ina["bg"]};color:{ina["fg"]};padding-left:10px}}
.bar .s{{flex:1;display:flex}}.grow{{flex:1}}
</style>
<div class="win"><div class="main">
 <div class="tree"><div class="dots"><i style="background:#ff5f57"></i><i style="background:#febc2e"></i><i style="background:#28c840"></i></div>{tree}</div>
 <div class="ed"><div class="label">{e(label(d["style"], d["bg"]))}</div>{"".join(rows)}<div class="menu">{menu}</div></div>
</div>
<div class="bar"><span class="t">NvimTree_1</span><span class="s">{status}</span></div>
</div>'''


with tempfile.TemporaryDirectory() as tmp:
    for style in STYLES:
        for bg in ("dark", "light"):
            js, htm, png = (os.path.join(tmp, f"{style}-{bg}.{x}") for x in ("json", "html", "png"))
            subprocess.run(["nvim", "-u", "NONE", "-i", "NONE", "--headless", "-l", os.path.join(HERE, "dump.lua"),
                            REPO, style, bg, js], check=True)
            with open(js) as f, open(htm, "w") as h:
                h.write(page(json.load(f)))
            subprocess.run([CHROME, "--headless", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=2",
                            "--default-background-color=00000000", f"--window-size={W},{H}", f"--screenshot={png}",
                            "file://" + htm], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
            name = style if bg == "dark" else ("light" if style == "dark" else "light-" + style)
            im = Image.open(png).convert("RGBA")
            im = im.resize((1600, round(im.height * 1600 / im.width)), Image.LANCZOS)
            im.quantize(256, method=Image.Quantize.FASTOCTREE, dither=Image.Dither.NONE) \
                .save(os.path.join(DEST, f"nvim-{name}.png"), optimize=True)
            print("nvim-" + name + ".png")
