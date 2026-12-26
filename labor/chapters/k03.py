from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k03_logik", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0"), V("S2", loc="%IX0.1"), V("S3", loc="%IX0.2"), V("S4", loc="%IX0.3"),
            V("H1_Und", loc="%QX0.0"), V("H2_Oder", loc="%QX0.1"), V("H3_Nicht", loc="%QX0.2"), V("H4_Kombi", loc="%QX0.3"),
        ], [
            RUNG("UND: Reihenschaltung", NO("S1"), NO("S2"), OUT("H1_Und"), fig="k03_und"),
            RUNG("ODER: Parallelschaltung", PAR(NO("S3"), NO("S4")), OUT("H2_Oder"), fig="k03_oder"),
            RUNG("NICHT: Öffnerkontakt", NC("S1"), OUT("H3_Nicht"), fig="k03_nicht"),
            RUNG("(S1 UND S2) ODER S3", PAR([NO("S1"), NO("S2")], NO("S3")), OUT("H4_Kombi"), fig="k03_kombi"),
        ])
    ], tests=T + """
TEST 'Wahrheitstabellen'
VAR a : INT; b : INT; c : INT; END_VAR
  FOR a := 0 TO 1 DO
    FOR b := 0 TO 1 DO
      FOR c := 0 TO 1 DO
        p.S1 := a = 1; p.S2 := b = 1; p.S3 := c = 1; p.S4 := FALSE; p();
        ASSERT_EQ(p.H1_Und, p.S1 AND p.S2);
        ASSERT_EQ(p.H2_Oder, p.S3);
        ASSERT_EQ(p.H3_Nicht, NOT p.S1);
        ASSERT_EQ(p.H4_Kombi, (p.S1 AND p.S2) OR p.S3);
      END_FOR;
    END_FOR;
  END_FOR;
  p.S3 := FALSE; p.S4 := TRUE; p();
  ASSERT_TRUE(p.H2_Oder);
END_TEST
"""),
    PROJECT("k03_drahtbruch", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0", doc="Taster EIN, Schließer"),
            V("S0_Aus", loc="%IX0.1", doc="Taster AUS, Öffner: TRUE = nicht betätigt"),
            V("H1_Richtig", loc="%QX0.0"), V("H2_Falsch", loc="%QX0.1"),
        ], [
            RUNG("Richtig: Öffner im Feld wird mit Schließerkontakt abgefragt", NO("S1_Ein"), NO("S0_Aus"), OUT("H1_Richtig"), fig="k03_drahtbruch"),
            RUNG("Falsch: doppelt negiert", NO("S1_Ein"), NC("S0_Aus"), OUT("H2_Falsch"), fig="k03_drahtbruch_falsch"),
        ])
    ], tests=T + """
TEST 'Oeffner im Feld: Schliesserkontakt im Programm'
  p.S1_Ein := TRUE; p.S0_Aus := TRUE; p();
  ASSERT_TRUE(p.H1_Richtig); ASSERT_FALSE(p.H2_Falsch);
  p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.H1_Richtig); ASSERT_TRUE(p.H2_Falsch);
END_TEST
"""),
    PROJECT("k03_garagentor", [
        PROGRAM("main", [
            V("S1_Auf", loc="%IX0.0", doc="Taster AUF (Schließer)"),
            V("S2_Zu", loc="%IX0.1", doc="Taster ZU (Schließer)"),
            V("B1_Oben_frei", loc="%IX0.2", doc="Endschalter oben, Öffner: TRUE = Endlage nicht erreicht"),
            V("B2_Unten_frei", loc="%IX0.3", doc="Endschalter unten, Öffner: TRUE = Endlage nicht erreicht"),
            V("B3_LS_frei", loc="%IX0.4", doc="Lichtschranke Einfahrt: TRUE = nicht unterbrochen"),
            V("K1_Auf", loc="%QX0.0", doc="Schütz Motor AUF"),
            V("K2_Zu", loc="%QX0.1", doc="Schütz Motor ZU"),
        ], [
            RUNG("Motor AUF, solange Taster gedrückt", NO("S1_Auf"), NC("S2_Zu"), NO("B1_Oben_frei"), NC("K2_Zu"), OUT("K1_Auf"), fig="k03_tor"),
            RUNG("Motor ZU, solange Taster gedrückt", NO("S2_Zu"), NC("S1_Auf"), NO("B2_Unten_frei"), NO("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu"), fig="k03_tor"),
        ])
    ], tests=T + """
TEST 'Auf faehrt bis Endlage'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p();
  ASSERT_TRUE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
  p.B1_Oben_frei := FALSE; p();
  ASSERT_FALSE(p.K1_Auf);
END_TEST
TEST 'Beide Taster: nichts bewegt sich'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p.S2_Zu := TRUE; p();
  ASSERT_FALSE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Lichtschranke stoppt Zufahren'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); ASSERT_TRUE(p.K2_Zu);
  p.B3_LS_frei := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Drahtbruch am Endschalter wirkt wie erreichte Endlage'
  p.B1_Oben_frei := FALSE; p.S1_Auf := TRUE; p();
  ASSERT_FALSE(p.K1_Auf);
END_TEST
"""),
    # Lösungen der Übungen
    PROJECT("k03_uebungen", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0", doc="Schalter unten"), V("S2", loc="%IX0.1", doc="Schalter oben"),
            V("S3", loc="%IX0.2"),
            V("H1_Licht", loc="%QX0.0"), V("H2_Mehrheit", loc="%QX0.1"),
        ], [
            RUNG("Wechselschaltung: Licht von zwei Stellen", PAR([NO("S1"), NC("S2")], [NC("S1"), NO("S2")]), OUT("H1_Licht"), fig="k03_loes_wechsel"),
            RUNG("Zwei von drei", PAR([NO("S1"), NO("S2")], [NO("S1"), NO("S3")], [NO("S2"), NO("S3")]), OUT("H2_Mehrheit"), fig="k03_loes_mehrheit"),
        ])
    ], tests=T + """
TEST 'Wechselschaltung ist XOR, Mehrheit 2 aus 3'
VAR a : INT; b : INT; c : INT; n : INT; END_VAR
  FOR a := 0 TO 1 DO FOR b := 0 TO 1 DO FOR c := 0 TO 1 DO
    p.S1 := a = 1; p.S2 := b = 1; p.S3 := c = 1; p();
    ASSERT_EQ(p.H1_Licht, p.S1 XOR p.S2);
    n := a + b + c;
    ASSERT_EQ(p.H2_Mehrheit, n >= 2);
  END_FOR; END_FOR; END_FOR;
END_TEST
"""),
]
