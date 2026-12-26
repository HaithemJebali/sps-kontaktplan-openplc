from kop import *
from chapters.k12 import MELDUNG
from chapters.k10 import SKAL

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000
LEER = 13107      # 0 g (4 mA)
VOLL = 39321      # 500 g

MELD = [  # (Name, Ursache, Leuchte, Adresse)
    ("Motorschutz", "Ursache_Motorschutz", "H21_Motorschutz", "%QX0.5"),
    ("NotHalt", "Ursache_NotHalt", "H22_NotHalt", "%QX0.6"),
    ("Vorrat", "Ursache_Vorrat", "H23_Vorrat", "%QX0.7"),
    ("Fuellzeit", "Fuellzeit_um", "H24_Fuellzeit", "%QX1.0"),
    ("Keine_Flasche", "Bandzeit_um", "H25_Keine_Flasche", "%QX1.1"),
    ("Waage", "Ursache_Waage", "H26_Waage", "%QX1.2"),
]

VARS = [
    V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1", doc="Öffner: TRUE = nicht betätigt"),
    V("S5_Auto", loc="%IX0.2", doc="Wahlschalter: TRUE = Automatik, FALSE = Hand"),
    V("S3_Quittieren", loc="%IX0.3"),
    V("B1_Flasche", loc="%IX0.4", doc="Lichtschranke Füllposition: TRUE = Flasche da"),
    V("F1_Motorschutz_ok", loc="%IX0.5", doc="TRUE = in Ordnung"),
    V("K0_NotHalt_ok", loc="%IX0.6", doc="Rückmeldung Sicherheitsschaltgerät: TRUE = freigegeben"),
    V("B5_Vorrat_ok", loc="%IX0.7", doc="Vorratsbehälter: TRUE = nicht leer"),
    V("S8_Hand_Band", loc="%IX1.0", doc="Tipptaster Band (Hand)"),
    V("S9_Hand_Ventil", loc="%IX1.1", doc="Tipptaster Füllventil (Hand)"),
    V("BT1_Roh", "UINT", loc="%IW0", doc="Waage 4…20 mA = 0…1000 g"),
    V("Q1_Band", loc="%QX0.0"), V("Y1_Fuellventil", loc="%QX0.1"),
    V("H1_Betrieb", loc="%QX0.2"), V("H2_Sammelstoerung", loc="%QX0.3"), V("H3_Charge_fertig", loc="%QX0.4"),
] + [V(l, loc=a) for _, _, l, a in MELD] + [
    V("Soll_g", "REAL", init="500.0", doc="Sollgewicht"),
    V("Chargengroesse", "INT", init="12", doc="Flaschen pro Charge"),
    V("Roh_3_6mA", "UINT", init="11796", flag="constant"),
    V("Gewicht_g", "REAL"), V("Soll_erreicht"),
    V("Ursache_Motorschutz"), V("Ursache_NotHalt"), V("Ursache_Vorrat"), V("Ursache_Waage"),
] + [V("M_" + n, "Meldung") for n, *_ in MELD] + [V("Aktiv_" + n) for n, *_ in MELD] + [
    V("Stoerung", doc="Sammelstörung"),
    V("Takt"), V("Pause_um"), V("T_Hell", "TON"), V("T_Dunkel", "TON"),
    V("Init_fertig"), V("Betrieb", doc="Automatikbetrieb läuft"), V("Neue_Charge"),
    V("X0", doc="Grundstellung"), V("X1", doc="Flasche einfahren"), V("X2", doc="Füllen"),
    V("X3", doc="Abtropfen"), V("X4", doc="Flasche ausfahren"),
    V("T1"), V("T2"), V("T3"), V("T4"), V("T5"), V("T6"), V("T7"),
    V("Zaehler", "CTU"), V("Stueck", "INT"), V("Charge_voll"),
    V("Band_auto"),
    V("T_Abtropf", "TON"), V("Abtropf_um"),
    V("T_Fuell", "TON"), V("Fuellzeit_um"),
    V("T_Band", "TON"), V("Bandzeit_um"),
]

def meld_rung(i, n, u, l):
    return RUNG(f"Meldung {i}: {n.replace('_', ' ')}", NO(u),
                BLK("Meldung", "M_" + n, Quittieren="S3_Quittieren", Takt="Takt", Aktiv="Aktiv_" + n), OUT(l),
                fig="k13_meldungen" if i <= 3 else "k13_meldungen2")

RUNGS = [
    RUNG("Blinktakt: Hellphase", NC("Pause_um"), BLK("TON", "T_Hell", PT="T#500ms"), OUT("Takt")),
    RUNG("Blinktakt: Dunkelphase", NO("Takt"), BLK("TON", "T_Dunkel", PT="T#500ms"), OUT("Pause_um")),
    RUNG("Waage: Rohwert in Gramm", BLK("Skalieren", Roh="BT1_Roh", Roh_min="13107.0", Roh_max="65535.0", Wert_min="0.0", Wert_max="1000.0", OUT="Gewicht_g"), fig="k13_analog"),
    RUNG("Sollgewicht erreicht", BLK("GE", IN1="Gewicht_g", IN2="Soll_g", OUT="Soll_erreicht"), fig="k13_analog"),
    RUNG("Waage: Drahtbruch unter 3,6 mA", BLK("LT", IN1="BT1_Roh", IN2="Roh_3_6mA", OUT="Ursache_Waage"), fig="k13_analog"),
    RUNG("Ursache Motorschutz", NC("F1_Motorschutz_ok"), OUT("Ursache_Motorschutz")),
    RUNG("Ursache Not-Halt", NC("K0_NotHalt_ok"), OUT("Ursache_NotHalt")),
    RUNG("Ursache Vorrat leer", NC("B5_Vorrat_ok"), OUT("Ursache_Vorrat")),
] + [meld_rung(i + 1, n, u, l) for i, (n, u, l, _) in enumerate(MELD)] + [
    RUNG("Sammelstörung", PAR(*[NO("Aktiv_" + n) for n, *_ in MELD]), PAR(OUT("Stoerung"), OUT("H2_Sammelstoerung")), fig="k13_sammel"),
    RUNG("Erstzyklus und Handbetrieb: Grundstellung", PAR(NC("Init_fertig"), NC("S5_Auto")),
         PAR(SET("X0"), RES("X1"), RES("X2"), RES("X3"), RES("X4"), SET("Init_fertig")), fig="k13_betrieb"),
    RUNG("Betrieb ein: Start in Automatik ohne Störung", PC("S1_Start"), NO("S5_Auto"), NO("S0_Stopp"), NC("Stoerung"), SET("Betrieb"), fig="k13_betrieb"),
    RUNG("Betrieb aus: Stopp, Störung oder Hand", PAR(NC("S0_Stopp"), NO("Stoerung"), NC("S5_Auto")), RES("Betrieb"), fig="k13_betrieb"),
    RUNG("Start in Grundstellung beginnt eine neue Charge", NO("X0"), PC("S1_Start"), OUT("Neue_Charge"), fig="k13_betrieb"),
    RUNG("T1: Betrieb", NO("X0"), NO("Betrieb"), OUT("T1"), fig="k13_transitionen"),
    RUNG("T2: Flasche an Füllposition", NO("X1"), NO("B1_Flasche"), NO("Betrieb"), OUT("T2"), fig="k13_transitionen"),
    RUNG("T3: Sollgewicht erreicht", NO("X2"), NO("Soll_erreicht"), NO("Betrieb"), OUT("T3"), fig="k13_transitionen"),
    RUNG("T4: Abtropfzeit abgelaufen", NO("X3"), NO("Abtropf_um"), NO("Betrieb"), OUT("T4"), fig="k13_transitionen"),
    RUNG("T5: Flasche hat Füllposition verlassen", NO("X4"), NC("B1_Flasche"), NO("Betrieb"), OUT("T5"), fig="k13_transitionen"),
    RUNG("Flaschen zählen", NO("T5"), BLK("CTU", "Zaehler", R="Neue_Charge", PV="Chargengroesse", CV="Stueck"), OUT("Charge_voll"), fig="k13_zaehler"),
    RUNG("T6: nächste Flasche", NO("T5"), NC("Charge_voll"), OUT("T6"), fig="k13_zaehler"),
    RUNG("T7: Charge fertig", NO("T5"), NO("Charge_voll"), OUT("T7"), fig="k13_zaehler"),
    RUNG("Schritt 1", NO("T1"), PAR(SET("X1"), RES("X0")), fig="k13_schritte"),
    RUNG("Schritt 2", NO("T2"), PAR(SET("X2"), RES("X1")), fig="k13_schritte"),
    RUNG("Schritt 3", NO("T3"), PAR(SET("X3"), RES("X2")), fig="k13_schritte"),
    RUNG("Schritt 4", NO("T4"), PAR(SET("X4"), RES("X3")), fig="k13_schritte"),
    RUNG("zurück zu Schritt 1", NO("T6"), PAR(SET("X1"), RES("X4")), fig="k13_schritte"),
    RUNG("Charge fertig: Grundstellung, Betrieb aus", NO("T7"), PAR(SET("X0"), RES("X4"), RES("Betrieb")), fig="k13_schritte"),
    RUNG("Band im Automatikbetrieb", PAR(NO("X1"), NO("X4")), NO("Betrieb"), OUT("Band_auto"), fig="k13_aktionen"),
    RUNG("Band: Automatik oder Tippen in Hand", PAR(NO("Band_auto"), [NC("S5_Auto"), NO("S8_Hand_Band"), NC("Stoerung")]), OUT("Q1_Band"), fig="k13_aktionen"),
    RUNG("Füllventil: Schritt 2 oder Tippen in Hand, nur mit Flasche",
         PAR([NO("X2"), NO("Betrieb")], [NC("S5_Auto"), NO("S9_Hand_Ventil"), NO("B1_Flasche"), NC("Stoerung")]), OUT("Y1_Fuellventil"), fig="k13_aktionen"),
    RUNG("Abtropfzeit", NO("X3"), BLK("TON", "T_Abtropf", PT="T#1s"), OUT("Abtropf_um"), fig="k13_zeiten"),
    RUNG("Überwachung Füllzeit", NO("X2"), NO("Betrieb"), BLK("TON", "T_Fuell", PT="T#10s"), OUT("Fuellzeit_um"), fig="k13_zeiten"),
    RUNG("Überwachung Band: keine Flasche", NO("X1"), NO("Betrieb"), BLK("TON", "T_Band", PT="T#20s"), OUT("Bandzeit_um"), fig="k13_zeiten"),
    RUNG("Anzeige Betrieb", NO("Betrieb"), OUT("H1_Betrieb"), fig="k13_anzeigen"),
    RUNG("Anzeige Charge fertig", NO("X0"), NO("Charge_voll"), OUT("H3_Charge_fertig"), fig="k13_anzeigen"),
]

OK = f"  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := {LEER}; p();\n"
START = "  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();\n"

def flasche():
    """Eine Flasche: einfahren, füllen, abtropfen, ausfahren."""
    return f"""  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME({3000*MS}); p.BT1_Roh := {VOLL}; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME({1000*MS}); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := {LEER}; p();
"""

TESTS = T + f"""
TEST 'Eine Charge mit drei Flaschen'
  p.Chargengroesse := 3;
{OK}  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H2_Sammelstoerung);
{START}  ASSERT_TRUE(p.H1_Betrieb);
{flasche()}  ASSERT_EQ(p.Stueck, 1);
{flasche()}  ASSERT_EQ(p.Stueck, 2);
{flasche()}  ASSERT_EQ(p.Stueck, 3);
  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H1_Betrieb); ASSERT_TRUE(p.H3_Charge_fertig);
{START}  ASSERT_EQ(p.Stueck, 0); ASSERT_TRUE(p.X1); ASSERT_FALSE(p.H3_Charge_fertig); ASSERT_TRUE(p.Q1_Band);
END_TEST
TEST 'Stopp beim Fuellen schliesst das Ventil, Start setzt fort'
{OK}{START}  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.Y1_Fuellventil);
  p.S0_Stopp := FALSE; p(); p.S0_Stopp := TRUE; p();
  ASSERT_FALSE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.H1_Betrieb);
  ADVANCE_TIME({30000*MS}); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
{START}  ASSERT_TRUE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Fuellzeit ueberschritten: Stoerung, Quittieren, weiter'
{OK}{START}  p.B1_Flasche := TRUE; p();
  ADVANCE_TIME({9900*MS}); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  ADVANCE_TIME({100*MS}); p(); p();
  ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_TRUE(p.Aktiv_Fuellzeit); ASSERT_FALSE(p.Y1_Fuellventil); ASSERT_FALSE(p.H1_Betrieb);
{START}  ASSERT_FALSE(p.Y1_Fuellventil);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p(); ASSERT_FALSE(p.H2_Sammelstoerung);
{START}  ASSERT_TRUE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Keine Flasche nach 20 s'
{OK}{START}  ADVANCE_TIME({19000*MS}); p(); ASSERT_TRUE(p.Q1_Band);
  ADVANCE_TIME({1000*MS}); p(); p();
  ASSERT_TRUE(p.Aktiv_Keine_Flasche); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.X1);
END_TEST
TEST 'Drahtbruch der Waage verhindert den Start'
{OK}  p.BT1_Roh := 0; p(); p();
  ASSERT_TRUE(p.Aktiv_Waage); ASSERT_TRUE(p.H2_Sammelstoerung);
{START}  ASSERT_FALSE(p.H1_Betrieb); ASSERT_TRUE(p.X0);
END_TEST
TEST 'Motorschutz loest im Betrieb aus'
{OK}{START}  ASSERT_TRUE(p.Q1_Band);
  p.F1_Motorschutz_ok := FALSE; p(); p();
  ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_TRUE(p.X1);
END_TEST
TEST 'Handbetrieb: Tippen, Ventil nur mit Flasche, Stoerung sperrt'
{OK}{START}  p.S5_Auto := FALSE; p();
  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.X1); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H1_Betrieb);
  p.S8_Hand_Band := TRUE; p(); ASSERT_TRUE(p.Q1_Band);
  p.S8_Hand_Band := FALSE; p(); ASSERT_FALSE(p.Q1_Band);
  p.S9_Hand_Ventil := TRUE; p(); ASSERT_FALSE(p.Y1_Fuellventil);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.Y1_Fuellventil);
  p.B5_Vorrat_ok := FALSE; p(); p(); ASSERT_FALSE(p.Y1_Fuellventil);
END_TEST
"""

PROJECTS = [
    PROJECT("k13_abfuellstation", [MELDUNG, SKAL, PROGRAM("main", VARS, RUNGS)], tests=TESTS),
]
