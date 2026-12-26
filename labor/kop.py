"""Kleine DSL für die KOP-Netzwerke des Buchs.

Ein Projekt wird als Rezept (JSON) beschrieben; das Editor-Werkzeug baut daraus über den
Bedienweg des OpenPLC Editors v4 echte Projektdateien und übersetzt sie nach ST.
"""

# Kontakte
def NO(var):            # Schließer
    return {"kind": "contact", "var": var}

def NC(var):            # Öffner
    return {"kind": "contact", "var": var, "variant": "negated"}

def PC(var):            # P-Kontakt (steigende Flanke)
    return {"kind": "contact", "var": var, "variant": "risingEdge"}

def NCF(var):           # N-Kontakt (fallende Flanke)
    return {"kind": "contact", "var": var, "variant": "fallingEdge"}

# Spulen
def OUT(var):
    return {"kind": "coil", "var": var}

def NOUT(var):
    return {"kind": "coil", "var": var, "variant": "negated"}

def SET(var):
    return {"kind": "coil", "var": var, "variant": "set"}

def RES(var):
    return {"kind": "coil", "var": var, "variant": "reset"}

def PCOIL(var):
    return {"kind": "coil", "var": var, "variant": "risingEdge"}

def BLK(type_, instance=None, **pins):
    d = {"kind": "block", "type": type_, "pins": {k: str(v) for k, v in pins.items()}}
    if instance:
        d["instance"] = instance
    return d

def PAR(*branches):
    """Parallelschaltung; jeder Zweig ist ein Element oder eine Liste von Elementen."""
    return {"kind": "par", "branches": [b if isinstance(b, list) else [b] for b in branches]}

def RUNG(comment, *series, fig=None):
    r = {"comment": comment, "series": list(series)}
    if fig:
        r["fig"] = fig
    return r

def V(name, type_="BOOL", loc=None, cls=None, init=None, doc=None, flag=None):
    d = {"name": name, "type": type_}
    if loc: d["location"] = loc
    if cls: d["class"] = cls
    if init is not None: d["init"] = str(init)
    if doc: d["doc"] = doc
    if flag: d["flag"] = flag
    return d

def PROGRAM(name, vars_, rungs, doc=None):
    return {"name": name, "type": "program", "language": "ld", "vars": vars_, "rungs": rungs, "doc": doc}

def FB(name, vars_, rungs=None, st=None, doc=None):
    lang = "st" if st is not None else "ld"
    d = {"name": name, "type": "function-block", "language": lang, "vars": vars_, "doc": doc}
    if st is not None: d["st"] = st
    else: d["rungs"] = rungs
    return d

def FUN(name, ret, vars_, rungs=None, st=None, doc=None):
    lang = "st" if st is not None else "ld"
    d = {"name": name, "type": "function", "language": lang, "returnType": ret, "vars": vars_, "doc": doc}
    if st is not None: d["st"] = st
    else: d["rungs"] = rungs
    return d

def PROJECT(name, pous, tests="", globals_=None, interval="T#20ms", chapter=None):
    return {"name": name, "pous": pous, "globals": globals_ or [], "interval": interval,
            "tests": tests, "chapter": chapter}
