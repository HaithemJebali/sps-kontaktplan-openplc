from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k06_flanken", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0", doc="Taster"),
            V("Impuls_steigend", doc="ein Zyklus TRUE beim Drücken"),
            V("Impuls_fallend", doc="ein Zyklus TRUE beim Loslassen"),
            V("Impuls_Baustein", doc="wie Impuls_steigend, mit R_TRIG"),
            V("Impuls_Spule", doc="mit Flankenspule"),
            V("Flanke_S1", "R_TRIG", doc="Instanz Flankenerkennung"),
        ], [
            RUNG("P-Kontakt: steigende Flanke", PC("S1"), OUT("Impuls_steigend"), fig="k06_pn"),
            RUNG("N-Kontakt: fallende Flanke", NCF("S1"), OUT("Impuls_fallend"), fig="k06_pn"),
            RUNG("Dasselbe mit dem Baustein R_TRIG", NO("S1"), BLK("R_TRIG", "Flanke_S1"), OUT("Impuls_Baustein"), fig="k06_rtrig"),
            RUNG("Flankenspule", NO("S1"), PCOIL("Impuls_Spule"), fig="k06_pspule"),
        ])
    ], tests=T + """
TEST 'Impulse dauern genau einen Zyklus'
  p(); ASSERT_FALSE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_fallend);
  p.S1 := TRUE; p();
  ASSERT_TRUE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_fallend);
  ASSERT_TRUE(p.Impuls_Baustein); ASSERT_TRUE(p.Impuls_Spule);
  p();
  ASSERT_FALSE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_Baustein); ASSERT_FALSE(p.Impuls_Spule);
  p(); ASSERT_FALSE(p.Impuls_steigend);
  p.S1 := FALSE; p();
  ASSERT_TRUE(p.Impuls_fallend); ASSERT_FALSE(p.Impuls_steigend);
  p(); ASSERT_FALSE(p.Impuls_fallend);
END_TEST
"""),
    PROJECT("k06_stromstoss", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0", doc="Taster im Flur"),
            V("H1_Licht", loc="%QX0.0"),
            V("Tastendruck", doc="Impuls beim Drücken"),
        ], [
            RUNG("Impuls beim Drücken", PC("S1_Taster"), OUT("Tastendruck"), fig="k06_stromstoss"),
            RUNG("Licht umschalten", PAR([NO("Tastendruck"), NC("H1_Licht")], [NC("Tastendruck"), NO("H1_Licht")]), OUT("H1_Licht"), fig="k06_stromstoss"),
        ])
    ], tests=T + """
TEST 'Jeder Druck schaltet um, Halten aendert nichts'
VAR i : INT; END_VAR
  p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
  FOR i := 1 TO 20 DO p(); END_FOR;
  ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := FALSE; p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := FALSE; p(); p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
"""),
    PROJECT("k06_stromstoss_falsch", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0"), V("H1_Licht", loc="%QX0.0"),
        ], [
            RUNG("Ohne Flanke: Licht flackert", PAR([NO("S1_Taster"), NC("H1_Licht")], [NC("S1_Taster"), NO("H1_Licht")]), OUT("H1_Licht"), fig="k06_stromstoss_falsch"),
        ])
    ], tests=T + """
TEST 'Ohne Flanke wechselt das Licht in jedem Zyklus'
  p.S1_Taster := TRUE;
  p(); ASSERT_TRUE(p.H1_Licht);
  p(); ASSERT_FALSE(p.H1_Licht);
  p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
"""),
    PROJECT("k06_quittieren", [
        PROGRAM("main", [
            V("F1_Motorschutz_ok", loc="%IX0.0", doc="Öffner: TRUE = in Ordnung"),
            V("S3_Quittieren", loc="%IX0.1", doc="Taster Quittieren"),
            V("H2_Stoerung", loc="%QX0.0", doc="Störmeldung, gespeichert"),
        ], [
            RUNG("Störung speichern", NC("F1_Motorschutz_ok"), SET("H2_Stoerung"), fig="k06_quittieren"),
            RUNG("Quittieren mit Flanke, nur wenn Ursache weg", PC("S3_Quittieren"), NO("F1_Motorschutz_ok"), RES("H2_Stoerung"), fig="k06_quittieren"),
        ])
    ], tests=T + """
TEST 'Stoerung bleibt bis zur Quittierung'
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.F1_Motorschutz_ok := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H2_Stoerung);
END_TEST
TEST 'Quittieren waehrend die Ursache ansteht wirkt nicht'
  p.F1_Motorschutz_ok := FALSE; p();
  p.S3_Quittieren := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
END_TEST
TEST 'Klemmender Quittiertaster unterdrueckt keine neue Stoerung'
  p.F1_Motorschutz_ok := TRUE; p.S3_Quittieren := TRUE; p(); p();
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.F1_Motorschutz_ok := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
END_TEST
"""),
]

PROJECTS.append(PROJECT("k06_uebungen", [
    PROGRAM("main", [
        V("S1_Taster", loc="%IX0.0"), V("S2_Taster", loc="%IX0.1"), V("H1_Licht", loc="%QX0.0"),
        V("Tastendruck"), V("S3", loc="%IX0.2"), V("S3_alt", doc="Pegel aus dem vorigen Zyklus"),
        V("S3_Impuls"),
    ], [
        RUNG("Impuls von zwei Tastern", PAR(PC("S1_Taster"), PC("S2_Taster")), OUT("Tastendruck"), fig="k06_loes_zwei"),
        RUNG("Licht umschalten", PAR([NO("Tastendruck"), NC("H1_Licht")], [NC("Tastendruck"), NO("H1_Licht")]), OUT("H1_Licht"), fig="k06_loes_zwei"),
        RUNG("Flanke selbst gebaut: Impuls", NO("S3"), NC("S3_alt"), OUT("S3_Impuls"), fig="k06_loes_selbst"),
        RUNG("Flankenmerker nachführen", NO("S3"), OUT("S3_alt"), fig="k06_loes_selbst"),
    ])
], tests=T + """
TEST 'zwei Taster schalten um'
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := FALSE; p.S2_Taster := TRUE; p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
TEST 'selbst gebaute Flanke'
  p.S3 := TRUE; p(); ASSERT_TRUE(p.S3_Impuls);
  p(); ASSERT_FALSE(p.S3_Impuls);
  p.S3 := FALSE; p(); ASSERT_FALSE(p.S3_Impuls);
  p.S3 := TRUE; p(); ASSERT_TRUE(p.S3_Impuls);
END_TEST
"""))
