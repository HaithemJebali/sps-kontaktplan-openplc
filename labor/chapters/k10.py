from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000

MOTOR = FB("Motor", [
    V("Ein", cls="input", doc="Startbefehl (Flanke oder Dauersignal)"),
    V("Aus_ok", cls="input", doc="Stopp nicht betätigt (Öffner)"),
    V("Freigabe", cls="input", doc="Motor darf laufen"),
    V("Rueckmeldung", cls="input", doc="Hilfskontakt des Schützes"),
    V("Quittieren", cls="input"),
    V("Ueberwachung", "TIME", cls="input", init="T#1s", doc="Zeit bis zur Rückmeldung"),
    V("Befehl", cls="output", doc="Ansteuerung Schütz"),
    V("Stoerung", cls="output", doc="Rückmeldung fehlt"),
    V("T_RM", "TON"), V("RM_fehlt"),
], [
    RUNG("Selbsthaltung, AUS-dominant, bei Störung aus",
         PAR(NO("Ein"), NO("Befehl")), NO("Aus_ok"), NO("Freigabe"), NC("Stoerung"), OUT("Befehl"), fig="k10_fb_motor"),
    RUNG("Rückmeldung überwachen", NO("Befehl"), NC("Rueckmeldung"), BLK("TON", "T_RM", PT="Ueberwachung"), OUT("RM_fehlt"), fig="k10_fb_motor"),
    RUNG("Störung speichern", NO("RM_fehlt"), SET("Stoerung"), fig="k10_fb_motor"),
    RUNG("Quittieren", PC("Quittieren"), RES("Stoerung"), fig="k10_fb_motor"),
], doc="Motor mit Selbsthaltung und Rückmeldeüberwachung")

SKAL = FUN("Skalieren", "REAL", [
    V("Roh", "UINT", cls="input"), V("Roh_min", "REAL", cls="input"), V("Roh_max", "REAL", cls="input"),
    V("Wert_min", "REAL", cls="input"), V("Wert_max", "REAL", cls="input"),
], st="  Skalieren := (TO_REAL(Roh) - Roh_min) / (Roh_max - Roh_min) * (Wert_max - Wert_min) + Wert_min;",
   doc="Lineare Skalierung eines Rohwerts")

PROJECTS = [
    PROJECT("k10_bausteine", [
        MOTOR, SKAL,
        PROGRAM("main", [
            V("S1_Start_Band", loc="%IX0.0"), V("S2_Start_Ruehrer", loc="%IX0.1"),
            V("S0_Stopp", loc="%IX0.2", doc="Öffner"), V("S3_Quittieren", loc="%IX0.3"),
            V("K1_RM", loc="%IX0.4", doc="Rückmeldung Schütz Band"), V("K2_RM", loc="%IX0.5", doc="Rückmeldung Schütz Rührer"),
            V("K1_Band", loc="%QX0.0"), V("K2_Ruehrer", loc="%QX0.1"),
            V("H1_Stoerung_Band", loc="%QX0.2"), V("H2_Stoerung_Ruehrer", loc="%QX0.3"),
            V("M1", "Motor", doc="Instanz Band"), V("M2", "Motor", doc="Instanz Rührer"),
            V("LT1_Roh", "UINT", loc="%IW0"), V("Gewicht_g", "REAL"),
        ], [
            RUNG("Förderband", NO("S1_Start_Band"),
                 BLK("Motor", "M1", Aus_ok="S0_Stopp", Freigabe="TRUE", Rueckmeldung="K1_RM", Quittieren="S3_Quittieren", Stoerung="H1_Stoerung_Band"),
                 OUT("K1_Band"), fig="k10_aufruf"),
            RUNG("Rührwerk, längere Anlaufzeit", NO("S2_Start_Ruehrer"),
                 BLK("Motor", "M2", Aus_ok="S0_Stopp", Freigabe="K1_Band", Rueckmeldung="K2_RM", Quittieren="S3_Quittieren", Ueberwachung="T#3s", Stoerung="H2_Stoerung_Ruehrer"),
                 OUT("K2_Ruehrer"), fig="k10_aufruf"),
            RUNG("Gewicht skalieren", BLK("Skalieren", Roh="LT1_Roh", Roh_min="13107.0", Roh_max="65535.0", Wert_min="0.0", Wert_max="1000.0", OUT="Gewicht_g"), fig="k10_fun"),
        ]),
    ], tests=T + f"""
TEST 'Band startet und haelt'
  p.S0_Stopp := TRUE; p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p.K1_RM := TRUE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_FALSE(p.H1_Stoerung_Band);
  ADVANCE_TIME({5000*MS}); p(); ASSERT_TRUE(p.K1_Band);
  p.S0_Stopp := FALSE; p(); ASSERT_FALSE(p.K1_Band);
END_TEST
TEST 'Fehlende Rueckmeldung: Stoerung nach 1 s'
  p.S0_Stopp := TRUE; p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE;
  ADVANCE_TIME({900*MS}); p(); ASSERT_TRUE(p.K1_Band); ASSERT_FALSE(p.H1_Stoerung_Band);
  ADVANCE_TIME({100*MS}); p(); p();
  ASSERT_TRUE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Zwei Instanzen sind unabhaengig; Ruehrer nur bei laufendem Band'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_FALSE(p.K2_Ruehrer);
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer);
END_TEST
TEST 'Ruehrer hat 3 s Ueberwachungszeit'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE;
  ADVANCE_TIME({2000*MS}); p(); ASSERT_FALSE(p.H2_Stoerung_Ruehrer);
  ADVANCE_TIME({1000*MS}); p(); p(); ASSERT_TRUE(p.H2_Stoerung_Ruehrer);
  ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Funktion Skalieren'
  p.LT1_Roh := 39321; p(); ASSERT_NEAR(p.Gewicht_g, 500.0, 0.1);
END_TEST
"""),
]
