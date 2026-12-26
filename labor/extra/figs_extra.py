"""Handgezeichnete Abbildungen (keine KOP-Netzwerke)."""
import subprocess, os, html
FIGS = os.path.join(os.path.dirname(__file__), "..", "figs")
F = "DejaVu Sans"
def t(x, y, s, size=13, anchor="middle", weight="normal", fill="#1a1a1a"):
    return f'<text x="{x}" y="{y}" font-family="{F}" font-size="{size}" text-anchor="{anchor}" font-weight="{weight}" fill="{fill}">{html.escape(s)}</text>'
def box(x, y, w, h, lines, fill="#f2f2f2", bold_first=True):
    out = [f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="8" fill="{fill}" stroke="#1a1a1a" stroke-width="1.6"/>']
    n = len(lines); y0 = y + h/2 - (n-1)*9 + 5
    for i, l in enumerate(lines):
        out.append(t(x + w/2, y0 + i*18, l, 13 if i == 0 else 11.5, weight="bold" if (i == 0 and bold_first) else "normal"))
    return "".join(out)
ARROW = '<defs><marker id="a" markerWidth="10" markerHeight="8" refX="9" refY="4" orient="auto"><path d="M0,0 L10,4 L0,8 z" fill="#1a1a1a"/></marker></defs>'
def arrow(x1, y1, x2, y2, dash=False):
    d = ' stroke-dasharray="5,4"' if dash else ""
    return f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="#1a1a1a" stroke-width="1.6" marker-end="url(#a)"{d}/>'
def path(d):
    return f'<path d="{d}" fill="none" stroke="#1a1a1a" stroke-width="1.6" marker-end="url(#a)"/>'
def save(name, w, h, body):
    svg = f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}"><rect width="{w}" height="{h}" fill="white"/>{ARROW}{body}</svg>'
    p = os.path.join(FIGS, name + ".svg")
    open(p, "w").write(svg)
    subprocess.run(["rsvg-convert", "-f", "pdf", p, "-o", p[:-4] + ".pdf"], check=True)
    subprocess.run(["rsvg-convert", "-z", "2", p, "-o", p[:-4] + ".png"], check=True)

def zyklus():
    b = []
    b.append(box(20, 70, 150, 90, ["Sensoren", "Taster, Schalter,", "Lichtschranken"], fill="white"))
    b.append(box(230, 20, 220, 70, ["1  Eingänge lesen", "Prozessabbild der Eingänge"]))
    b.append(box(230, 125, 220, 70, ["2  Programm abarbeiten", "Netzwerk 1, 2, … n"]))
    b.append(box(230, 230, 220, 70, ["3  Ausgänge schreiben", "Prozessabbild der Ausgänge"]))
    b.append(box(510, 175, 150, 90, ["Aktoren", "Schütze, Ventile,", "Leuchten"], fill="white"))
    b.append(arrow(170, 100, 228, 60))
    b.append(arrow(340, 90, 340, 123))
    b.append(arrow(340, 195, 340, 228))
    b.append(arrow(450, 265, 508, 230))
    b.append(path("M 230 265 L 200 265 Q 190 265 190 255 L 190 65 Q 190 55 200 55 L 228 55"))
    b.append(t(182, 290, "Zyklus wiederholt sich,", 11.5, anchor="end"))
    b.append(t(182, 306, "z. B. alle 20 ms", 11.5, anchor="end"))
    save("k01_zyklus", 680, 320, "".join(b))


def arbeitsflaeche():
    b = []
    W, H = 700, 420
    b.append(f'<rect x="10" y="10" width="{W-20}" height="{H-20}" fill="white" stroke="#1a1a1a" stroke-width="1.6"/>')
    def r(x, y, w, h, title, sub="", fill="#f2f2f2", num=None):
        out = f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{fill}" stroke="#1a1a1a" stroke-width="1"/>'
        out += t(x + w/2, y + h/2 + (0 if sub else 4), title, 12, weight="bold")
        if sub: out += t(x + w/2, y + h/2 + 16, sub, 10.5)
        if num:
            out += f'<circle cx="{x+14}" cy="{y+14}" r="10" fill="#1a1a1a"/>' + t(x+14, y+18, str(num), 11, weight="bold", fill="white")
        return out
    b.append(r(10, 10, W-20, 30, "Menüleiste", "", "#e4e4e4", 1))
    b.append(r(10, 40, 50, H-80, "", "", "#d6d6d6"))
    b.append('<path d="M 29 80 L 43 88 L 29 96 z" fill="#1a1a1a"/>')
    b.append(f'<circle cx="24" cy="54" r="10" fill="#1a1a1a"/>' + t(24, 58, "2", 11, weight="bold", fill="white"))
    b.append(t(35, 300, "Aktivitäts-", 8)); b.append(t(35, 312, "leiste", 8))
    b.append(r(60, 40, 160, H-80, "Seitenleiste", "Projektbaum, Bibliothek", "#ececec", 3))
    b.append(r(220, 40, W-230, 110, "Variablentabelle", "Name · Class · Type · Location · …", "#f7f7f7", 4))
    b.append(r(220, 150, W-230, 160, "Editorbereich", "Kontaktplan mit Netzwerken", "white", 5))
    b.append(r(220, 310, W-230, 70, "Konsole / Debugger", "Meldungen beim Übersetzen, Variablenwerte", "#ececec", 6))
    b.append(r(10, H-40, W-20, 30, "Statusleiste", "", "#e4e4e4", 7))
    save("k02_arbeitsflaeche", W, H, "".join(b))

def zeitdiagramm():
    # Zeitachse 0..12 s, 50 px/s; IN-Verlauf wie im Text; PT = 3 s
    X0, S = 90, 48
    def x(t): return X0 + t*S
    def sig(y, segs, label, h=26):
        out = [t(X0-12, y-h/2+5, label, 12, anchor="end", weight="bold")]
        pts = []
        for (a, b, v) in segs:
            yy = y - h if v else y
            pts += [(x(a), yy), (x(b), yy)]
        d = "M " + " L ".join(f"{px:.1f} {py:.1f}" for px, py in pts)
        out.append(f'<path d="{d}" fill="none" stroke="#1a1a1a" stroke-width="2"/>')
        out.append(f'<line x1="{x(0)}" y1="{y}" x2="{x(12)}" y2="{y}" stroke="#bbbbbb" stroke-width="0.8"/>')
        return "".join(out)
    IN = [(0,1,0),(1,6,1),(6,7,0),(7,8.5,1),(8.5,12,0)]
    b = []
    rows = [("IN", IN),
            ("TON", [(0,4,0),(4,6,1),(6,12,0)]),
            ("TOF", [(0,1,0),(1,9,1),(9,9,1),(9,11.5,1),(11.5,12,0)]),
            ("TP", [(0,1,0),(1,4,1),(4,7,0),(7,10,1),(10,12,0)])]
    y = 60
    for name, segs in rows:
        b.append(sig(y, segs, name)); y += 62
    for k in range(13):
        b.append(f'<line x1="{x(k)}" y1="{y-30}" x2="{x(k)}" y2="{y-24}" stroke="#1a1a1a"/>' + t(x(k), y-8, f"{k}", 10.5))
    b.append(t(x(12)+18, y-8, "s", 10.5))
    b.append(t(x(0), 18, "PT = 3 s", 12, anchor="start"))
    save("k07_zeitdiagramm", 720, y+6, "".join(b))

def ablauf(name, steps, trans, actions, loop_label=None):
    """Ablaufplan im Stil von GRAFCET/AS: Schritte (Kästen), Transitionen (Querstriche), Aktionen rechts."""
    b = []
    x = 250; y = 30; bw = 64; bh = 40; gap = 46
    ys = []
    for i, (sid, desc) in enumerate(steps):
        ys.append(y)
        if i == 0:
            b.append(f'<rect x="{x-bw/2-4}" y="{y-4}" width="{bw+8}" height="{bh+8}" fill="none" stroke="#1a1a1a" stroke-width="1.4"/>')
        b.append(f'<rect x="{x-bw/2}" y="{y}" width="{bw}" height="{bh}" fill="white" stroke="#1a1a1a" stroke-width="1.6"/>')
        b.append(t(x, y+bh/2+5, sid, 14, weight="bold"))
        if actions[i]:
            ax = x + bw/2 + 30
            b.append(f'<line x1="{x+bw/2}" y1="{y+bh/2}" x2="{ax}" y2="{y+bh/2}" stroke="#1a1a1a" stroke-width="1.4"/>')
            aw = 8.2*max(len(actions[i]), 6) + 20
            b.append(f'<rect x="{ax}" y="{y+6}" width="{aw}" height="{bh-12}" fill="#f2f2f2" stroke="#1a1a1a" stroke-width="1.2"/>')
            b.append(t(ax+10, y+bh/2+5, actions[i], 12, anchor="start"))
        b.append(t(x - bw/2 - 14, y+bh/2+5, desc, 11.5, anchor="end"))
        # Verbindung + Transition
        ty = y + bh + gap/2
        b.append(f'<line x1="{x}" y1="{y+bh}" x2="{x}" y2="{y+bh+gap}" stroke="#1a1a1a" stroke-width="1.6"/>')
        b.append(f'<line x1="{x-14}" y1="{ty}" x2="{x+14}" y2="{ty}" stroke="#1a1a1a" stroke-width="3"/>')
        b.append(t(x+22, ty+4, trans[i], 11.5, anchor="start", fill="#333333"))
        y += bh + gap
    # Rücksprung
    yb = y
    b.append(f'<path d="M {x} {yb} L {x-bw/2-150} {yb} L {x-bw/2-150} {ys[0]-14} L {x} {ys[0]-14} L {x} {ys[0]-4}" fill="none" stroke="#1a1a1a" stroke-width="1.6" marker-end="url(#a)"/>')
    save(name, 760, yb + 20, "".join(b))

def ablauf_mischer():
    ablauf("k11_ablauf",
           [("X0", "Grundstellung"), ("X1", "Komponente A"), ("X2", "Komponente B"), ("X3", "Rühren"), ("X4", "Entleeren")],
           ["T1: Start · Behälter leer", "T2: Mitte erreicht", "T3: voll", "T4: Rührzeit 10 s um", "T5: Behälter leer"],
           ["H1_Grundstellung", "Y1_Ventil_A", "Y2_Ventil_B", "M1_Ruehrer, Rührzeit", "Y3_Ablass"])


def ablauf_abfuell():
    """Ablaufplan der Abfüllstation mit Alternativverzweigung nach X4."""
    b = []
    x = 320; y = 30; bw = 64; bh = 40; gap = 46
    steps = [("X0", "Grundstellung"), ("X1", "Einfahren"), ("X2", "Füllen"), ("X3", "Abtropfen"), ("X4", "Ausfahren")]
    trans = ["T1: Betrieb", "T2: Flasche da (B1)", "T3: Sollgewicht erreicht", "T4: Abtropfzeit 1 s um", None]
    acts = ["H3 (wenn Charge voll)", "Q1_Band · Überwachung 20 s", "Y1_Fuellventil · Überwachung 10 s", "Abtropfzeit", "Q1_Band"]
    L = 'stroke="#1a1a1a" stroke-width="1.6"'
    ys = []
    for i, (sid, desc) in enumerate(steps):
        ys.append(y)
        if i == 0:
            b.append(f'<rect x="{x-bw/2-4}" y="{y-4}" width="{bw+8}" height="{bh+8}" fill="none" stroke="#1a1a1a" stroke-width="1.4"/>')
        b.append(f'<rect x="{x-bw/2}" y="{y}" width="{bw}" height="{bh}" fill="white" {L}/>')
        b.append(t(x, y+bh/2+5, sid, 14, weight="bold"))
        ax = x + bw/2 + 30
        b.append(f'<line x1="{x+bw/2}" y1="{y+bh/2}" x2="{ax}" y2="{y+bh/2}" stroke="#1a1a1a" stroke-width="1.4"/>')
        aw = 7.4*len(acts[i]) + 20
        b.append(f'<rect x="{ax}" y="{y+6}" width="{aw}" height="{bh-12}" fill="#f2f2f2" stroke="#1a1a1a" stroke-width="1.2"/>')
        b.append(t(ax+10, y+bh/2+5, acts[i], 12, anchor="start"))
        b.append(t(x - bw/2 - 14, y+bh/2+5, desc, 11.5, anchor="end"))
        if trans[i]:
            ty = y + bh + gap/2
            b.append(f'<line x1="{x}" y1="{y+bh}" x2="{x}" y2="{y+bh+gap}" {L}/>')
            b.append(f'<line x1="{x-14}" y1="{ty}" x2="{x+14}" y2="{ty}" stroke="#1a1a1a" stroke-width="3"/>')
            b.append(t(x+22, ty+4, trans[i], 11.5, anchor="start", fill="#333333"))
        y += bh + gap
    y4 = ys[4] + bh
    yh = y4 + 16
    b.append(f'<line x1="{x}" y1="{y4}" x2="{x}" y2="{yh}" {L}/>')
    b.append(f'<line x1="{x-60}" y1="{yh}" x2="{x+60}" y2="{yh}" {L}/>')
    for bx, lab, anc, dx in [(x-60, "T7: Charge voll", "end", -22), (x+60, "T6: Charge nicht voll", "start", 22)]:
        b.append(f'<line x1="{bx}" y1="{yh}" x2="{bx}" y2="{yh+50}" {L}/>')
        b.append(f'<line x1="{bx-14}" y1="{yh+25}" x2="{bx+14}" y2="{yh+25}" stroke="#1a1a1a" stroke-width="3"/>')
        b.append(t(bx+dx, yh+29, lab, 11.5, anchor=anc, fill="#333333"))
    yb = yh + 50
    b.append(f'<path d="M {x-60} {yb} L {x-260} {yb} L {x-260} {ys[0]-14} L {x} {ys[0]-14} L {x} {ys[0]-4}" fill="none" {L} marker-end="url(#a)"/>')
    xr = x + 360
    b.append(f'<path d="M {x+60} {yb} L {xr} {yb} L {xr} {ys[1]-9} L {x+4} {ys[1]-9}" fill="none" {L}/>')
    b.append(f'<path d="M {x+4} {ys[1]-9} L {x} {ys[1]-9} L {x} {ys[1]-3}" fill="none" {L} marker-end="url(#a)"/>')
    save("k13_ablauf", xr + 30, yb + 20, "".join(b))

FIGS_ALL = [zyklus, arbeitsflaeche, zeitdiagramm, ablauf_mischer, ablauf_abfuell]
if __name__ == "__main__":
    for f in FIGS_ALL: f()
