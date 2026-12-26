from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000

VARS = [
    V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1", doc="Öffner: TRUE = nicht betätigt"),
    V("S5_Auto", loc="%IX0.2", doc="Wahlschalter: TRUE = Automatik, FALSE = Hand"),
    V("S6_Einzelschritt", loc="%IX0.3", doc="Wahlschalter: TRUE = Einzelschritt"),
    V("S7_Weiter", loc="%IX0.4", doc="Taster: nächster Schritt"),
    V("B1_Leer", loc="%IX0.5", doc="TRUE = Behälter leer"),
    V("B2_Mitte", loc="%IX0.6", doc="TRUE = Füllstand Mitte erreicht"),
    V("B3_Voll", loc="%IX0.7", doc="TRUE = Behälter voll"),
    V("S8_Hand_Ablass", loc="%IX1.0", doc="Tipptaster Ablassventil (Hand)"),
    V("Y1_Ventil_A", loc="%QX0.0"), V("Y2_Ventil_B", loc="%QX0.1"),
    V("M1_Ruehrer", loc="%QX0.2"), V("Y3_Ablass", loc="%QX0.3"), V("H1_Grundstellung", loc="%QX0.4"),
    V("X0", doc="Schritt 0: Grundstellung"), V("X1", doc="Schritt 1: Komponente A füllen"),
    V("X2", doc="Schritt 2: Komponente B füllen"), V("X3", doc="Schritt 3: Rühren"),
    V("X4", doc="Schritt 4: Entleeren"),
    V("T1"), V("T2"), V("T3"), V("T4"), V("T5"),
    V("Weiter_frei", doc="Transitionen dürfen schalten"),
    V("Lauf_ok", doc="Aktionen dürfen wirken"),
    V("Init_fertig", doc="Erstzyklus erledigt"),
    V("Ruehrzeit", "TON"), V("Ruehrzeit_um"),
]

def rungs():
    return [
        RUNG("Erstzyklus und Handbetrieb: Grundstellung", PAR(NC("Init_fertig"), NC("S5_Auto")),
             PAR(SET("X0"), RES("X1"), RES("X2"), RES("X3"), RES("X4"), SET("Init_fertig")), fig="k11_init"),
        RUNG("Freigabe der Transitionen: Automatik oder Einzelschritt",
             NO("S5_Auto"), NO("S0_Stopp"), PAR(NC("S6_Einzelschritt"), PC("S7_Weiter")), OUT("Weiter_frei"), fig="k11_betriebsart"),
        RUNG("Aktionen nur ohne Stopp", NO("S5_Auto"), NO("S0_Stopp"), OUT("Lauf_ok"), fig="k11_betriebsart"),
        RUNG("T1: Start und Behälter leer", NO("X0"), NO("S1_Start"), NO("B1_Leer"), NO("Weiter_frei"), OUT("T1"), fig="k11_transitionen"),
        RUNG("T2: Mitte erreicht", NO("X1"), NO("B2_Mitte"), NO("Weiter_frei"), OUT("T2"), fig="k11_transitionen"),
        RUNG("T3: voll", NO("X2"), NO("B3_Voll"), NO("Weiter_frei"), OUT("T3"), fig="k11_transitionen"),
        RUNG("T4: Rührzeit abgelaufen", NO("X3"), NO("Ruehrzeit_um"), NO("Weiter_frei"), OUT("T4"), fig="k11_transitionen"),
        RUNG("T5: leer", NO("X4"), NO("B1_Leer"), NO("Weiter_frei"), OUT("T5"), fig="k11_transitionen"),
        RUNG("Schritt 1", NO("T1"), PAR(SET("X1"), RES("X0")), fig="k11_schritte"),
        RUNG("Schritt 2", NO("T2"), PAR(SET("X2"), RES("X1")), fig="k11_schritte"),
        RUNG("Schritt 3", NO("T3"), PAR(SET("X3"), RES("X2")), fig="k11_schritte"),
        RUNG("Schritt 4", NO("T4"), PAR(SET("X4"), RES("X3")), fig="k11_schritte"),
        RUNG("zurück zu Schritt 0", NO("T5"), PAR(SET("X0"), RES("X4")), fig="k11_schritte"),
        RUNG("Aktion Schritt 1", NO("X1"), NO("Lauf_ok"), OUT("Y1_Ventil_A"), fig="k11_aktionen"),
        RUNG("Aktion Schritt 2", NO("X2"), NO("Lauf_ok"), OUT("Y2_Ventil_B"), fig="k11_aktionen"),
        RUNG("Aktion Schritt 3", NO("X3"), NO("Lauf_ok"), OUT("M1_Ruehrer"), fig="k11_aktionen"),
        RUNG("Rührzeit läuft im Schritt 3", NO("X3"), BLK("TON", "Ruehrzeit", PT="T#10s"), OUT("Ruehrzeit_um"), fig="k11_aktionen"),
        RUNG("Ablass: Schritt 4 oder Handbetrieb", PAR([NO("X4"), NO("Lauf_ok")], [NC("S5_Auto"), NO("S8_Hand_Ablass")]), OUT("Y3_Ablass"), fig="k11_aktionen"),
        RUNG("Anzeige Grundstellung", NO("X0"), OUT("H1_Grundstellung"), fig="k11_aktionen"),
    ]

TESTS = T + f"""
TEST 'Automatik: ein vollstaendiger Durchlauf'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  ASSERT_TRUE(p.X0); ASSERT_TRUE(p.H1_Grundstellung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ASSERT_TRUE(p.X1); ASSERT_FALSE(p.X0); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B1_Leer := FALSE; p(); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.Y2_Ventil_B);
  p.B3_Voll := TRUE; p(); ASSERT_TRUE(p.X3); ASSERT_TRUE(p.M1_Ruehrer);
  p(); ADVANCE_TIME({9000*MS}); p(); ASSERT_TRUE(p.X3);
  ADVANCE_TIME({1000*MS}); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Y3_Ablass); ASSERT_FALSE(p.M1_Ruehrer);
  p.B3_Voll := FALSE; p.B2_Mitte := FALSE; p(); ASSERT_TRUE(p.X4);
  p.B1_Leer := TRUE; p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
TEST 'Immer genau ein Schritt aktiv, auch wenn mehrere Bedingungen erfuellt sind'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p.B2_Mitte := TRUE; p.B3_Voll := TRUE; p();
  p.S1_Start := TRUE; p();
  ASSERT_TRUE(p.X1); ASSERT_FALSE(p.X2); ASSERT_FALSE(p.X0);
  p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.X1);
  p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.X2);
END_TEST
TEST 'Stopp haelt an, Weiterlauf nach Freigabe'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  ASSERT_TRUE(p.Y1_Ventil_A);
  p.S0_Stopp := FALSE; p(); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S0_Stopp := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Einzelschritt: jede Transition braucht den Weiter-Taster'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.S6_Einzelschritt := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); ASSERT_TRUE(p.X0);
  p.S7_Weiter := TRUE; p(); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S7_Weiter := FALSE; p(); p.S7_Weiter := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Handbetrieb: Kette in Grundstellung, Ablass tippen'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S5_Auto := FALSE; p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.X1); ASSERT_FALSE(p.Y1_Ventil_A);
  p.S8_Hand_Ablass := TRUE; p(); ASSERT_TRUE(p.Y3_Ablass);
  p.S8_Hand_Ablass := FALSE; p(); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
"""

PROJECTS = [PROJECT("k11_mischer", [PROGRAM("main", VARS, rungs())], tests=TESTS)]
