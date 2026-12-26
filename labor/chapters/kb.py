"""Anhang A, Teil 2: Lösungen der Übungen aus Kapitel 10 bis 15."""
import copy
from kop import *
from chapters import k10, k11, k12, k13, k14

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000
H = 3600000 * MS


def main_of(project):
    return next(p for p in project["pous"] if p["name"] == "main")


def idx(rungs, comment):
    return next(i for i, r in enumerate(rungs) if r["comment"] == comment)


def strip_figs(rungs):
    for r in rungs:
        r.pop("fig", None)
    return rungs


# ---------------------------------------------------------------- Kapitel 10
VENTIL = FB("Ventil", [
    V("Auf", cls="input", doc="Befehl: Ventil öffnen"),
    V("Freigabe", cls="input"),
    V("Ist_auf", cls="input", doc="Endlage offen"),
    V("Ist_zu", cls="input", doc="Endlage geschlossen"),
    V("Befehl", cls="output", doc="Ansteuerung Magnetventil"),
    V("Stoerung", cls="output", doc="Endlage nicht in 2 s erreicht"),
    V("T_Auf", "TON"), V("T_Zu", "TON"), V("Auf_zu_lang"), V("Zu_zu_lang"),
], [
    RUNG("Befehl", NO("Auf"), NO("Freigabe"), OUT("Befehl"), fig="a10_ventil"),
    RUNG("Öffnen überwachen", NO("Befehl"), NC("Ist_auf"), BLK("TON", "T_Auf", PT="T#2s"), OUT("Auf_zu_lang"), fig="a10_ventil"),
    RUNG("Schließen überwachen", NC("Befehl"), NC("Ist_zu"), BLK("TON", "T_Zu", PT="T#2s"), OUT("Zu_zu_lang"), fig="a10_ventil"),
    RUNG("Störung", PAR(NO("Auf_zu_lang"), NO("Zu_zu_lang")), OUT("Stoerung"), fig="a10_ventil"),
], doc="Ventil mit Endlagenüberwachung")

MOTOR_BH = copy.deepcopy(k10.MOTOR)
MOTOR_BH["name"] = "Motor_BH"
MOTOR_BH["vars"] += [
    V("Betriebsstunden", "DINT", cls="output", flag="retain", doc="volle Stunden Laufzeit"),
    V("T_Stunde", "TON"), V("Stunde_um"),
]
strip_figs(MOTOR_BH["rungs"])
MOTOR_BH["rungs"] += [
    RUNG("Stundentakt, solange der Motor läuft", NO("Befehl"), NC("Stunde_um"), BLK("TON", "T_Stunde", PT="T#1h"), OUT("Stunde_um"), fig="a10_stunden"),
    RUNG("Stunde zählen", NO("Stunde_um"), BLK("ADD", IN1="Betriebsstunden", IN2="1", OUT="Betriebsstunden"), fig="a10_stunden"),
]

PROJECTS = [
    PROJECT("a10_ventil", [VENTIL, PROGRAM("main", [
        V("S1_Auf", loc="%IX0.0"), V("B1_Ist_auf", loc="%IX0.1"), V("B2_Ist_zu", loc="%IX0.2"),
        V("Y1_Ventil", loc="%QX0.0"), V("H1_Stoerung", loc="%QX0.1"), V("V1", "Ventil"),
    ], [
        RUNG("Ventil", NO("S1_Auf"), BLK("Ventil", "V1", Freigabe="TRUE", Ist_auf="B1_Ist_auf", Ist_zu="B2_Ist_zu", Stoerung="H1_Stoerung"), OUT("Y1_Ventil")),
    ])], tests=T + f"""
TEST 'Endlage rechtzeitig: keine Stoerung'
  p.B2_Ist_zu := TRUE; p(); ASSERT_FALSE(p.H1_Stoerung);
  p.S1_Auf := TRUE; p(); ASSERT_TRUE(p.Y1_Ventil);
  ADVANCE_TIME({500*MS}); p.B2_Ist_zu := FALSE; p();
  ADVANCE_TIME({1000*MS}); p.B1_Ist_auf := TRUE; p();
  ADVANCE_TIME({5000*MS}); p(); ASSERT_FALSE(p.H1_Stoerung);
END_TEST
TEST 'Ventil oeffnet nicht: Stoerung nach 2 s'
  p.B2_Ist_zu := TRUE; p(); p.S1_Auf := TRUE; p();
  ADVANCE_TIME({1900*MS}); p(); ASSERT_FALSE(p.H1_Stoerung);
  ADVANCE_TIME({100*MS}); p(); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
TEST 'Umsteuern startet die Ueberwachung neu'
  p.B2_Ist_zu := TRUE; p(); p.S1_Auf := TRUE; p();
  ADVANCE_TIME({1500*MS}); p.B2_Ist_zu := FALSE; p();
  p.S1_Auf := FALSE; p();
  ADVANCE_TIME({1500*MS}); p(); ASSERT_FALSE(p.H1_Stoerung);
  ADVANCE_TIME({500*MS}); p(); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
"""),
    PROJECT("a10_betriebsstunden", [MOTOR_BH, PROGRAM("main", [
        V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1"), V("K1_RM", loc="%IX0.2"),
        V("K1_Band", loc="%QX0.0"), V("M1", "Motor_BH"), V("Stunden", "DINT"),
    ], [
        RUNG("Band", NO("S1_Start"), BLK("Motor_BH", "M1", Aus_ok="S0_Stopp", Freigabe="TRUE", Rueckmeldung="K1_RM", Quittieren="FALSE", Betriebsstunden="Stunden"), OUT("K1_Band")),
    ])], tests=T + f"""
TEST 'Volle Stunden zaehlen, angefangene Stunde geht beim Stopp verloren'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ADVANCE_TIME({H}); p(); p(); ADVANCE_TIME({20*MS}); p();
  ASSERT_EQ(p.Stunden, 1);
  ADVANCE_TIME({H}); p(); p(); ADVANCE_TIME({20*MS}); p();
  ADVANCE_TIME({H // 2}); p();
  ASSERT_EQ(p.Stunden, 2);
  p.S0_Stopp := FALSE; p(); p.S0_Stopp := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ADVANCE_TIME({H // 2}); p(); ASSERT_EQ(p.Stunden, 2);
  ADVANCE_TIME({H // 2}); p(); p(); ASSERT_EQ(p.Stunden, 3);
END_TEST
"""),
]

# 10.4 Rückmeldung des Bands fällt kurz aus: Projekt aus Kapitel 10 unverändert
_K10 = copy.deepcopy(k10.PROJECTS[0]["pous"])
for _p in _K10:
    strip_figs(_p.get("rungs") or [])
PROJECTS.append(PROJECT("a10_grenzfall", _K10, tests=T + f"""
TEST 'Ausfall kuerzer als 1 s: nichts passiert'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer);
  p.K1_RM := FALSE; p(); ADVANCE_TIME({900*MS}); p(); p.K1_RM := TRUE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer); ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Ausfall ab 1 s: Band gestoert, Ruehrer verliert die Freigabe'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  p.K1_RM := FALSE; p(); ADVANCE_TIME({1000*MS}); p(); p();
  ASSERT_TRUE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.K2_Ruehrer);
  ASSERT_FALSE(p.H2_Stoerung_Ruehrer);
  p.K1_RM := TRUE; p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.K2_Ruehrer);
END_TEST
"""))

# ---------------------------------------------------------------- Kapitel 11
K11_OK = "  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();\n"
K11_BIS_X3 = K11_OK + """  p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  p.B1_Leer := FALSE; p.B2_Mitte := TRUE; p(); p.B3_Voll := TRUE; p();
  ASSERT_TRUE(p.X3);
"""


def k11_abtropf():
    vars_ = copy.deepcopy(k11.VARS) + [V("X5", doc="Schritt 5: Nachlaufen"), V("T6"), V("Nachlauf", "TON"), V("Nachlauf_um")]
    r = strip_figs(k11.rungs())
    r[idx(r, "Erstzyklus und Handbetrieb: Grundstellung")] = RUNG("Erstzyklus und Handbetrieb: Grundstellung",
        PAR(NC("Init_fertig"), NC("S5_Auto")),
        PAR(SET("X0"), RES("X1"), RES("X2"), RES("X3"), RES("X4"), RES("X5"), SET("Init_fertig")), fig="a11_abtropf")
    i = idx(r, "T5: leer")
    r.insert(i + 1, RUNG("T6: Nachlaufzeit abgelaufen", NO("X5"), NO("Nachlauf_um"), NO("Weiter_frei"), OUT("T6"), fig="a11_abtropf"))
    r[idx(r, "zurück zu Schritt 0")] = RUNG("Schritt 5", NO("T5"), PAR(SET("X5"), RES("X4")), fig="a11_abtropf")
    i = idx(r, "Schritt 5")
    r.insert(i + 1, RUNG("zurück zu Schritt 0", NO("T6"), PAR(SET("X0"), RES("X5")), fig="a11_abtropf"))
    r[idx(r, "Ablass: Schritt 4 oder Handbetrieb")] = RUNG("Ablass: Schritt 4 oder 5 oder Handbetrieb",
        PAR([NO("X4"), NO("Lauf_ok")], [NO("X5"), NO("Lauf_ok")], [NC("S5_Auto"), NO("S8_Hand_Ablass")]), OUT("Y3_Ablass"), fig="a11_abtropf")
    i = idx(r, "Ablass: Schritt 4 oder 5 oder Handbetrieb")
    r.insert(i, RUNG("Nachlaufzeit im Schritt 5", NO("X5"), BLK("TON", "Nachlauf", PT="T#3s"), OUT("Nachlauf_um"), fig="a11_abtropf"))
    return PROJECT("a11_abtropf", [PROGRAM("main", vars_, r)], tests=T + """
TEST 'Nach dem Entleeren 3 s nachlaufen'
""" + K11_BIS_X3 + f"""  p(); ADVANCE_TIME({10000*MS}); p(); p(); ASSERT_TRUE(p.X4);
  p.B3_Voll := FALSE; p.B2_Mitte := FALSE; p.B1_Leer := TRUE; p();
  ASSERT_TRUE(p.X5); ASSERT_TRUE(p.Y3_Ablass); ASSERT_FALSE(p.X0);
  ADVANCE_TIME({2900*MS}); p(); ASSERT_TRUE(p.X5);
  ADVANCE_TIME({100*MS}); p(); p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
""")


def k11_alternativ():
    vars_ = copy.deepcopy(k11.VARS) + [V("S9_Rezept_B", loc="%IX1.1", doc="TRUE = Komponente B überspringen"), V("T2_Sprung")]
    r = strip_figs(k11.rungs())
    r[idx(r, "T2: Mitte erreicht")] = RUNG("T2: Mitte erreicht, B nicht übersprungen", NO("X1"), NO("B2_Mitte"), NC("S9_Rezept_B"), NO("Weiter_frei"), OUT("T2"), fig="a11_alternativ")
    i = idx(r, "T2: Mitte erreicht, B nicht übersprungen")
    r.insert(i + 1, RUNG("T2a: B überspringen, voll", NO("X1"), NO("B3_Voll"), NO("S9_Rezept_B"), NO("Weiter_frei"), OUT("T2_Sprung"), fig="a11_alternativ"))
    i = idx(r, "Schritt 2")
    r.insert(i + 1, RUNG("Sprung zu Schritt 3", NO("T2_Sprung"), PAR(SET("X3"), RES("X1")), fig="a11_alternativ"))
    return PROJECT("a11_alternativ", [PROGRAM("main", vars_, r)], tests=T + K11_OK.join(["""
TEST 'Mit Rezept B: von X1 direkt nach X3'
  p.S9_Rezept_B := TRUE;
""", """  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B3_Voll := TRUE; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.X2); ASSERT_FALSE(p.X1);
END_TEST
TEST 'Ohne Rezept B: wie bisher'
""", """  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
"""]))


def k11_ueberwachung_kette():
    vars_ = copy.deepcopy(k11.VARS) + [V("Anzahl_Schritte", "INT"), V("Genau_einer"), V("H9_Kette_Fehler", loc="%QX0.5")]
    r = strip_figs(k11.rungs())
    r += [
        RUNG("Zähler auf 0", BLK("MOVE", IN="0", OUT="Anzahl_Schritte"), fig="a11_kettenfehler"),
    ] + [RUNG(f"X{i} zählen", NO(f"X{i}"), BLK("ADD", IN1="Anzahl_Schritte", IN2="1", OUT="Anzahl_Schritte"), fig="a11_kettenfehler") for i in range(5)] + [
        RUNG("genau ein Schritt aktiv?", BLK("EQ", IN1="Anzahl_Schritte", IN2="1", OUT="Genau_einer"), fig="a11_kettenfehler"),
        RUNG("Störung, wenn nicht", NC("Genau_einer"), OUT("H9_Kette_Fehler"), fig="a11_kettenfehler"),
    ]
    return PROJECT("a11_kettenfehler", [PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Normaler Ablauf: kein Fehler'
{K11_OK}  ASSERT_FALSE(p.H9_Kette_Fehler);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p(); ASSERT_FALSE(p.H9_Kette_Fehler);
END_TEST
TEST 'Zwei Schritte oder keiner: Fehler'
{K11_OK}  p.X2 := TRUE; p(); ASSERT_TRUE(p.H9_Kette_Fehler);
  p.X0 := FALSE; p.X2 := FALSE; p(); ASSERT_TRUE(p.H9_Kette_Fehler);
END_TEST
""")


def k11_laufzeit():
    vars_ = copy.deepcopy(k11.VARS) + [
        V("S3_Quittieren", loc="%IX1.1"), V("H9_Laufzeit", loc="%QX0.5"),
        V("T_X1", "TON"), V("T_X2", "TON"), V("X1_zu_lang"), V("X2_zu_lang"), V("Kette_Stoerung"),
    ]
    r = strip_figs(k11.rungs())
    r[idx(r, "Freigabe der Transitionen: Automatik oder Einzelschritt")] = RUNG("Freigabe der Transitionen, nicht bei Störung",
        NO("S5_Auto"), NO("S0_Stopp"), NC("Kette_Stoerung"), PAR(NC("S6_Einzelschritt"), PC("S7_Weiter")), OUT("Weiter_frei"), fig="a11_laufzeit")
    r[idx(r, "Aktionen nur ohne Stopp")] = RUNG("Aktionen nur ohne Stopp und ohne Störung",
        NO("S5_Auto"), NO("S0_Stopp"), NC("Kette_Stoerung"), OUT("Lauf_ok"), fig="a11_laufzeit")
    r = r[:1] + [
        RUNG("Überwachung Schritt 1: 60 s", NO("X1"), BLK("TON", "T_X1", PT="T#60s"), OUT("X1_zu_lang"), fig="a11_laufzeit"),
        RUNG("Überwachung Schritt 2: 60 s", NO("X2"), BLK("TON", "T_X2", PT="T#60s"), OUT("X2_zu_lang"), fig="a11_laufzeit"),
        RUNG("Störung speichern", PAR(NO("X1_zu_lang"), NO("X2_zu_lang")), SET("Kette_Stoerung"), fig="a11_laufzeit"),
        RUNG("Quittieren", PC("S3_Quittieren"), RES("Kette_Stoerung"), fig="a11_laufzeit"),
        RUNG("Anzeige", NO("Kette_Stoerung"), OUT("H9_Laufzeit"), fig="a11_laufzeit"),
    ] + r[1:]
    return PROJECT("a11_laufzeit", [PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Schritt 1 dauert zu lange: Kette haelt, Quittieren setzt fort'
{K11_OK}  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  ASSERT_TRUE(p.Y1_Ventil_A);
  ADVANCE_TIME({59900*MS}); p(); ASSERT_FALSE(p.H9_Laufzeit);
  ADVANCE_TIME({100*MS}); p(); p();
  ASSERT_TRUE(p.H9_Laufzeit); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H9_Laufzeit);
  p(); ASSERT_TRUE(p.X2);
END_TEST
""")


PROJECTS += [k11_abtropf(), k11_alternativ(), k11_ueberwachung_kette(), k11_laufzeit()]

# ---------------------------------------------------------------- Kapitel 12
K12_MAIN = main_of(k12.PROJECTS[0])
K12_OK = "  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();\n"


def k12_laufzeit():
    vars_ = copy.deepcopy(K12_MAIN["vars"]) + [
        V("Q1_Band", doc="vom Bandnetzwerk der Anlage"), V("B1_Flasche", loc="%IX0.4"),
        V("H24_Laufzeit", loc="%QX0.4"), V("T_Laufzeit", "TON"), V("Ursache_Laufzeit"),
        V("M_Laufzeit", "Meldung"), V("Aktiv_Laufzeit"),
    ]
    r = strip_figs(copy.deepcopy(K12_MAIN["rungs"]))
    i = idx(r, "Ursache Vorrat leer")
    r.insert(i + 1, RUNG("Ursache Laufzeit: Band 20 s ohne Flasche", NO("Q1_Band"), NC("B1_Flasche"), BLK("TON", "T_Laufzeit", PT="T#20s"), OUT("Ursache_Laufzeit"), fig="a12_laufzeit"))
    i = idx(r, "Meldung 3: Vorrat leer")
    r.insert(i + 1, RUNG("Meldung 4: Laufzeit Band", NO("Ursache_Laufzeit"),
        BLK("Meldung", "M_Laufzeit", Quittieren="S3_Quittieren", Takt="Takt", Aktiv="Aktiv_Laufzeit"), OUT("H24_Laufzeit"), fig="a12_laufzeit"))
    r[idx(r, "Sammelstörung")] = RUNG("Sammelstörung", PAR(NO("Aktiv_Motorschutz"), NO("Aktiv_NotHalt"), NO("Aktiv_Vorrat"), NO("Aktiv_Laufzeit")),
        PAR(OUT("Stoerung"), OUT("H2_Sammelstoerung")), fig="a12_laufzeit")
    i = idx(r, "Erstwert 3")
    r.insert(i + 1, RUNG("Erstwert 4", PC("Ursache_Laufzeit"), NC("Erstwert_gesetzt"), BLK("MOVE", IN="4", OUT="Erstwert"), SET("Erstwert_gesetzt"), fig="a12_laufzeit"))
    return PROJECT("a12_laufzeit", [k12.MELDUNG, PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Band 20 s ohne Flasche: Meldung 4'
{K12_OK}  p.Q1_Band := TRUE; p();
  ADVANCE_TIME({19900*MS}); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  ADVANCE_TIME({100*MS}); p(); p();
  ASSERT_TRUE(p.Aktiv_Laufzeit); ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_EQ(p.Erstwert, 4);
END_TEST
TEST 'Flasche kommt rechtzeitig: keine Meldung'
{K12_OK}  p.Q1_Band := TRUE; p();
  ADVANCE_TIME({15000*MS}); p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ADVANCE_TIME({15000*MS}); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
""")


def k12_hupe():
    vars_ = copy.deepcopy(K12_MAIN["vars"]) + [
        V("H9_Hupe", loc="%QX0.4"), V("Neu_Motorschutz"), V("Neu_NotHalt"), V("Neu_Vorrat"),
    ]
    r = strip_figs(copy.deepcopy(K12_MAIN["rungs"]))
    for n in ("Motorschutz", "NotHalt", "Vorrat"):
        for e in r:
            for el in e["series"]:
                if el.get("kind") == "block" and el.get("instance") == "M_" + n:
                    el["pins"]["Neu"] = "Neu_" + n
    r.append(RUNG("Hupe, solange eine Meldung unquittiert ist", PAR(NO("Neu_Motorschutz"), NO("Neu_NotHalt"), NO("Neu_Vorrat")), OUT("H9_Hupe"), fig="a12_hupe"))
    return PROJECT("a12_hupe", [k12.MELDUNG, PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Hupe bis zum Quittieren, auch wenn die Ursache noch ansteht'
{K12_OK}  ASSERT_FALSE(p.H9_Hupe);
  p.B5_Vorrat_ok := FALSE; p(); ASSERT_TRUE(p.H9_Hupe);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.H9_Hupe); ASSERT_TRUE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H9_Hupe);
END_TEST
""")


MELDUNG_Q = copy.deepcopy(k12.MELDUNG)
MELDUNG_Q["name"] = "Meldung_Q"
strip_figs(MELDUNG_Q["rungs"])
MELDUNG_Q["rungs"][1] = RUNG("Quittieren nur ohne Ursache", PC("Quittieren"), NC("Ursache"), RES("Neu"), fig="a12_meldung_q")


def k12_quitt_ohne_ursache():
    vars_ = copy.deepcopy(K12_MAIN["vars"])
    for v in vars_:
        if v["type"] == "Meldung":
            v["type"] = "Meldung_Q"
    r = strip_figs(copy.deepcopy(K12_MAIN["rungs"]))
    for e in r:
        for el in e["series"]:
            if el.get("kind") == "block" and el.get("type") == "Meldung":
                el["type"] = "Meldung_Q"
    return PROJECT("a12_quitt_ohne_ursache", [MELDUNG_Q, PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Quittieren bei anstehender Ursache wirkt nicht'
VAR an : INT; aus : INT; END_VAR
{K12_OK}  p.F1_Motorschutz_ok := FALSE; p();
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_TRUE(p.M_Motorschutz.Neu);
  p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_TRUE(p.M_Motorschutz.Neu); ASSERT_TRUE(p.H2_Sammelstoerung);
""" + "".join("  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;\n" for _ in range(20)) + """  ASSERT_GT(an, 5); ASSERT_GT(aus, 5);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.M_Motorschutz.Neu); ASSERT_FALSE(p.H21_Motorschutz); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
""")


MELDUNG_E = copy.deepcopy(k12.MELDUNG)
MELDUNG_E["name"] = "Meldung_E"
strip_figs(MELDUNG_E["rungs"])
MELDUNG_E["vars"] = MELDUNG_E["vars"][:3] + [V("Takt_schnell", cls="input"), V("Erst", cls="input", doc="TRUE = diese Meldung kam zuerst")] + MELDUNG_E["vars"][3:]
MELDUNG_E["rungs"][3] = RUNG("Anzeige: Erstmeldung blinkt schnell",
    PAR([NO("Neu"), NO("Erst"), NO("Takt_schnell")], [NO("Neu"), NC("Erst"), NO("Takt")], [NC("Neu"), NO("Ursache")]), OUT("Anzeige"), fig="a12_meldung_e")


def k12_erst_blinkt():
    vars_ = copy.deepcopy(K12_MAIN["vars"]) + [
        V("Takt_schnell"), V("Pause2_um"), V("T_Hell2", "TON"), V("T_Dunkel2", "TON"),
        V("Erst_1"), V("Erst_2"), V("Erst_3"),
    ]
    for v in vars_:
        if v["type"] == "Meldung":
            v["type"] = "Meldung_E"
    r = strip_figs(copy.deepcopy(K12_MAIN["rungs"]))
    for e in r:
        for el in e["series"]:
            if el.get("kind") == "block" and el.get("type") == "Meldung":
                el["type"] = "Meldung_E"
                n = {"M_Motorschutz": 1, "M_NotHalt": 2, "M_Vorrat": 3}[el["instance"]]
                el["pins"]["Takt_schnell"] = "Takt_schnell"
                el["pins"]["Erst"] = f"Erst_{n}"
    r = r[:2] + [
        RUNG("Schneller Takt: Hellphase", NC("Pause2_um"), BLK("TON", "T_Hell2", PT="T#125ms"), OUT("Takt_schnell"), fig="a12_erst"),
        RUNG("Schneller Takt: Dunkelphase", NO("Takt_schnell"), BLK("TON", "T_Dunkel2", PT="T#125ms"), OUT("Pause2_um"), fig="a12_erst"),
    ] + [RUNG(f"Erstwert {n}?", BLK("EQ", IN1="Erstwert", IN2=str(n), OUT=f"Erst_{n}"), fig="a12_erst") for n in (1, 2, 3)] + r[2:]
    count = "".join("  p(); ADVANCE_TIME(20000000);"
                    " IF p.H21_Motorschutz <> a1 THEN w1 := w1 + 1; END_IF; a1 := p.H21_Motorschutz;"
                    " IF p.H23_Vorrat <> a3 THEN w3 := w3 + 1; END_IF; a3 := p.H23_Vorrat;\n" for _ in range(100))
    return PROJECT("a12_erst_blinkt", [MELDUNG_E, PROGRAM("main", vars_, r)], tests=T + f"""
TEST 'Erstmeldung wechselt rund viermal so oft'
VAR w1 : INT; w3 : INT; a1 : BOOL; a3 : BOOL; END_VAR
{K12_OK}  p.F1_Motorschutz_ok := FALSE; p(); p.B5_Vorrat_ok := FALSE; p(); p();
  ASSERT_EQ(p.Erstwert, 1);
{count}  ASSERT_TRUE(w1 >= 11 AND w1 <= 13);
  ASSERT_TRUE(w3 >= 3 AND w3 <= 4);
END_TEST
""")


PROJECTS += [k12_laufzeit(), k12_hupe(), k12_quitt_ohne_ursache(), k12_erst_blinkt()]

# ---------------------------------------------------------------- Kapitel 13
K13_OK = k13.OK
K13_START = k13.START
LEER, VOLL = k13.LEER, k13.VOLL


def g(gramm):
    return round(LEER + gramm / 1000 * (65535 - LEER))


def k13_erstwert():
    vars_ = copy.deepcopy(k13.VARS) + [V("Erstwert", "INT"), V("Erstwert_gesetzt")]
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Sammelstörung")
    neu = [RUNG(f"Erstwert {n + 1}", PC(u), NC("Erstwert_gesetzt"), BLK("MOVE", IN=str(n + 1), OUT="Erstwert"), SET("Erstwert_gesetzt"), fig="a13_erstwert")
           for n, (_, u, _, _) in enumerate(k13.MELD)]
    neu.append(RUNG("Erstwert löschen, wenn alles quittiert", NC("Stoerung"), NO("Erstwert_gesetzt"), BLK("MOVE", IN="0", OUT="Erstwert"), RES("Erstwert_gesetzt"), fig="a13_erstwert"))
    r[i + 1:i + 1] = neu
    return PROJECT("a13_erstwert", [k12.MELDUNG, k10.SKAL, PROGRAM("main", vars_, r)], tests=k13.TESTS + f"""
TEST 'Erstwert: Fuellzeit vor Motorschutz'
{K13_OK}{K13_START}  p.B1_Flasche := TRUE; p();
  ADVANCE_TIME({10000*MS}); p(); p();
  p.F1_Motorschutz_ok := FALSE; p(); p();
  ASSERT_EQ(p.Erstwert, 4);
  p.F1_Motorschutz_ok := TRUE; p.S3_Quittieren := TRUE; p(); p(); p.S3_Quittieren := FALSE; p();
  ASSERT_EQ(p.Erstwert, 0);
END_TEST
""")


def k13_rezept():
    vars_ = copy.deepcopy(k13.VARS) + [V("S10_Rezept_B", loc="%IX1.2", doc="TRUE = Rezept B, 330 g")]
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Sollgewicht erreicht")
    r[i:i] = [
        RUNG("Rezept A, nur in Grundstellung", NO("X0"), NC("S10_Rezept_B"), BLK("MOVE", IN="500.0", OUT="Soll_g"), fig="a13_rezept"),
        RUNG("Rezept B, nur in Grundstellung", NO("X0"), NO("S10_Rezept_B"), BLK("MOVE", IN="330.0", OUT="Soll_g"), fig="a13_rezept"),
    ]
    return PROJECT("a13_rezept", [k12.MELDUNG, k10.SKAL, PROGRAM("main", vars_, r)], tests=k13.TESTS + f"""
TEST 'Rezept B wirkt nur in der Grundstellung'
{K13_OK}  p.S10_Rezept_B := TRUE; p(); ASSERT_NEAR(p.Soll_g, 330.0, 0.01);
  p.S10_Rezept_B := FALSE; p(); ASSERT_NEAR(p.Soll_g, 500.0, 0.01);
{K13_START}  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2);
  p.S10_Rezept_B := TRUE; p(); ASSERT_NEAR(p.Soll_g, 500.0, 0.01);
  p.BT1_Roh := {g(340)}; p(); ASSERT_TRUE(p.X2);
END_TEST
""")


def k13_nachdosieren():
    vars_ = copy.deepcopy(k13.VARS) + [
        V("Grob_g", "REAL", init="480.0", doc="Ende Grobfüllen"),
        V("Grob_erreicht"),
        V("X5", doc="Beruhigen"), V("X6", doc="Feinfüllen"), V("T8"), V("T9"),
        V("T_Beruhigen", "TON"), V("Beruhigt"),
        V("T_Fein_an", "TON"), V("T_Fein_aus", "TON"), V("Fein_Pause"), V("Fein_wieder"),
    ]
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Sollgewicht erreicht")
    r.insert(i + 1, RUNG("Grobgewicht erreicht", BLK("GE", IN1="Gewicht_g", IN2="Grob_g", OUT="Grob_erreicht"), fig="a13_nachdosieren"))
    r[idx(r, "Erstzyklus und Handbetrieb: Grundstellung")] = RUNG("Erstzyklus und Handbetrieb: Grundstellung", PAR(NC("Init_fertig"), NC("S5_Auto")),
        PAR(SET("X0"), RES("X1"), RES("X2"), RES("X3"), RES("X4"), RES("X5"), RES("X6"), SET("Init_fertig")))
    r[idx(r, "T3: Sollgewicht erreicht")] = RUNG("T3: Grobgewicht erreicht", NO("X2"), NO("Grob_erreicht"), NO("Betrieb"), OUT("T3"), fig="a13_nachdosieren")
    i = idx(r, "T3: Grobgewicht erreicht")
    r[i + 1:i + 1] = [
        RUNG("T8: beruhigt", NO("X5"), NO("Beruhigt"), NO("Betrieb"), OUT("T8"), fig="a13_nachdosieren"),
        RUNG("T9: Sollgewicht erreicht", NO("X6"), NO("Soll_erreicht"), NO("Betrieb"), OUT("T9"), fig="a13_nachdosieren"),
    ]
    r[idx(r, "Schritt 3")] = RUNG("Schritt 5", NO("T3"), PAR(SET("X5"), RES("X2")), fig="a13_nachdosieren")
    i = idx(r, "Schritt 5")
    r[i + 1:i + 1] = [
        RUNG("Schritt 6", NO("T8"), PAR(SET("X6"), RES("X5")), fig="a13_nachdosieren"),
        RUNG("Schritt 3", NO("T9"), PAR(SET("X3"), RES("X6")), fig="a13_nachdosieren"),
    ]
    r[idx(r, "Füllventil: Schritt 2 oder Tippen in Hand, nur mit Flasche")] = RUNG("Füllventil: grob, fein im Takt oder Tippen in Hand",
        PAR([NO("X2"), NO("Betrieb")], [NO("X6"), NO("Betrieb"), NC("Fein_Pause")], [NC("S5_Auto"), NO("S9_Hand_Ventil"), NO("B1_Flasche"), NC("Stoerung")]),
        OUT("Y1_Fuellventil"), fig="a13_nachdosieren")
    i = idx(r, "Abtropfzeit")
    r[i:i] = [
        RUNG("Beruhigungszeit", NO("X5"), BLK("TON", "T_Beruhigen", PT="T#500ms"), OUT("Beruhigt"), fig="a13_nachdosieren"),
        RUNG("Feinimpuls: 200 ms auf", NO("X6"), NC("Fein_wieder"), BLK("TON", "T_Fein_an", PT="T#200ms"), OUT("Fein_Pause"), fig="a13_nachdosieren"),
        RUNG("Feinimpuls: 300 ms zu", NO("Fein_Pause"), BLK("TON", "T_Fein_aus", PT="T#300ms"), OUT("Fein_wieder"), fig="a13_nachdosieren"),
    ]
    r[idx(r, "Überwachung Füllzeit")] = RUNG("Überwachung Füllzeit: Schritte 2, 5 und 6",
        PAR(NO("X2"), NO("X5"), NO("X6")), NO("Betrieb"), BLK("TON", "T_Fuell", PT="T#10s"), OUT("Fuellzeit_um"), fig="a13_nachdosieren")
    pulses = "".join("  p(); ADVANCE_TIME(20000000); IF p.Y1_Fuellventil <> alt THEN wechsel := wechsel + 1; END_IF; alt := p.Y1_Fuellventil;\n" for _ in range(100))
    return PROJECT("a13_nachdosieren", [k12.MELDUNG, k10.SKAL, PROGRAM("main", vars_, r)], tests=k13.T + f"""
TEST 'Grob bis 480 g, Pause, fein in Impulsen bis 500 g'
VAR wechsel : INT; alt : BOOL; END_VAR
{K13_OK}{K13_START}  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_TRUE(p.Y1_Fuellventil);
  p.BT1_Roh := {g(485)}; p(); ASSERT_TRUE(p.X5); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME({400*MS}); p(); ASSERT_TRUE(p.X5);
  ADVANCE_TIME({100*MS}); p(); p(); ASSERT_TRUE(p.X6);
  alt := p.Y1_Fuellventil;
{pulses}  ASSERT_TRUE(wechsel >= 7 AND wechsel <= 9);
  ASSERT_TRUE(p.X6); ASSERT_FALSE(p.H2_Sammelstoerung);
  p.BT1_Roh := {VOLL}; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
END_TEST
""")


def k13_ausschuss():
    vars_ = copy.deepcopy(k13.VARS) + [
        V("H4_Ausschuss", loc="%QX1.3"), V("Zu_schwer"), V("Flasche_Ausschuss"), V("Max_g", "REAL", init="510.0"),
    ]
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Sollgewicht erreicht")
    r.insert(i + 1, RUNG("Zu schwer?", BLK("GT", IN1="Gewicht_g", IN2="Max_g", OUT="Zu_schwer"), fig="a13_ausschuss"))
    i = idx(r, "T5: Flasche hat Füllposition verlassen")
    r[i:i] = [
        RUNG("Nach dem Abtropfen wiegen", NO("T4"), NO("Zu_schwer"), PAR(SET("Flasche_Ausschuss"), SET("H4_Ausschuss")), fig="a13_ausschuss"),
        RUNG("Neue Flasche: Merker löschen", NO("T2"), RES("Flasche_Ausschuss"), fig="a13_ausschuss"),
        RUNG("Leuchte quittieren", PC("S3_Quittieren"), RES("H4_Ausschuss"), fig="a13_ausschuss"),
    ]
    r[idx(r, "Flaschen zählen")] = RUNG("Flaschen zählen, Ausschuss nicht", NO("T5"), NC("Flasche_Ausschuss"),
        BLK("CTU", "Zaehler", R="Neue_Charge", PV="Chargengroesse", CV="Stueck"), OUT("Charge_voll"), fig="a13_ausschuss")
    schwer = k13.flasche().replace(f"p.BT1_Roh := {VOLL}; p();", f"p.BT1_Roh := {g(520)}; p();")
    return PROJECT("a13_ausschuss", [k12.MELDUNG, k10.SKAL, PROGRAM("main", vars_, r)], tests=k13.TESTS + f"""
TEST 'Zu schwere Flasche zaehlt nicht und meldet Ausschuss'
{K13_OK}{K13_START}{k13.flasche()}  ASSERT_EQ(p.Stueck, 1); ASSERT_FALSE(p.H4_Ausschuss);
{schwer}  ASSERT_EQ(p.Stueck, 1); ASSERT_TRUE(p.H4_Ausschuss); ASSERT_TRUE(p.X1);
{k13.flasche()}  ASSERT_EQ(p.Stueck, 2); ASSERT_TRUE(p.H4_Ausschuss);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p(); ASSERT_FALSE(p.H4_Ausschuss);
END_TEST
""")


PROJECTS += [k13_erstwert(), k13_rezept(), k13_nachdosieren(), k13_ausschuss()]

# ---------------------------------------------------------------- Kapitel 14


def k14_doppelt():
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Füllventil: Schritt 2 oder Tippen in Hand, nur mit Flasche")
    r[i:i + 1] = [
        RUNG("Füllventil Automatik", NO("X2"), NO("Betrieb"), OUT("Y1_Fuellventil")),
        RUNG("Füllventil Hand – zweite Spule!", NC("S5_Auto"), NO("S9_Hand_Ventil"), NO("B1_Flasche"), NC("Stoerung"), OUT("Y1_Fuellventil")),
    ]
    return PROJECT("a14_doppelt", [k12.MELDUNG, k10.SKAL, PROGRAM("main", copy.deepcopy(k13.VARS), r)], tests=k13.T + f"""
TEST 'Doppelte Spule: in Automatik oeffnet das Ventil nie'
{K13_OK}{K13_START}  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2);
  ASSERT_FALSE(p.Y1_Fuellventil);
END_TEST
TEST 'Im Handbetrieb funktioniert es'
{K13_OK}  p.S5_Auto := FALSE; p.B1_Flasche := TRUE; p.S9_Hand_Ventil := TRUE; p();
  ASSERT_TRUE(p.Y1_Fuellventil);
END_TEST
""")


def k14_band_zerlegt():
    vars_ = copy.deepcopy(k13.VARS) + [V("Band_Anforderung"), V("Band_Freigabe")]
    r = strip_figs(copy.deepcopy(k13.RUNGS))
    i = idx(r, "Band: Automatik oder Tippen in Hand")
    r[i:i + 1] = [
        RUNG("Band: Anforderung", PAR(NO("Band_auto"), [NC("S5_Auto"), NO("S8_Hand_Band")]), OUT("Band_Anforderung"), fig="a14_band"),
        RUNG("Band: Freigabe", NC("Stoerung"), OUT("Band_Freigabe"), fig="a14_band"),
        RUNG("Band", NO("Band_Anforderung"), NO("Band_Freigabe"), OUT("Q1_Band"), fig="a14_band"),
    ]
    return PROJECT("a14_band_zerlegt", [k12.MELDUNG, k10.SKAL, PROGRAM("main", vars_, r)], tests=k13.TESTS)


RAMPE_UHR = FB("Rampe_Uhr", [
    V("Ziel", "REAL", cls="input"), V("Steigung", "REAL", cls="input", init="10.0", doc="maximale Änderung pro Sekunde"),
    V("Wert", "REAL", cls="output"), V("Erreicht", "BOOL", cls="output"),
    V("Uhr", "TON"), V("Jetzt", "TIME"), V("Vorher", "TIME"), V("dt_s", "REAL"), V("Schritt", "REAL"), V("Abstand", "REAL"),
], st="""  (* Zeit seit dem letzten Aufruf selbst messen *)
  Uhr(IN := TRUE, PT := T#1h);
  Jetzt := Uhr.ET;
  IF Jetzt >= Vorher THEN
    dt_s := TO_REAL(TIME_TO_DINT(Jetzt - Vorher)) / 1000.0;
  ELSE
    dt_s := 0.0;
  END_IF;
  Vorher := Jetzt;
  IF Uhr.Q THEN
    Uhr(IN := FALSE);
    Vorher := T#0s;
  END_IF;
  Schritt := Steigung * dt_s;
  Abstand := Ziel - Wert;
  IF Abstand > Schritt THEN
    Wert := Wert + Schritt;
  ELSIF Abstand < -Schritt THEN
    Wert := Wert - Schritt;
  ELSE
    Wert := Ziel;
  END_IF;
  Erreicht := (Wert = Ziel);""", doc="Rampe, die ihre Zykluszeit selbst misst")

BEGRENZEN = FUN("Begrenzen", "REAL", [
    V("Wert", "REAL", cls="input"), V("Min", "REAL", cls="input"), V("Max", "REAL", cls="input"),
], st="""  IF Wert < Min THEN
    Begrenzen := Min;
  ELSIF Wert > Max THEN
    Begrenzen := Max;
  ELSE
    Begrenzen := Wert;
  END_IF;""", doc="Wert auf Min…Max begrenzen")


def steps(n, dt_ms):
    return f"  p(); ADVANCE_TIME({dt_ms * MS});\n" * n


PROJECTS += [k14_doppelt(), k14_band_zerlegt(),
    PROJECT("a14_zykluszeit", [k14.RAMPE, RAMPE_UHR, PROGRAM("main", [
        V("Ziel", "REAL", init="1500.0"), V("W_fest", "REAL"), V("W_uhr", "REAL"),
        V("R1", "Rampe"), V("R2", "Rampe_Uhr"),
    ], [
        RUNG("Zykluszeit als Eingang (0,02 s)", BLK("Rampe", "R1", Ziel="Ziel", Steigung="500.0", Zyklus_s="0.02", Wert="W_fest")),
        RUNG("Zykluszeit gemessen", BLK("Rampe_Uhr", "R2", Ziel="Ziel", Steigung="500.0", Wert="W_uhr"), fig="a14_rampe_uhr"),
    ])], tests=T + f"""
TEST 'Task 10 ms: feste Rampe doppelt so schnell, gemessene richtig'
{steps(101, 10)}  ASSERT_NEAR(p.W_fest, 1010.0, 0.5);
  ASSERT_NEAR(p.W_uhr, 500.0, 6.0);
END_TEST
TEST 'Task 20 ms: beide gleich'
{steps(51, 20)}  ASSERT_NEAR(p.W_fest, 510.0, 0.5);
  ASSERT_NEAR(p.W_uhr, 500.0, 11.0);
END_TEST
"""),
    PROJECT("a14_begrenzen", [BEGRENZEN, PROGRAM("main", [
        V("Soll_Eingabe", "REAL", doc="vom Bediener"), V("Soll_g", "REAL"),
    ], [
        RUNG("Sollgewicht auf 100…900 g begrenzen", BLK("Begrenzen", Wert="Soll_Eingabe", Min="100.0", Max="900.0", OUT="Soll_g"), fig="a14_begrenzen"),
    ])], tests=T + """
TEST 'Begrenzer'
  p.Soll_Eingabe := 50.0; p(); ASSERT_NEAR(p.Soll_g, 100.0, 0.001);
  p.Soll_Eingabe := 500.0; p(); ASSERT_NEAR(p.Soll_g, 500.0, 0.001);
  p.Soll_Eingabe := 1200.0; p(); ASSERT_NEAR(p.Soll_g, 900.0, 0.001);
END_TEST
"""),
]

# ---------------------------------------------------------------- Kapitel 15
PROJECTS.append(PROJECT("a15_charge", [PROGRAM("main", [
    V("Cmd_Start", loc="%MX0.0"), V("Cmd_Stopp", loc="%MX0.1"),
    V("Q1_Band", loc="%QX0.0"), V("Stueck", "INT", loc="%QW0"),
    V("Soll_Stueck", "INT", loc="%MW0", doc="vom Modbus-Client geschrieben"),
    V("Zaehler", "CTU"), V("Fertig"),
], [
    RUNG("Charge fertig?", BLK("GE", IN1="Stueck", IN2="Soll_Stueck", OUT="Fertig"), fig="a15_charge"),
    RUNG("Band, stoppt bei fertiger Charge", PAR(NO("Cmd_Start"), NO("Q1_Band")), NC("Cmd_Stopp"), NC("Fertig"), OUT("Q1_Band"), fig="a15_charge"),
    RUNG("Starts zählen", NO("Cmd_Start"), BLK("CTU", "Zaehler", R="Cmd_Stopp", PV="32767", CV="Stueck"), fig="a15_charge"),
])], tests=T + """
TEST 'Band stoppt bei Soll_Stueck'
  p.Soll_Stueck := 2;
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_TRUE(p.Q1_Band); ASSERT_EQ(p.Stueck, 1);
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_EQ(p.Stueck, 2); ASSERT_FALSE(p.Q1_Band);
  p.Cmd_Stopp := TRUE; p(); p.Cmd_Stopp := FALSE; p();
  ASSERT_EQ(p.Stueck, 0);
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p(); ASSERT_TRUE(p.Q1_Band);
END_TEST
"""))


# Abbildungen nur aus zusammenhängenden Netzwerken: getrennte Gruppen bekommen _1, _2, …
SPLIT = {}
for _proj in PROJECTS:
    for _pou in _proj["pous"]:
        _rs = _pou.get("rungs") or []
        _names = {}
        for _i, _r in enumerate(_rs):
            if _r.get("fig"):
                _names.setdefault(_r["fig"], []).append(_i)
        for _n, _ix in _names.items():
            _groups = [[_ix[0]]]
            for _i in _ix[1:]:
                if _i == _groups[-1][-1] + 1:
                    _groups[-1].append(_i)
                else:
                    _groups.append([_i])
            if len(_groups) > 1:
                SPLIT[_n] = len(_groups)
                for _g, _grp in enumerate(_groups, 1):
                    for _i in _grp:
                        _rs[_i]["fig"] = f"{_n}_{_g}"
