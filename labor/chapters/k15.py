from kop import *
T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
PROJECTS = [
    PROJECT("k15_modbus", [
        PROGRAM("main", [
            V("Cmd_Start", loc="%MX0.0", doc="Befehl Start, schreibt der Modbus-Client (Coil)"),
            V("Cmd_Stopp", loc="%MX0.1", doc="Befehl Stopp, schreibt der Modbus-Client (Coil)"),
            V("Q1_Band", loc="%QX0.0", doc="Band läuft, liest der Modbus-Client (Coil)"),
            V("Stueck", "INT", loc="%QW0", doc="Zählerstand, Holding Register"),
            V("Zaehler", "CTU"),
        ], [
            RUNG("Band mit Selbsthaltung, Befehle über Modbus", PAR(NO("Cmd_Start"), NO("Q1_Band")), NC("Cmd_Stopp"), OUT("Q1_Band"), fig="k15_band"),
            RUNG("Starts zählen", NO("Cmd_Start"), BLK("CTU", "Zaehler", R="Cmd_Stopp", PV="32767", CV="Stueck"), fig="k15_band"),
        ])
    ], tests=T + """
TEST 'Start und Stopp ueber Merker'
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_TRUE(p.Q1_Band); ASSERT_EQ(p.Stueck, 1);
  p.Cmd_Stopp := TRUE; p(); ASSERT_FALSE(p.Q1_Band); ASSERT_EQ(p.Stueck, 0);
END_TEST
"""),
]
