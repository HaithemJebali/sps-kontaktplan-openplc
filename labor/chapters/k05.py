from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k05_selbsthaltung", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0", doc="Taster EIN (Schließer)"),
            V("S0_Aus", loc="%IX0.1", doc="Taster AUS (Öffner): TRUE = nicht betätigt"),
            V("K1_Motor", loc="%QX0.0", doc="Motor, AUS-dominant"),
            V("K2_Motor", loc="%QX0.1", doc="Motor, EIN-dominant"),
        ], [
            RUNG("Selbsthaltung, AUS dominiert", PAR(NO("S1_Ein"), NO("K1_Motor")), NO("S0_Aus"), OUT("K1_Motor"), fig="k05_aus_dominant"),
            RUNG("Selbsthaltung, EIN dominiert", PAR(NO("S1_Ein"), [NO("K2_Motor"), NO("S0_Aus")]), OUT("K2_Motor"), fig="k05_ein_dominant"),
        ])
    ], tests=T + """
TEST 'Ein und Halten'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p(); p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor); ASSERT_FALSE(p.K2_Motor);
END_TEST
TEST 'Beide Taster gedrueckt: Vorrang'
  p.S1_Ein := TRUE; p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.K1_Motor);
  ASSERT_TRUE(p.K2_Motor);
END_TEST
TEST 'Drahtbruch am Aus-Taster: kein Anlauf bei AUS-dominant'
  p.S0_Aus := FALSE; p.S1_Ein := TRUE; p(); ASSERT_FALSE(p.K1_Motor);
END_TEST
"""),
    PROJECT("k05_setreset", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0"), V("S0_Aus", loc="%IX0.1", doc="Öffner: TRUE = nicht betätigt"),
            V("K1_Motor", loc="%QX0.0", doc="Setzen vor Rücksetzen: AUS dominiert"),
            V("K2_Motor", loc="%QX0.1", doc="Rücksetzen vor Setzen: EIN dominiert"),
        ], [
            RUNG("K1 setzen", NO("S1_Ein"), SET("K1_Motor"), fig="k05_setreset"),
            RUNG("K1 rücksetzen", NC("S0_Aus"), RES("K1_Motor"), fig="k05_setreset"),
            RUNG("K2 rücksetzen", NC("S0_Aus"), RES("K2_Motor"), fig="k05_setreset_umgekehrt"),
            RUNG("K2 setzen", NO("S1_Ein"), SET("K2_Motor"), fig="k05_setreset_umgekehrt"),
        ])
    ], tests=T + """
TEST 'Setzen und Ruecksetzen'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p(); p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor); ASSERT_FALSE(p.K2_Motor);
END_TEST
TEST 'Die Reihenfolge entscheidet den Vorrang'
  p.S1_Ein := TRUE; p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
END_TEST
"""),
    PROJECT("k05_srrs", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0"), V("S0_Aus", loc="%IX0.1", doc="Öffner: TRUE = nicht betätigt"),
            V("Aus_betaetigt", doc="Merker: AUS gedrückt oder Draht gebrochen"),
            V("K1_Motor", loc="%QX0.0"), V("K2_Motor", loc="%QX0.1"),
            V("RS_Motor", "RS"), V("SR_Motor", "SR"),
        ], [
            RUNG("Aus-Anforderung als Merker", NC("S0_Aus"), OUT("Aus_betaetigt"), fig="k05_rs"),
            RUNG("RS: Rücksetzen dominiert", NO("S1_Ein"), BLK("RS", "RS_Motor", R1="Aus_betaetigt"), OUT("K1_Motor"), fig="k05_rs"),
            RUNG("SR: Setzen dominiert", NO("S1_Ein"), BLK("SR", "SR_Motor", R="Aus_betaetigt"), OUT("K2_Motor"), fig="k05_sr"),
        ])
    ], tests=T + """
TEST 'RS und SR'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p(); p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor); ASSERT_FALSE(p.K2_Motor);
  p.S1_Ein := TRUE; p();
  ASSERT_FALSE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
END_TEST
"""),
    PROJECT("k05_pumpe", [
        PROGRAM("main", [
            V("B1_Min", loc="%IX0.0", doc="Schwimmer unten: TRUE = Wasser über Minimum"),
            V("B2_Max", loc="%IX0.1", doc="Schwimmer oben: TRUE = Wasser über Maximum"),
            V("F1_Motorschutz_ok", loc="%IX0.2", doc="Öffner: TRUE = in Ordnung"),
            V("K1_Pumpe", loc="%QX0.0"),
            V("Leer", doc="Merker: unter Minimum oder Störung"),
            V("Pumpen", "RS", doc="Speicher: Pumpen angefordert"),
        ], [
            RUNG("Abschaltbedingung", PAR(NC("B1_Min"), NC("F1_Motorschutz_ok")), OUT("Leer"), fig="k05_pumpe"),
            RUNG("Ein bei Maximum, aus bei Minimum", NO("B2_Max"), BLK("RS", "Pumpen", R1="Leer"), OUT("K1_Pumpe"), fig="k05_pumpe"),
        ])
    ], tests=T + """
TEST 'Zweipunktverhalten'
  p.F1_Motorschutz_ok := TRUE;
  p.B1_Min := TRUE; p.B2_Max := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B2_Max := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B1_Min := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B1_Min := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Motorschutz stoppt'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Drahtbruch Minimum-Schwimmer: Pumpe bleibt aus'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := FALSE; p.B2_Max := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
"""),
    PROJECT("k05_garagentor", [
        PROGRAM("main", [
            V("S1_Auf", loc="%IX0.0"), V("S2_Zu", loc="%IX0.1"),
            V("S0_Halt", loc="%IX0.5", doc="Taster HALT, Öffner: TRUE = nicht betätigt"),
            V("B1_Oben_frei", loc="%IX0.2"), V("B2_Unten_frei", loc="%IX0.3"), V("B3_LS_frei", loc="%IX0.4"),
            V("K1_Auf", loc="%QX0.0"), V("K2_Zu", loc="%QX0.1"),
        ], [
            RUNG("AUF mit Selbsthaltung", PAR(NO("S1_Auf"), NO("K1_Auf")), NC("S2_Zu"), NO("S0_Halt"), NO("B1_Oben_frei"), NC("K2_Zu"), OUT("K1_Auf"), fig="k05_tor"),
            RUNG("ZU mit Selbsthaltung", PAR(NO("S2_Zu"), NO("K2_Zu")), NC("S1_Auf"), NO("S0_Halt"), NO("B2_Unten_frei"), NO("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu"), fig="k05_tor"),
        ])
    ], tests=T + """
TEST 'Tor faehrt nach Tastendruck bis zur Endlage'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p();
  ASSERT_TRUE(p.K1_Auf);
  p.B1_Oben_frei := FALSE; p(); ASSERT_FALSE(p.K1_Auf);
END_TEST
TEST 'Halt und Gegenrichtung stoppen'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S1_Auf := TRUE; p(); ASSERT_FALSE(p.K2_Zu); ASSERT_FALSE(p.K1_Auf);
  p(); ASSERT_TRUE(p.K1_Auf);
  p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S0_Halt := FALSE; p(); ASSERT_FALSE(p.K1_Auf);
  p.S0_Halt := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S0_Halt := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Lichtschranke stoppt Zufahren'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.B3_LS_frei := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
  p.B3_LS_frei := TRUE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
"""),
]
