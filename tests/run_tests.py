#!/usr/bin/env python3
"""Führt die Tests aller Projekte mit STruC++ aus.

Aufruf:
    python3 tests/run_tests.py <pfad/zu/strucpp/dist/node/cli.js> [projekt ...]

Jedes Unterverzeichnis von tests/ enthält
  program.st  – den Strukturierten Text, den der OpenPLC Editor aus dem Projekt erzeugt,
  tests.st    – die Testfälle.
Für den Test wird die CONFIGURATION abgeschnitten und VAR_EXTERNAL zu VAR, weil der
Testrahmen Programme mit externen Variablen nicht instanziieren kann. Sonst bleibt
der Code unverändert.
"""
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    cli = os.path.abspath(sys.argv[1])
    wanted = set(sys.argv[2:])
    names = sorted(d for d in os.listdir(HERE) if os.path.isfile(os.path.join(HERE, d, "tests.st")))
    if wanted:
        names = [n for n in names if n in wanted]
    failed = 0
    for n in names:
        d = os.path.join(HERE, n)
        src = open(os.path.join(d, "program.st"), encoding="utf-8").read()
        cut = src.find("CONFIGURATION")
        body = (src[:cut] if cut >= 0 else src).replace("VAR_EXTERNAL", "VAR")
        with tempfile.TemporaryDirectory() as tmp:
            prog = os.path.join(tmp, "program_test.st")
            with open(prog, "w", encoding="utf-8") as fh:
                fh.write(body)
            r = subprocess.run(["node", cli, prog, "--test", os.path.join(d, "tests.st")],
                               capture_output=True, text=True, cwd=tmp)
        out = r.stdout + r.stderr
        summary = [l for l in out.splitlines() if " passed, " in l]
        ok = r.returncode == 0
        failed += 0 if ok else 1
        print(f"{n:28s} {'OK    ' if ok else 'FEHLER'} {summary[-1] if summary else ''}")
        if not ok:
            print("\n".join(l for l in out.splitlines() if "FAIL" in l or "failed" in l or "error" in l)[:2000])
    print(f"{len(names)} Projekte, {failed} fehlgeschlagen")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
