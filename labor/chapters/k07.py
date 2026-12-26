from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000  # ns

PROJECTS = [
    PROJECT("k07_zeiten", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0"), V("S2", loc="%IX0.1"), V("S3", loc="%IX0.2"),
            V("Q_TON", loc="%QX0.0"), V("Q_TOF", loc="%QX0.1"), V("Q_TP", loc="%QX0.2"),
            V("T_Ein", "TON"), V("T_Aus", "TOF"), V("T_Impuls", "TP"),
            V("ET_Ein", "TIME", doc="abgelaufene Zeit"),
        ], [
            RUNG("TON: Einschaltverzögerung", NO("S1"), BLK("TON", "T_Ein", PT="T#3s", ET="ET_Ein"), OUT("Q_TON"), fig="k07_ton"),
            RUNG("TOF: Ausschaltverzögerung", NO("S2"), BLK("TOF", "T_Aus", PT="T#3s"), OUT("Q_TOF"), fig="k07_tof"),
            RUNG("TP: Impuls fester Länge", NO("S3"), BLK("TP", "T_Impuls", PT="T#3s"), OUT("Q_TP"), fig="k07_tp"),
        ])
    ], tests=T + f"""
TEST 'TON'
  p.S1 := TRUE; p(); ASSERT_FALSE(p.Q_TON);
  ADVANCE_TIME({2900*MS}); p(); ASSERT_FALSE(p.Q_TON);
  ADVANCE_TIME({100*MS}); p(); ASSERT_TRUE(p.Q_TON); ASSERT_EQ(p.ET_Ein, T#3s);
  p.S1 := FALSE; p(); ASSERT_FALSE(p.Q_TON);
END_TEST
TEST 'TON beginnt neu, wenn IN zu frueh abfaellt'
  p.S1 := TRUE; p(); ADVANCE_TIME({2000*MS}); p();
  p.S1 := FALSE; p(); p.S1 := TRUE; p();
  ADVANCE_TIME({2000*MS}); p(); ASSERT_FALSE(p.Q_TON);
  ADVANCE_TIME({1000*MS}); p(); ASSERT_TRUE(p.Q_TON);
END_TEST
TEST 'TOF'
  p.S2 := TRUE; p(); ASSERT_TRUE(p.Q_TOF);
  p.S2 := FALSE; p(); ASSERT_TRUE(p.Q_TOF);
  ADVANCE_TIME({2900*MS}); p(); ASSERT_TRUE(p.Q_TOF);
  ADVANCE_TIME({100*MS}); p(); ASSERT_FALSE(p.Q_TOF);
END_TEST
TEST 'TP laeuft durch und ist nicht nachtriggerbar'
  p.S3 := TRUE; p(); ASSERT_TRUE(p.Q_TP);
  p.S3 := FALSE; p(); ASSERT_TRUE(p.Q_TP);
  ADVANCE_TIME({2000*MS}); p.S3 := TRUE; p(); p.S3 := FALSE; p();
  ADVANCE_TIME({1000*MS}); p(); ASSERT_FALSE(p.Q_TP);
END_TEST
"""),
    PROJECT("k07_treppenhaus", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0", doc="Taster im Treppenhaus"),
            V("H1_Licht", loc="%QX0.0"),
            V("Nachlauf", "TOF", doc="Ausschaltverzögerung Licht"),
            V("Leuchtdauer", "TIME", init="T#2m", doc="einstellbar"),
        ], [
            RUNG("Licht mit Nachlauf, nachtriggerbar", NO("S1_Taster"), BLK("TOF", "Nachlauf", PT="Leuchtdauer"), OUT("H1_Licht"), fig="k07_treppenhaus"),
        ])
    ], tests=T + f"""
TEST 'Licht geht nach Leuchtdauer aus, Tastendruck verlaengert'
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME({100000*MS}); p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME({100000*MS}); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME({20000*MS}); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
"""),
    PROJECT("k07_blinker", [
        PROGRAM("main", [
            V("H2_Stoerung", loc="%QX0.0", doc="blinkt"), V("S1", loc="%IX0.0", doc="Störung steht an"),
            V("Takt", doc="Blinktakt 1 Hz"), V("Pause_um", doc="Ende der Dunkelphase"),
            V("T_Hell", "TON"), V("T_Dunkel", "TON"),
        ], [
            RUNG("Hellphase", NC("Pause_um"), BLK("TON", "T_Hell", PT="T#500ms"), OUT("Takt"), fig="k07_blinker"),
            RUNG("Dunkelphase", NO("Takt"), BLK("TON", "T_Dunkel", PT="T#500ms"), OUT("Pause_um"), fig="k07_blinker"),
            RUNG("Leuchte blinkt bei Störung", NO("S1"), NC("Takt"), OUT("H2_Stoerung"), fig="k07_blinker"),
        ])
    ], tests=T + f"""
TEST 'Takt: 500 ms aus, 500 ms an'
VAR n : INT; wechsel : INT; alt : BOOL; END_VAR
  p.S1 := TRUE;
""" + '  p(); ADVANCE_TIME(20000000);\n  IF p.Takt <> alt THEN wechsel := wechsel + 1; END_IF; alt := p.Takt; IF p.Takt THEN n := n + 1; END_IF;\n'*200 + """  (* 4 s: vier Perioden, acht Wechsel *)
  ASSERT_GE(wechsel, 7); ASSERT_LE(wechsel, 8);
  ASSERT_GE(n, 80); ASSERT_LE(n, 110);
END_TEST
"""),
    PROJECT("k07_laufzeit", [
        PROGRAM("main", [
            V("K1_Band", loc="%QX0.0", doc="Förderband läuft"),
            V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1", doc="Öffner: TRUE = nicht betätigt"),
            V("B1_Flasche", loc="%IX0.2", doc="Lichtschranke Füllposition: TRUE = Flasche da"),
            V("S3_Quittieren", loc="%IX0.3"),
            V("H2_Stoerung", loc="%QX0.1", doc="Störung Laufzeit"),
            V("Laufzeit", "TON", doc="Überwachung Band"),
            V("Laufzeit_um"),
        ], [
            RUNG("Band mit Selbsthaltung, stoppt an der Füllposition",
                 PAR(NO("S1_Start"), NO("K1_Band")), NO("S0_Stopp"), NC("B1_Flasche"), NC("H2_Stoerung"), OUT("K1_Band"), fig="k07_laufzeit"),
            RUNG("Überwachung: Flasche muss in 10 s kommen", NO("K1_Band"), BLK("TON", "Laufzeit", PT="T#10s"), OUT("Laufzeit_um"), fig="k07_laufzeit"),
            RUNG("Störung speichern", NO("Laufzeit_um"), SET("H2_Stoerung"), fig="k07_laufzeit"),
            RUNG("Quittieren", PC("S3_Quittieren"), RES("H2_Stoerung"), fig="k07_laufzeit"),
        ])
    ], tests=T + f"""
TEST 'Flasche kommt rechtzeitig'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ADVANCE_TIME({8000*MS}); p(); ASSERT_TRUE(p.K1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME({5000*MS}); p(); p(); ASSERT_FALSE(p.H2_Stoerung);
END_TEST
TEST 'Flasche bleibt aus: Stoerung, Band steht'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ADVANCE_TIME({10000*MS}); p(); p();
  ASSERT_TRUE(p.H2_Stoerung); ASSERT_FALSE(p.K1_Band);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H2_Stoerung); ASSERT_FALSE(p.K1_Band);
END_TEST
"""),
    PROJECT("k07_umschaltpause", [
        PROGRAM("main", [
            V("S1_Auf", loc="%IX0.0"), V("S2_Zu", loc="%IX0.1"), V("S0_Halt", loc="%IX0.5"),
            V("B1_Oben_frei", loc="%IX0.2"), V("B2_Unten_frei", loc="%IX0.3"), V("B3_LS_frei", loc="%IX0.4"),
            V("K1_Auf", loc="%QX0.0"), V("K2_Zu", loc="%QX0.1"),
            V("Pause", "TON", doc="Motor steht seit 500 ms"), V("Pause_um"),
        ], [
            RUNG("Motor steht seit mindestens 500 ms", NC("K1_Auf"), NC("K2_Zu"), BLK("TON", "Pause", PT="T#500ms"), OUT("Pause_um"), fig="k07_umschaltpause"),
            RUNG("AUF", PAR([NO("S1_Auf"), NO("Pause_um")], NO("K1_Auf")), NC("S2_Zu"), NO("S0_Halt"), NO("B1_Oben_frei"), NC("K2_Zu"), OUT("K1_Auf"), fig="k07_umschaltpause"),
            RUNG("ZU", PAR([NO("S2_Zu"), NO("Pause_um")], NO("K2_Zu")), NC("S1_Auf"), NO("S0_Halt"), NO("B2_Unten_frei"), NO("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu"), fig="k07_umschaltpause"),
        ])
    ], tests=T + f"""
TEST 'Richtungswechsel erst nach Pause'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p(); ADVANCE_TIME({600*MS}); p();
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S1_Auf := TRUE; p(); ASSERT_FALSE(p.K2_Zu);
  p(); ASSERT_FALSE(p.K1_Auf);
  ADVANCE_TIME({300*MS}); p(); ASSERT_FALSE(p.K1_Auf);
  ADVANCE_TIME({200*MS}); p(); p(); ASSERT_TRUE(p.K1_Auf);
END_TEST
"""),
]
