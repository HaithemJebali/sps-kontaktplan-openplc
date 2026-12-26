from kop import *

PROJECTS = [
    PROJECT("k01_motor", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0", doc="Taster EIN (Schließer)"),
            V("S0_Aus", loc="%IX0.1", doc="Taster AUS (Öffner, TRUE = nicht betätigt)"),
            V("K1_Motor", loc="%QX0.0", doc="Motorschütz"),
        ], [
            RUNG("Motor mit Selbsthaltung",
                 PAR(NO("S1_Ein"), NO("K1_Motor")), NO("S0_Aus"), OUT("K1_Motor"), fig="k01_selbsthaltung"),
        ])
    ], tests="""
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'EIN startet, Motor haelt sich selbst'
  p.S0_Aus := TRUE;
  p.S1_Ein := TRUE; p();
  ASSERT_TRUE(p.K1_Motor);
  p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor);
END_TEST

TEST 'AUS (Oeffner) unterbricht'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p();
  p.S1_Ein := FALSE; p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.K1_Motor);
  p.S0_Aus := TRUE; p();
  ASSERT_FALSE(p.K1_Motor);
END_TEST
""")
]
