from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k09_vergleich", [
        PROGRAM("main", [
            V("Fuellstand", "INT", doc="Füllstand in Prozent"),
            V("Grenze_hoch", "INT", init="90", flag="constant"),
            V("Zu_hoch", doc="Füllstand über Grenze"),
            V("Leer", doc="Füllstand gleich 0"),
            V("H1_Warnung", loc="%QX0.0"),
            V("Freigabe", doc="nur für das Beispiel mit EN"),
            V("Vergleich_mit_EN"),
        ], [
            RUNG("Größer als: Ergebnis an OUT", BLK("GT", IN1="Fuellstand", IN2="Grenze_hoch", OUT="Zu_hoch"), fig="k09_gt"),
            RUNG("Gleich", BLK("EQ", IN1="Fuellstand", IN2="0", OUT="Leer"), fig="k09_gt"),
            RUNG("Ergebnis abfragen", NO("Zu_hoch"), OUT("H1_Warnung"), fig="k09_gt"),
            RUNG("So nicht: ENO ist nicht das Ergebnis", BLK("GT", IN1="Fuellstand", IN2="Grenze_hoch"), OUT("Vergleich_mit_EN"), fig="k09_eno_falle"),
        ])
    ], tests=T + """
TEST 'Vergleiche'
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.Zu_hoch); ASSERT_FALSE(p.H1_Warnung); ASSERT_FALSE(p.Leer);
  p.Fuellstand := 95; p(); ASSERT_TRUE(p.Zu_hoch); ASSERT_TRUE(p.H1_Warnung);
  p.Fuellstand := 0; p(); ASSERT_TRUE(p.Leer);
END_TEST
TEST 'ENO ist immer TRUE, wenn der Baustein laeuft'
  p.Fuellstand := 10; p(); ASSERT_TRUE(p.Vergleich_mit_EN);
END_TEST
"""),
    PROJECT("k09_en", [
        PROGRAM("main", [
            V("Fuellstand", "INT"), V("Messen", loc="%IX0.0", doc="Freigabe der Messung"),
            V("Zu_hoch"),
        ], [
            RUNG("Mit EN: OUT wird nur bei Freigabe berechnet", NO("Messen"), BLK("GT", IN1="Fuellstand", IN2="90", OUT="Zu_hoch"), fig="k09_en"),
        ])
    ], tests=T + """
TEST 'ohne EN bleibt OUT stehen'
  p.Messen := TRUE; p.Fuellstand := 95; p(); ASSERT_TRUE(p.Zu_hoch);
  p.Messen := FALSE; p.Fuellstand := 10; p(); ASSERT_TRUE(p.Zu_hoch);
  p.Messen := TRUE; p(); ASSERT_FALSE(p.Zu_hoch);
END_TEST
"""),
    PROJECT("k09_skalieren", [
        PROGRAM("main", [
            V("LT1_Roh", "UINT", loc="%IW0", doc="Analogeingang 0…65535 = 0…20 mA"),
            V("Roh_REAL", "REAL"), V("Ohne_Offset", "REAL"), V("Anteil", "REAL"),
            V("Gewicht_g", "REAL", doc="0…1000 g bei 4…20 mA"),
            V("Roh_4mA", "REAL", init="13107.0", flag="constant"),
            V("Spanne", "REAL", init="52428.0", flag="constant", doc="65535 - 13107"),
            V("Messbereich_g", "REAL", init="1000.0", flag="constant"),
            V("Drahtbruch", doc="Signal unter 3,6 mA"),
            V("Roh_3_6mA", "UINT", init="11796", flag="constant"),
        ], [
            RUNG("Rohwert in REAL umwandeln, 4-mA-Offset abziehen",
                 BLK("TO_REAL", IN="LT1_Roh", OUT="Roh_REAL"),
                 BLK("SUB", IN1="Roh_REAL", IN2="Roh_4mA", OUT="Ohne_Offset"), fig="k09_skalieren"),
            RUNG("Auf den Messbereich skalieren",
                 BLK("DIV", IN1="Ohne_Offset", IN2="Spanne", OUT="Anteil"),
                 BLK("MUL", IN1="Anteil", IN2="Messbereich_g", OUT="Gewicht_g"), fig="k09_skalieren"),
            RUNG("Drahtbruch erkennen", BLK("LT", IN1="LT1_Roh", IN2="Roh_3_6mA", OUT="Drahtbruch"), fig="k09_drahtbruch"),
        ])
    ], tests=T + """
TEST 'Skalierung 4...20 mA auf 0...1000 g'
  p.LT1_Roh := 13107; p(); ASSERT_NEAR(p.Gewicht_g, 0.0, 0.1); ASSERT_FALSE(p.Drahtbruch);
  p.LT1_Roh := 65535; p(); ASSERT_NEAR(p.Gewicht_g, 1000.0, 0.1);
  p.LT1_Roh := 39321; p(); ASSERT_NEAR(p.Gewicht_g, 500.0, 0.1);
  p.LT1_Roh := 0; p(); ASSERT_TRUE(p.Drahtbruch);
END_TEST
"""),
    PROJECT("k09_hysterese", [
        PROGRAM("main", [
            V("Fuellstand", "INT", loc="%IW1", doc="Behälter in Prozent"),
            V("Ein_ab", "INT", init="80", doc="Pumpe ein ab"), V("Aus_unter", "INT", init="20", doc="Pumpe aus unter"),
            V("Ueber_Ein"), V("Unter_Aus"),
            V("Pumpe", "RS"), V("K1_Pumpe", loc="%QX0.0"),
        ], [
            RUNG("Obere Schaltschwelle", BLK("GE", IN1="Fuellstand", IN2="Ein_ab", OUT="Ueber_Ein"), fig="k09_hysterese"),
            RUNG("Untere Schaltschwelle", BLK("LT", IN1="Fuellstand", IN2="Aus_unter", OUT="Unter_Aus"), fig="k09_hysterese"),
            RUNG("Zweipunktverhalten", NO("Ueber_Ein"), BLK("RS", "Pumpe", R1="Unter_Aus"), OUT("K1_Pumpe"), fig="k09_hysterese"),
        ])
    ], tests=T + """
TEST 'Hysterese'
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.Fuellstand := 80; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 50; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 20; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 19; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
"""),
    PROJECT("k09_move", [
        PROGRAM("main", [
            V("S1_Rezept_A", loc="%IX0.0"), V("S2_Rezept_B", loc="%IX0.1"),
            V("Sollgewicht_g", "REAL", init="500.0", flag="retain"),
            V("Rezept_A_g", "REAL", init="500.0", flag="constant"), V("Rezept_B_g", "REAL", init="330.0", flag="constant"),
        ], [
            RUNG("Rezept A übernehmen", PC("S1_Rezept_A"), BLK("MOVE", IN="Rezept_A_g", OUT="Sollgewicht_g"), fig="k09_move"),
            RUNG("Rezept B übernehmen", PC("S2_Rezept_B"), BLK("MOVE", IN="Rezept_B_g", OUT="Sollgewicht_g"), fig="k09_move"),
        ])
    ], tests=T + """
TEST 'Rezeptwahl'
  p(); ASSERT_NEAR(p.Sollgewicht_g, 500.0, 0.01);
  p.S2_Rezept_B := TRUE; p(); ASSERT_NEAR(p.Sollgewicht_g, 330.0, 0.01);
  p.S2_Rezept_B := FALSE; p(); ASSERT_NEAR(p.Sollgewicht_g, 330.0, 0.01);
  p.S1_Rezept_A := TRUE; p(); ASSERT_NEAR(p.Sollgewicht_g, 500.0, 0.01);
END_TEST
"""),
]
