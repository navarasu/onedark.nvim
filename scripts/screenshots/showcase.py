#!/usr/bin/env python3
# One image per style showing it in Neovim, VS Code, a terminal and Claude Code: .github/screenshots/showcase-<style>.png
#   python3 scripts/screenshots/showcase.py [dark light-deep ...]
# Uses the Neovim screenshots from render.py, the VS Code screenshots in extras/vscode/ and the Ghostty theme
# files in extras/ghostty/ for the terminal, and claude-code/<style>.ansi: a real Claude Code session in that theme,
# captured with `tmux capture-pane -ep` (CLAUDE_CODE_TMUX_TRUECOLOR=1, 84x40). Needs Google Chrome, Pillow and
# JetBrainsMono Nerd Font.
import html, os, re, subprocess, sys, tempfile
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
CHROME = os.environ.get("CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome")
STYLES = ["dark", "darker", "cool", "deep", "warm", "warmer"]
KEYS = STYLES + ["light" if s == "dark" else "light-" + s for s in STYLES]
W, H = 1700, 470
CLAUDE_LINES = slice(6, 25)  # the edit, its diff and the start of the answer


def label(key):
    if not key.startswith("light"):
        return key.capitalize()
    return "Light" if key == "light" else key[6:].capitalize() + " Light"


def ghostty(key):
    path = os.path.join(REPO, "extras", "ghostty", "onedark_" + key.replace("-", "_"))
    t = open(path).read()
    pal = dict(re.findall(r"palette = (\d+)=(#\w+)", t))
    return pal, re.search(r"^background = (#\w+)", t, re.M)[1], re.search(r"^foreground = (#\w+)", t, re.M)[1]


def ansi_html(text, pal, fg):
    """tmux capture-pane -e output to HTML spans (truecolor, 16 colours, bold, dim, italic)."""
    text = re.sub(r"\x1b\]8;[^\x07\x1b]*(?:\x07|\x1b\\)", "", text)  # OSC 8 links
    out, st = [], {}
    for part in re.split(r"(\x1b\[[0-9;:]*m)", text):
        m = re.fullmatch(r"\x1b\[([0-9;:]*)m", part)
        if not m:
            if part:
                css = ";".join(f"{k}:{v}" for k, v in st.items())
                out.append(f'<span style="{css}">{html.escape(part)}</span>' if css else html.escape(part))
            continue
        a = [int(x or 0) for x in m[1].replace(":", ";").split(";")]
        while a:
            n = a.pop(0)
            if n == 0: st = {}
            elif n == 1: st["font-weight"] = "bold"
            elif n == 2: st["opacity"] = ".6"
            elif n == 3: st["font-style"] = "italic"
            elif n == 22: st.pop("font-weight", None); st.pop("opacity", None)
            elif n == 23: st.pop("font-style", None)
            elif n in (38, 48) and a[:1] == [2]: st["color" if n == 38 else "background"] = "#%02x%02x%02x" % tuple(a[1:4]); a = a[4:]
            elif n in (38, 48) and a[:1] == [5]: st["color" if n == 38 else "background"] = pal.get(str(a[1]), fg); a = a[2:]
            elif n == 39: st.pop("color", None)
            elif n == 49: st.pop("background", None)
            elif 30 <= n <= 37: st["color"] = pal[str(n - 30)]
            elif 90 <= n <= 97: st["color"] = pal[str(n - 82)]
            elif 40 <= n <= 47: st["background"] = pal[str(n - 40)]
    return "".join(out)


def claude(key, pal, fg):
    lines = open(os.path.join(HERE, "claude-code", key + ".ansi")).read().split("\n")[CLAUDE_LINES]
    return "\n".join(ansi_html(l.rstrip(), pal, fg) for l in lines)


def page(key):
    pal, bg, fg = ghostty(key)
    A = lambda i, s: f'<span style="color:{pal[str(i)]}">{s}</span>'
    prompt = A(4, "~/themes") + " " + A(5, "main") + " " + A(2, "❯")
    term = "\n".join([
        prompt + " git log --oneline",
        A(3, "f37de88") + " screenshots script",
        A(3, "bf77751") + " theme page README",
        A(3, "5b93714") + " VS Code v1.2.2",
        prompt + " bundle exec rspec",
        A(2, "...") + A(1, "F"),
        A(1, "1) Scheme#color raises KeyError"),
        A(6, "   # ./spec/scheme_spec.rb:12"),
        A(1, "4 examples, 1 failure"),
        prompt + f' <span style="background:{fg}"> </span>',
    ])
    light = key.startswith("light")
    shot = lambda kind: "file://" + os.path.join(REPO, *(
        [".github", "screenshots", f"nvim-{key}.png"] if kind == "nvim" else ["extras", "vscode", f"screenshot-{key}.png"]))
    muted = pal["8"] if not light else pal["7"]
    return f'''<!doctype html><meta charset="utf-8"><style>
*{{box-sizing:border-box;margin:0;padding:0}}
html,body{{background:transparent}}
body{{width:{W}px;height:{H}px;padding:4px;font-family:-apple-system,"SF Pro Display",sans-serif}}
.wrap{{height:100%;border-radius:16px;background:{pal["0"] if not light else bg};box-shadow:0 0 0 1px rgba(127,127,127,.35);padding:22px 28px;color:{fg}}}
.head{{display:flex;justify-content:space-between;align-items:baseline;margin-bottom:14px}}
.name{{font:38px/1 "DIN Condensed",sans-serif;letter-spacing:.5px}}
.dots{{display:flex;gap:7px}}.dots i{{width:18px;height:18px;border-radius:50%;display:block}}
.row{{display:flex;gap:20px}}.card{{flex:1;min-width:0}}
.lbl{{font-size:18px;font-weight:600;margin-bottom:8px}}.lbl span{{color:{muted};font-weight:400}}
.shot{{height:330px;border-radius:10px;overflow:hidden;box-shadow:0 0 0 1px rgba(127,127,127,.3);background-repeat:no-repeat}}
.nv{{background-image:url("{shot("nvim")}");background-position:-150px -62px;background-size:660px auto}}
.vs{{background-image:url("{shot("vscode")}");background-position:-215px -66px;background-size:940px auto}}
.tm{{background:{bg};color:{fg};font:14.5px/27px "JetBrainsMono Nerd Font",monospace;padding:14px 16px;white-space:pre}}
.cc{{background:{bg};color:{fg};font:11.5px/17px "JetBrainsMono Nerd Font",monospace;padding:4px 0 0 2px;white-space:pre}}
.cc span{{display:inline-block;height:17px}}
</style>
<div class="wrap"><div class="head"><div class="name">{label(key)}</div>
<div class="dots">{"".join(f'<i style="background:{pal[str(i)]}"></i>' for i in (1, 3, 2, 6, 4, 5))}</div></div>
<div class="row">
<div class="card"><div class="lbl">Neovim</div><div class="shot nv"></div></div>
<div class="card"><div class="lbl">VS Code <span>· Cursor · VSCodium</span></div><div class="shot vs"></div></div>
<div class="card"><div class="lbl">Terminal <span>· Ghostty · kitty · iTerm2</span></div><div class="shot tm">{term}</div></div>
<div class="card"><div class="lbl">Claude Code <span>· opencode · pi</span></div><div class="shot cc">{claude(key, pal, fg)}</div></div>
</div></div>'''


with tempfile.TemporaryDirectory() as tmp:
    for key in sys.argv[1:] or KEYS:
        htm, png = os.path.join(tmp, key + ".html"), os.path.join(tmp, key + ".png")
        open(htm, "w").write(page(key))
        subprocess.run([CHROME, "--headless", "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                        "--force-device-scale-factor=2", "--default-background-color=00000000", f"--window-size={W},{H}",
                        f"--screenshot={png}", "file://" + htm], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
        im = Image.open(png).convert("RGBA").resize((round(W * 1.25), round(H * 1.25)), Image.LANCZOS)  # same scale as the 3-panel version
        out = os.path.join(REPO, ".github", "screenshots", f"showcase-{key}.png")
        im.quantize(256, method=Image.Quantize.FASTOCTREE, dither=Image.Dither.NONE).save(out, optimize=True)
        print(os.path.relpath(out, REPO))
