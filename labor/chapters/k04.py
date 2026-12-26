from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k04_pumpe", [
        PROGRAM("main", [
            V("S1_Hand_Ein", loc="%IX0.0", doc="Taster Pumpe Hand (Schließer)"),
            V("S5_Auto", loc="%IX0.1", doc="Wahlschalter: TRUE = Automatik, FALSE = Hand"),
            V("B2_Hoch", loc="%IX0.2", doc="Schwimmer oben: TRUE = Niveau hoch"),
            V("F1_Motorschutz_ok", loc="%IX0.3", doc="Motorschutz, Öffner: TRUE = in Ordnung"),
            V("K1_Pumpe", loc="%QX0.0", doc="Schütz Pumpe"),
            V("H1_Stoerung", loc="%QX0.1", doc="Meldeleuchte Störung"),
            V("Anforderung", doc="Merker: Pumpe soll laufen"),
            V("Freigabe", doc="Merker: Pumpe darf laufen"),
            V("Pumpe_laeuft", cls="external", doc="globale Variable aus der Konfiguration"),
        ], [
            RUNG("Anforderung aus Automatik oder Hand",
                 PAR([NO("S5_Auto"), NO("B2_Hoch")], [NC("S5_Auto"), NO("S1_Hand_Ein")]), OUT("Anforderung"), fig="k04_pumpe"),
            RUNG("Freigabe", NO("F1_Motorschutz_ok"), OUT("Freigabe"), fig="k04_pumpe"),
            RUNG("Pumpe", NO("Anforderung"), NO("Freigabe"), PAR(OUT("K1_Pumpe"), OUT("Pumpe_laeuft")), fig="k04_pumpe"),
            RUNG("Störmeldung", NC("F1_Motorschutz_ok"), OUT("H1_Stoerung"), fig="k04_pumpe"),
        ])
    ], globals_=[V("Pumpe_laeuft", doc="Für Visualisierung: Pumpe läuft")],
    tests=T + """
TEST 'Automatik: Pumpe folgt dem Schwimmer'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B2_Hoch := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.S1_Hand_Ein := FALSE; p.B2_Hoch := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Hand: Taster wirkt, Schwimmer nicht'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := FALSE; p.B2_Hoch := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.S1_Hand_Ein := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
END_TEST
TEST 'Motorschutz sperrt und meldet'
  p.F1_Motorschutz_ok := FALSE; p.S5_Auto := FALSE; p.S1_Hand_Ein := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
TEST 'globale Variable folgt dem Schuetz'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := FALSE; p.S1_Hand_Ein := TRUE; p();
  ASSERT_TRUE(p.Pumpe_laeuft);
END_TEST
"""),
]

PROJECTS.append(PROJECT("k04_uebung", [
    PROGRAM("main", [
        V("S1_Hand_Ein", loc="%IX0.0"), V("S5_Auto", loc="%IX0.1"), V("B2_Hoch", loc="%IX0.2"),
        V("F1_Motorschutz_ok", loc="%IX0.3"), V("B1_Wasser_da", loc="%IX0.4", doc="TRUE = Wasser über Ansaugstutzen"),
        V("K1_Pumpe", loc="%QX0.0"), V("H1_Stoerung", loc="%QX0.1"),
        V("Anforderung"), V("Freigabe"),
    ], [
        RUNG("Anforderung", PAR([NO("S5_Auto"), NO("B2_Hoch")], [NC("S5_Auto"), NO("S1_Hand_Ein")]), OUT("Anforderung")),
        RUNG("Freigabe mit Trockenlaufschutz", NO("F1_Motorschutz_ok"), NO("B1_Wasser_da"), OUT("Freigabe"), fig="k04_loes_trocken"),
        RUNG("Pumpe", NO("Anforderung"), NO("Freigabe"), OUT("K1_Pumpe")),
        RUNG("Störmeldung", NC("F1_Motorschutz_ok"), OUT("H1_Stoerung")),
    ])
], tests=T + """
TEST 'ohne Wasser keine Pumpe'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := TRUE; p.B2_Hoch := TRUE; p.B1_Wasser_da := FALSE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B1_Wasser_da := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
END_TEST
"""))
