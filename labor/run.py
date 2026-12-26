#!/usr/bin/env python3
"""Labor des KOP-Buchs: Rezepte -> OpenPLC-v4-Projekte -> ST -> STruC++-Tests -> Abbildungen.

Aufruf: python3 run.py [kapitel ...]   (ohne Argument: alle Kapitel)
"""
import importlib
import json
import os
import subprocess
import sys
from collections import OrderedDict

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import render  # noqa: E402

EDITOR = os.environ.get("OPENPLC_EDITOR", os.path.expanduser("~/openplc-editor"))  # Quellcode-Checkout des Editors
STRUCPP = ["node", os.path.join(EDITOR, "node_modules/strucpp/dist/node/cli.js")]
SHOTS = os.environ.get("BOOK_SHOTS", os.path.expanduser("~/shots"))  # Bildschirmfoto-Skripte
RECIPES = os.path.join(HERE, "recipes")
OUT = os.path.join(HERE, "out")
FIGS = os.path.join(HERE, "figs")


def chapters(args):
    names = sorted(f[:-3] for f in os.listdir(os.path.join(HERE, "chapters")) if f.startswith("k") and f.endswith(".py"))
    if args:
        names = [n for n in names if n in args]
    return names


def main():
    sel = chapters(sys.argv[1:])
    for d in (RECIPES, OUT, FIGS):
        os.makedirs(d, exist_ok=True)
    for f in os.listdir(RECIPES):
        os.remove(os.path.join(RECIPES, f))
    projects = []
    for ch in sel:
        mod = importlib.import_module(f"chapters.{ch}")
        for p in mod.PROJECTS:
            p["chapter"] = ch
            projects.append(p)
            recipe = {k: v for k, v in p.items() if k not in ("tests", "chapter")}
            with open(os.path.join(RECIPES, p["name"] + ".json"), "w") as fh:
                json.dump(recipe, fh, ensure_ascii=False, indent=1)
    env = dict(os.environ, BOOK_RECIPES=RECIPES, BOOK_OUT=OUT)
    r = subprocess.run(["npx", "jest", "src/__book__", "--no-coverage"], cwd=EDITOR, env=env,
                       capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stdout[-4000:], r.stderr[-6000:])
        sys.exit("Editor-Werkzeug fehlgeschlagen")
    total = failed = 0
    jobs = []
    for p in projects:
        d = os.path.join(OUT, p["name"])
        # Abbildungen: Netzwerke werden im echten Editor fotografiert (rungshots.js);
        # die eigene SVG-Zeichnung bleibt als <name>_r.* erhalten.
        for pou in p["pous"]:
            if pou.get("language") != "ld":
                continue
            folder = {"program": "programs", "function-block": "function-blocks", "function": "functions"}[pou["type"]]
            saved = render.load_rungs(os.path.join(d, "pous", folder, pou["name"] + ".ld"))
            figs = OrderedDict()
            for i, rr in enumerate(pou.get("rungs") or []):
                if rr.get("fig"):
                    figs.setdefault(rr["fig"], []).append((i, rr["comment"], saved[i]))
            for name, items in figs.items():
                svg = render.render_stack([it[2] for it in items], [it[0] + 1 for it in items], [it[1] for it in items])
                path = os.path.join(FIGS, name + "_r.svg")
                with open(path, "w") as fh:
                    fh.write(svg)
                subprocess.run(["rsvg-convert", "-f", "pdf", path, "-o", path[:-4] + ".pdf"], check=True)
            if figs:
                jobs.append({"proj": d, "pou": None if pou["name"] == "main" else pou["name"], "out": FIGS,
                             "figs": {k: [it[0] for it in v] for k, v in figs.items()}})
        # Tests
        if p.get("tests", "").strip():
            tfile = os.path.join(d, "tests.st")
            with open(tfile, "w") as fh:
                fh.write(p["tests"])
            # Testfassung: globale Variablen werden für den Test lokal (der Testrahmen kann
            # Programme mit VAR_EXTERNAL nicht instanziieren); sonst identisch.
            src = open(os.path.join(d, "program.st")).read()
            cfg = src.find("CONFIGURATION")
            body = src[:cfg] if cfg >= 0 else src
            body = body.replace("VAR_EXTERNAL", "VAR")
            with open(os.path.join(d, "program_test.st"), "w") as fh:
                fh.write(body)
            t = subprocess.run(STRUCPP + ["program_test.st", "--test", "tests.st"], cwd=d, capture_output=True, text=True)
            log = t.stdout + t.stderr
            with open(os.path.join(d, "test.log"), "w") as fh:
                fh.write(log)
            summary = [l for l in log.splitlines() if " passed, " in l]
            full = subprocess.run(STRUCPP + ["program.st", "-o", "/tmp/_full.cpp"], cwd=d, capture_output=True, text=True)
            if full.returncode != 0:
                log += "\nVOLLSTÄNDIGES PROGRAMM: " + full.stdout + full.stderr
            ok = t.returncode == 0 and full.returncode == 0
            total += 1
            failed += 0 if ok else 1
            print(f"{p['chapter']} {p['name']:28s} {'OK ' if ok else 'FEHLER'} {summary[-1] if summary else ''}")
            if not ok:
                print("\n".join(l for l in log.splitlines() if "FAIL" in l or "rror" in l or "Expected" in l)[:3000])
        else:
            c = subprocess.run(STRUCPP + ["program.st", "-o", "/tmp/_c.cpp"], cwd=d, capture_output=True, text=True)
            ok = c.returncode == 0
            total += 1
            failed += 0 if ok else 1
            print(f"{p['chapter']} {p['name']:28s} {'übersetzt' if ok else 'FEHLER'}")
            if not ok:
                print(c.stdout[-2000:], c.stderr[-2000:])
    print(f"{total} Projekte, {failed} fehlgeschlagen")
    if jobs and not os.environ.get("NOSHOTS"):
        import shutil
        shotroot = os.path.join(SHOTS, "proj")
        for j in jobs:
            dst = os.path.join(shotroot, os.path.basename(j["proj"]))
            shutil.rmtree(dst, ignore_errors=True)
            shutil.copytree(j["proj"], dst, ignore=shutil.ignore_patterns("program*.st", "tests.st", "test.log", "warnings.txt"))
            j["proj"] = dst
        with open("/tmp/rungjobs.json", "w") as fh:
            json.dump(jobs, fh)
        r = subprocess.run(["xvfb-run", "-a", "-s", "-screen 0 1600x2600x24", "node", os.path.join(SHOTS, "rungshots.js"), "/tmp/rungjobs.json"],
                           capture_output=True, text=True)
        figs_done = [l for l in r.stdout.splitlines() if l.startswith("fig ")]
        errs = [l for l in r.stdout.splitlines() if l.startswith("ERR")]
        print(f"{len(figs_done)} Abbildungen aus dem Editor", *errs, sep="\n")
        if errs: failed += 1
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
