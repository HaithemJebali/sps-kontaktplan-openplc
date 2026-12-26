from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

def pulse(var, n):
    return "".join(f"  p.{var} := TRUE; p(); p.{var} := FALSE; p();\n" for _ in range(n))

PROJECTS = [
    PROJECT("k08_ctu", [
        PROGRAM("main", [
            V("B1_Flasche", loc="%IX0.0", doc="Lichtschranke: TRUE = Flasche da"),
            V("S3_Neue_Charge", loc="%IX0.1", doc="Taster: Zähler zurücksetzen"),
            V("H3_Charge_voll", loc="%QX0.0"),
            V("Flaschen", "CTU", doc="Stückzähler"),
            V("Stueck", "INT", doc="aktueller Zählerstand"),
            V("Chargengroesse", "INT", init="6", doc="Flaschen pro Kasten"),
        ], [
            RUNG("Flaschen zählen", NO("B1_Flasche"), BLK("CTU", "Flaschen", R="S3_Neue_Charge", PV="Chargengroesse", CV="Stueck"), OUT("H3_Charge_voll"), fig="k08_ctu"),
        ])
    ], tests=T + """
TEST 'zaehlt Flanken, nicht Zyklen'
""" + "  p.B1_Flasche := TRUE; p(); p(); p(); p.B1_Flasche := FALSE; p();\n" + """  ASSERT_EQ(p.Stueck, 1);
END_TEST
TEST 'Charge voll nach sechs Flaschen'
""" + pulse("B1_Flasche", 5) + """  ASSERT_FALSE(p.H3_Charge_voll); ASSERT_EQ(p.Stueck, 5);
""" + pulse("B1_Flasche", 1) + """  ASSERT_TRUE(p.H3_Charge_voll);
END_TEST
TEST 'OpenPLC: CV bleibt bei PV stehen'
""" + pulse("B1_Flasche", 9) + """  ASSERT_EQ(p.Stueck, 6);
  p.S3_Neue_Charge := TRUE; p(); ASSERT_EQ(p.Stueck, 0); ASSERT_FALSE(p.H3_Charge_voll);
END_TEST
TEST 'Ruecksetzen hat Vorrang'
  p.S3_Neue_Charge := TRUE; p.B1_Flasche := TRUE; p(); ASSERT_EQ(p.Stueck, 0);
END_TEST
"""),
    PROJECT("k08_ctd", [
        PROGRAM("main", [
            V("B4_Deckel_entnommen", loc="%IX0.0", doc="Sensor: ein Deckel wurde entnommen"),
            V("S4_Magazin_gefuellt", loc="%IX0.1", doc="Taster: Magazin neu befüllt"),
            V("H4_Magazin_leer", loc="%QX0.0"),
            V("Deckel", "CTD"), V("Deckel_Rest", "INT"),
        ], [
            RUNG("Deckelvorrat herunterzählen", NO("B4_Deckel_entnommen"), BLK("CTD", "Deckel", LD="S4_Magazin_gefuellt", PV="50", CV="Deckel_Rest"), OUT("H4_Magazin_leer"), fig="k08_ctd"),
        ])
    ], tests=T + """
TEST 'Laden und Herunterzaehlen'
  p.S4_Magazin_gefuellt := TRUE; p(); p.S4_Magazin_gefuellt := FALSE; p();
  ASSERT_EQ(p.Deckel_Rest, 50); ASSERT_FALSE(p.H4_Magazin_leer);
""" + pulse("B4_Deckel_entnommen", 49) + """  ASSERT_EQ(p.Deckel_Rest, 1); ASSERT_FALSE(p.H4_Magazin_leer);
""" + pulse("B4_Deckel_entnommen", 3) + """  ASSERT_EQ(p.Deckel_Rest, 0); ASSERT_TRUE(p.H4_Magazin_leer);
END_TEST
TEST 'Ohne Laden ist der Zaehler leer'
  p(); ASSERT_TRUE(p.H4_Magazin_leer);
END_TEST
"""),
    PROJECT("k08_parkhaus", [
        PROGRAM("main", [
            V("B1_Einfahrt", loc="%IX0.0"), V("B2_Ausfahrt", loc="%IX0.1"),
            V("S9_Korrektur_Null", loc="%IX0.2", doc="Schlüsselschalter: Zähler auf 0"),
            V("H1_Besetzt", loc="%QX0.0"), V("H2_Frei", loc="%QX0.1"),
            V("Plaetze", "CTUD"), V("Belegt", "INT"),
        ], [
            RUNG("Belegte Plätze zählen", NO("B1_Einfahrt"), BLK("CTUD", "Plaetze", CD="B2_Ausfahrt", R="S9_Korrektur_Null", PV="20", CV="Belegt"), OUT("H1_Besetzt"), fig="k08_parkhaus"),
            RUNG("Frei-Anzeige", NC("H1_Besetzt"), OUT("H2_Frei"), fig="k08_parkhaus"),
        ])
    ], tests=T + """
TEST 'Ein- und Ausfahrt'
""" + pulse("B1_Einfahrt", 3) + pulse("B2_Ausfahrt", 1) + """  ASSERT_EQ(p.Belegt, 2); ASSERT_TRUE(p.H2_Frei);
END_TEST
TEST 'voll bei 20'
""" + pulse("B1_Einfahrt", 20) + """  ASSERT_TRUE(p.H1_Besetzt); ASSERT_FALSE(p.H2_Frei);
""" + pulse("B2_Ausfahrt", 1) + """  ASSERT_FALSE(p.H1_Besetzt); ASSERT_TRUE(p.H2_Frei);
END_TEST
TEST 'gleichzeitige Ein- und Ausfahrt aendert nichts'
""" + pulse("B1_Einfahrt", 5) + """  p.B1_Einfahrt := TRUE; p.B2_Ausfahrt := TRUE; p();
  ASSERT_EQ(p.Belegt, 5);
END_TEST
"""),
]
