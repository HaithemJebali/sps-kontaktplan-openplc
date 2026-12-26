"""Zeichnet KOP-Netzwerke aus gespeicherten OpenPLC-v4-Projektdateien als SVG.

Die Geometrie (Positionen, Anschlüsse, Verbindungen) stammt unverändert aus dem Layout
des Editors; nur Strichstärken, Symbole und Schrift sind einheitlich für das Buch.
"""
import json
import html
import re

S = 3.0          # Maßstab Editor-Einheiten -> SVG-Einheiten
FONT = "DejaVu Sans"
INK = "#1a1a1a"
RAIL = "#1a1a1a"
GRAY = "#6b6b6b"
PAD = 14


def load_rungs(ld_path):
    t = open(ld_path, encoding="utf-8").read()
    body = json.loads(t[t.index("{"):t.rindex("}") + 1])
    return body["rungs"]


def esc(s):
    return html.escape(str(s))


def _text(x, y, s, size=11, anchor="middle", weight="normal", color=INK, italic=False):
    st = ' font-style="italic"' if italic else ""
    return (f'<text x="{x:.1f}" y="{y:.1f}" font-family="{FONT}" font-size="{size}" '
            f'text-anchor="{anchor}" font-weight="{weight}" fill="{color}"{st}>{esc(s)}</text>')


def _line(x1, y1, x2, y2, w=1.4, color=INK):
    return f'<line x1="{x1:.1f}" y1="{y1:.1f}" x2="{x2:.1f}" y2="{y2:.1f}" stroke="{color}" stroke-width="{w}" stroke-linecap="square"/>'


def handles(node):
    d = node["data"]
    out = {}
    for h in d.get("handles", []) or []:
        out[h["id"]] = (h["glbPosition"]["x"] * S, h["glbPosition"]["y"] * S)
    return out


def var_name(node):
    v = node["data"].get("variable") or {}
    return v.get("name", "")


def render_rung(rung, number=None, title=None):
    nodes = {n["id"]: n for n in rung["nodes"]}
    parts = []
    # Umfang bestimmen
    maxx = 0.0
    maxy = 0.0
    miny = 1e9
    for n in rung["nodes"]:
        x = n["position"]["x"] * S
        y = n["position"]["y"] * S
        w = (n.get("width") or 0) * S
        h = (n.get("height") or 0) * S
        maxx = max(maxx, x + w)
        if n["type"] != "powerRail":
            maxy = max(maxy, y + h)
            miny = min(miny, y)
    top = min(0.0, miny - 26)
    # Verbindungen
    for e in rung["edges"]:
        s = nodes.get(e["source"])
        t = nodes.get(e["target"])
        if not s or not t:
            continue
        hs = handles(s).get(e.get("sourceHandle"))
        ht = handles(t).get(e.get("targetHandle"))
        if not hs or not ht:
            continue
        (x1, y1), (x2, y2) = hs, ht
        if abs(y1 - y2) < 0.5:
            parts.append(_line(x1, y1, x2, y2))
        elif s["type"] == "parallel" and e.get("sourceHandle") in ("output-down",):
            parts.append(_line(x1, y1, x1, y2))
            parts.append(_line(x1, y2, x2, y2))
        elif e.get("sourceHandle") == "output-top":
            parts.append(_line(x1, y1, x2, y1))
            parts.append(_line(x2, y1, x2, y2))
        elif e.get("targetHandle") in ("input-down",):
            parts.append(_line(x1, y1, x2, y1))
            parts.append(_line(x2, y1, x2, y2))
        elif e.get("targetHandle") in ("input-top",):
            parts.append(_line(x1, y1, x1, y2))
            parts.append(_line(x1, y2, x2, y2))
        else:
            xm = (x1 + x2) / 2
            parts.append(_line(x1, y1, xm, y1))
            parts.append(_line(xm, y1, xm, y2))
            parts.append(_line(xm, y2, x2, y2))
    # Elemente
    for n in rung["nodes"]:
        typ = n["type"]
        d = n["data"]
        x = n["position"]["x"] * S
        y = n["position"]["y"] * S
        w = (n.get("width") or 0) * S
        h = (n.get("height") or 0) * S
        if typ == "powerRail":
            parts.append(_line(x, top + 4, x, maxy + 18, w=4, color=RAIL))
        elif typ == "contact":
            cy = y + h / 2
            a, b = x + w * 0.32, x + w * 0.68
            parts.append(f'<rect x="{a:.1f}" y="{y-2:.1f}" width="{b-a:.1f}" height="{h+4:.1f}" fill="white" stroke="none"/>')
            parts.append(_line(x, cy, a, cy))
            parts.append(_line(b, cy, x + w, cy))
            parts.append(_line(a, y - 2, a, y + h + 2, w=1.8))
            parts.append(_line(b, y - 2, b, y + h + 2, w=1.8))
            v = d.get("variant")
            if v == "negated":
                parts.append(_line(b - 2, y, a + 2, y + h, w=1.4))
            elif v in ("risingEdge", "fallingEdge"):
                parts.append(_text((a + b) / 2, cy + 4.5, "P" if v == "risingEdge" else "N", size=11, weight="bold"))
            parts.append(_text(x + w / 2, y - 8, var_name(n), size=11))
        elif typ == "coil":
            cy = y + h / 2
            a, b = x + w * 0.28, x + w * 0.72
            r = h / 2 + 3
            parts.append(_line(x, cy, a, cy))
            parts.append(_line(b, cy, x + w, cy))
            parts.append(f'<path d="M {a+5:.1f} {cy-r:.1f} Q {a-3:.1f} {cy:.1f} {a+5:.1f} {cy+r:.1f}" fill="none" stroke="{INK}" stroke-width="1.8"/>')
            parts.append(f'<path d="M {b-5:.1f} {cy-r:.1f} Q {b+3:.1f} {cy:.1f} {b-5:.1f} {cy+r:.1f}" fill="none" stroke="{INK}" stroke-width="1.8"/>')
            v = d.get("variant")
            mark = {"set": "S", "reset": "R", "risingEdge": "P", "fallingEdge": "N"}.get(v)
            if mark:
                parts.append(_text((a + b) / 2, cy + 4.5, mark, size=11, weight="bold"))
            elif v == "negated":
                parts.append(_line(b - 4, cy - r + 2, a + 4, cy + r - 2, w=1.4))
            parts.append(_text(x + w / 2, y - 8, var_name(n), size=11))
        elif typ == "block":
            variant = d.get("variant") or {}
            parts.append(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" fill="white" stroke="{INK}" stroke-width="1.6"/>')
            parts.append(_text(x + w / 2, y + 14, variant.get("name", ""), size=11, weight="bold"))
            inst = var_name(n)
            if inst:
                parts.append(_text(x + w / 2, y - 6, inst, size=11))
            ins = [hh["id"] for hh in d.get("inputHandles", [])]
            outs = [hh["id"] for hh in d.get("outputHandles", [])]
            hp = handles(n)
            for pid in ins:
                px, py = hp[pid]
                parts.append(_text(px + 5, py + 4, pid, size=9, anchor="start", color=GRAY))
            for pid in outs:
                px, py = hp[pid]
                parts.append(_text(px - 5, py + 4, pid, size=9, anchor="end", color=GRAY))
        elif typ == "variable":
            hp = handles(n)
            name = var_name(n)
            if d.get("variant") == "input" or "output" in hp and "input" not in hp:
                hx, hy = hp.get("output", (x + w, y + h / 2))
                parts.append(_text(hx - 3, hy + 4, name, size=10.5, anchor="end"))
            else:
                hx, hy = hp.get("input", (x, y + h / 2))
                parts.append(_text(hx + 3, hy + 4, name, size=10.5, anchor="start"))
    left = -PAD - 4
    width = maxx + 2 * PAD + 8
    head = 0
    if number is not None or title:
        head = 22
        label = (f"Netzwerk {number}" if number is not None else "") + (f": {title}" if title else "")
        parts.insert(0, _text(left + 6, top - 6, label, size=11, anchor="start", weight="bold", color=INK))
    vb_top = top - head - 4
    height = (maxy + 26) - vb_top
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{left:.1f} {vb_top:.1f} {width:.1f} {height:.1f}" '
           f'width="{width:.0f}" height="{height:.0f}">'
           f'<rect x="{left:.1f}" y="{vb_top:.1f}" width="{width:.1f}" height="{height:.1f}" fill="white"/>'
           + "".join(parts) + "</svg>")
    return svg, width, height


def render_stack(rungs, numbers=None, titles=None):
    """Mehrere Netzwerke untereinander, linksbündig."""
    svgs = []
    for i, r in enumerate(rungs):
        n = numbers[i] if numbers else None
        t = titles[i] if titles else None
        svgs.append(render_rung(r, n, t))
    W = max(w for _, w, _ in svgs)
    H = sum(h for _, _, h in svgs) + 10 * (len(svgs) - 1)
    out = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W:.0f}" height="{H:.0f}" viewBox="0 0 {W:.1f} {H:.1f}">',
           f'<rect width="{W:.1f}" height="{H:.1f}" fill="white"/>']
    y = 0
    for s, w, h in svgs:
        inner = re.sub(r' width="[0-9.]+" height="[0-9.]+"', '', s, count=1)
        out.append(f'<svg x="0" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}"' + inner[4:])
        y += h + 10
    out.append("</svg>")
    return "".join(out)
