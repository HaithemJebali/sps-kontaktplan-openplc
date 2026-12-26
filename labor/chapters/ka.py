"""Anhang A, Teil 1: Lösungen der Übungen aus Kapitel 1 bis 9 (nur was sich prüfen lässt)."""
from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000


def pulse(var, n):
    return "".join(f"  p.{var} := TRUE; p(); p.{var} := FALSE; p();\n" for _ in range(n))


PROJECTS = [
    # 1.2 Reihenfolge: ein Netzwerk liest eine Variable, die ein späteres schreibt
    PROJECT("a01_reihenfolge", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0"), V("H1", loc="%QX0.0"), V("Freigabe"),
        ], [
            RUNG("Netzwerk 1 liest Freigabe", NO("Freigabe"), OUT("H1")),
            RUNG("späteres Netzwerk setzt Freigabe", NO("S1"), OUT("Freigabe")),
        ])
    ], tests=T + """
TEST 'Reaktion erst im naechsten Zyklus'
  p.S1 := TRUE; p();
  ASSERT_TRUE(p.Freigabe); ASSERT_FALSE(p.H1);
  p(); ASSERT_TRUE(p.H1);
END_TEST
"""),
    # 1.4 Abbildung 1.2: beide Taster gleichzeitig
    PROJECT("a01_motor", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0"), V("S0_Aus", loc="%IX0.1", doc="Öffner"), V("K1_Motor", loc="%QX0.0"),
        ], [
            RUNG("Motor mit Selbsthaltung", PAR(NO("S1_Ein"), NO("K1_Motor")), NO("S0_Aus"), OUT("K1_Motor")),
        ])
    ], tests=T + """
TEST 'Ein und Aus gleichzeitig: Motor bleibt aus'
  p.S1_Ein := TRUE; p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor);
  p.S0_Aus := TRUE; p(); ASSERT_TRUE(p.K1_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor);
  p.S1_Ein := FALSE; p.S0_Aus := TRUE; p(); ASSERT_FALSE(p.K1_Motor);
END_TEST
"""),
    # 3.4 Lichtschranke mit Öffnerkontakt abgefragt
    PROJECT("a03_lichtschranke", [
        PROGRAM("main", [
            V("S2_Zu", loc="%IX0.1"), V("S1_Auf", loc="%IX0.0"),
            V("B2_Unten_frei", loc="%IX0.3"), V("B3_LS_frei", loc="%IX0.4", doc="TRUE = nicht unterbrochen"),
            V("K1_Auf", loc="%QX0.0"), V("K2_Zu", loc="%QX0.1"),
        ], [
            RUNG("ZU – falsch mit Öffnerkontakt für die Lichtschranke",
                 NO("S2_Zu"), NC("S1_Auf"), NO("B2_Unten_frei"), NC("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu")),
        ])
    ], tests=T + """
TEST 'Freie Lichtschranke: Tor faehrt nicht zu'
  p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE; p.S2_Zu := TRUE; p();
  ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Unterbrochene Lichtschranke oder Drahtbruch: Tor faehrt zu'
  p.B2_Unten_frei := TRUE; p.B3_LS_frei := FALSE; p.S2_Zu := TRUE; p();
  ASSERT_TRUE(p.K2_Zu);
END_TEST
"""),
    # 4.4 Netzwerk 3 (Pumpe) an den Anfang verschoben
    PROJECT("a04_reihenfolge", [
        PROGRAM("main", [
            V("S1_Hand_Ein", loc="%IX0.0"), V("S5_Auto", loc="%IX0.1"), V("B2_Hoch", loc="%IX0.2"),
            V("F1_Motorschutz_ok", loc="%IX0.3"), V("K1_Pumpe", loc="%QX0.0"), V("H1_Stoerung", loc="%QX0.1"),
            V("Anforderung"), V("Freigabe"),
        ], [
            RUNG("Pumpe (jetzt zuerst)", NO("Anforderung"), NO("Freigabe"), OUT("K1_Pumpe")),
            RUNG("Anforderung", PAR([NO("S5_Auto"), NO("B2_Hoch")], [NC("S5_Auto"), NO("S1_Hand_Ein")]), OUT("Anforderung")),
            RUNG("Freigabe", NO("F1_Motorschutz_ok"), OUT("Freigabe")),
            RUNG("Störmeldung", NC("F1_Motorschutz_ok"), OUT("H1_Stoerung")),
        ])
    ], tests=T + """
TEST 'Pumpe reagiert einen Zyklus spaeter'
  p.S5_Auto := TRUE; p.B2_Hoch := TRUE; p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_FALSE(p.K1_Pumpe);
  p(); ASSERT_TRUE(p.K1_Pumpe);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe); ASSERT_TRUE(p.H1_Stoerung);
  p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
"""),
    # 5.1 Zyklentabelle EIN-dominant
    PROJECT("a05_ein_dominant", [
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0"), V("S0_Aus", loc="%IX0.1", doc="Öffner"), V("K2_Motor", loc="%QX0.1"),
        ], [
            RUNG("Selbsthaltung, EIN dominiert", PAR(NO("S1_Ein"), [NO("K2_Motor"), NO("S0_Aus")]), OUT("K2_Motor")),
        ])
    ], tests=T + """
TEST 'Zyklentabelle'
  p.S0_Aus := TRUE; p(); ASSERT_FALSE(p.K2_Motor);
  p.S1_Ein := TRUE; p(); ASSERT_TRUE(p.K2_Motor);
  p.S1_Ein := FALSE; p(); ASSERT_TRUE(p.K2_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K2_Motor);
  p.S1_Ein := TRUE; p(); ASSERT_TRUE(p.K2_Motor);
  p.S1_Ein := FALSE; p(); ASSERT_FALSE(p.K2_Motor);
END_TEST
"""),
    # 5.2 Pumpe mit Setz- und Rücksetzspulen
    PROJECT("a05_pumpe_sr", [
        PROGRAM("main", [
            V("B1_Min", loc="%IX0.0"), V("B2_Max", loc="%IX0.1"), V("F1_Motorschutz_ok", loc="%IX0.2"),
            V("K1_Pumpe", loc="%QX0.0"), V("Leer"),
        ], [
            RUNG("Abschaltbedingung", PAR(NC("B1_Min"), NC("F1_Motorschutz_ok")), OUT("Leer")),
            RUNG("Ein bei Maximum", NO("B2_Max"), SET("K1_Pumpe"), fig="a05_pumpe_sr"),
            RUNG("Aus bei Minimum oder Störung – steht zuletzt", NO("Leer"), RES("K1_Pumpe"), fig="a05_pumpe_sr"),
        ])
    ], tests=T + """
TEST 'Zweipunkt mit S/R'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B2_Max := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B1_Min := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Stoerung bei Maximum: Ruecksetzen gewinnt'
  p.F1_Motorschutz_ok := FALSE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
"""),
    # 5.3 Garagentor: Richtungswechsel
    PROJECT("a05_tor_umkehr", [
        PROGRAM("main", [
            V("S1_Auf", loc="%IX0.0"), V("S2_Zu", loc="%IX0.1"), V("S0_Halt", loc="%IX0.5"),
            V("B1_Oben_frei", loc="%IX0.2"), V("B2_Unten_frei", loc="%IX0.3"), V("B3_LS_frei", loc="%IX0.4"),
            V("K1_Auf", loc="%QX0.0"), V("K2_Zu", loc="%QX0.1"),
        ], [
            RUNG("AUF wie in Kapitel 5", PAR(NO("S1_Auf"), NO("K1_Auf")), NC("S2_Zu"), NO("S0_Halt"), NO("B1_Oben_frei"), NC("K2_Zu"), OUT("K1_Auf")),
            RUNG("ZU wie in Kapitel 5", PAR(NO("S2_Zu"), NO("K2_Zu")), NC("S1_Auf"), NO("S0_Halt"), NO("B2_Unten_frei"), NO("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu")),
        ])
    ], tests=T + """
TEST 'Das Programm aus Kapitel 5 kehrt im selben Zyklus um'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S2_Zu := TRUE; p(); ASSERT_FALSE(p.K1_Auf); ASSERT_TRUE(p.K2_Zu);
END_TEST
"""),
    PROJECT("a05_tor_halt", [
        PROGRAM("main", [
            V("S1_Auf", loc="%IX0.0"), V("S2_Zu", loc="%IX0.1"), V("S0_Halt", loc="%IX0.5"),
            V("B1_Oben_frei", loc="%IX0.2"), V("B2_Unten_frei", loc="%IX0.3"), V("B3_LS_frei", loc="%IX0.4"),
            V("K1_Auf", loc="%QX0.0"), V("K2_Zu", loc="%QX0.1"),
            V("Tor_stand", doc="im vorigen Zyklus lief kein Motor"),
        ], [
            RUNG("AUF: Start nur aus dem Stillstand", PAR([PC("S1_Auf"), NO("Tor_stand")], NO("K1_Auf")), NC("S2_Zu"), NO("S0_Halt"), NO("B1_Oben_frei"), NC("K2_Zu"), OUT("K1_Auf"), fig="a05_tor_halt"),
            RUNG("ZU: Start nur aus dem Stillstand", PAR([PC("S2_Zu"), NO("Tor_stand")], NO("K2_Zu")), NC("S1_Auf"), NO("S0_Halt"), NO("B2_Unten_frei"), NO("B3_LS_frei"), NC("K1_Auf"), OUT("K2_Zu"), fig="a05_tor_halt"),
            RUNG("Stillstand für den nächsten Zyklus merken", NC("K1_Auf"), NC("K2_Zu"), OUT("Tor_stand"), fig="a05_tor_halt"),
        ])
    ], tests=T + """
TEST 'Gegenrichtung haelt nur an, zweiter Druck faehrt'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE; p();
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S2_Zu := TRUE; p(); ASSERT_FALSE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
  p(); p(); ASSERT_FALSE(p.K2_Zu);
  p.S2_Zu := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
  p.S2_Zu := TRUE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
END_TEST
"""),
    # 6.1 Taster 130 ms bei 20 ms Zyklus
    PROJECT("a06_zyklen", [
        PROGRAM("main", [
            V("S1", loc="%IX0.0"), V("Impuls_steigend"),
        ], [
            RUNG("P-Kontakt", PC("S1"), OUT("Impuls_steigend")),
        ])
    ], tests=T + """
TEST 'Sieben Zyklen Pegel, ein Zyklus Impuls'
VAR i : INT; n_pegel : INT; n_impuls : INT; END_VAR
  FOR i := 1 TO 7 DO
    p.S1 := TRUE; p();
    n_pegel := n_pegel + 1;
    IF p.Impuls_steigend THEN n_impuls := n_impuls + 1; END_IF;
  END_FOR;
  p.S1 := FALSE; p();
  ASSERT_EQ(n_pegel, 7); ASSERT_EQ(n_impuls, 1);
END_TEST
"""),
    # 6.3 fallende Flanke zählt jede Flasche einmal
    PROJECT("a06_fallend", [
        PROGRAM("main", [
            V("B1_Flasche", loc="%IX0.0"), V("Flasche_raus"), V("Zaehler", "CTU"), V("Stueck", "INT"),
        ], [
            RUNG("Flasche verlässt die Füllposition", NCF("B1_Flasche"), OUT("Flasche_raus"), fig="a06_fallend"),
            RUNG("zählen", NO("Flasche_raus"), BLK("CTU", "Zaehler", R="FALSE", PV="1000", CV="Stueck"), fig="a06_fallend"),
        ])
    ], tests=T + """
TEST 'Eine Flasche, die lange steht, zaehlt einmal – beim Verlassen'
VAR i : INT; END_VAR
  p.B1_Flasche := TRUE;
  FOR i := 1 TO 200 DO p(); END_FOR;
  ASSERT_EQ(p.Stueck, 0);
  p.B1_Flasche := FALSE; p(); p();
  ASSERT_EQ(p.Stueck, 1);
END_TEST
"""),
    # 7.1 Zeitdiagramm TON, TOF, TP bei PT = 2 s
    PROJECT("a07_zeitdiagramm", [
        PROGRAM("main", [
            V("IN_Signal", loc="%IX0.0"),
            V("Q_TON", loc="%QX0.0"), V("Q_TOF", loc="%QX0.1"), V("Q_TP", loc="%QX0.2"),
            V("T1", "TON"), V("T2", "TOF"), V("T3", "TP"),
        ], [
            RUNG("TON", NO("IN_Signal"), BLK("TON", "T1", PT="T#2s"), OUT("Q_TON")),
            RUNG("TOF", NO("IN_Signal"), BLK("TOF", "T2", PT="T#2s"), OUT("Q_TOF")),
            RUNG("TP", NO("IN_Signal"), BLK("TP", "T3", PT="T#2s"), OUT("Q_TP")),
        ])
    ], tests=T + """
TEST 'Zeitdiagramm in Schritten von 100 ms'
""" + "".join(
    f"  p.IN_Signal := {'TRUE' if (10<=t<20 or 30<=t<70 or 80<=t<85) else 'FALSE'}; p();"
    f" ASSERT_EQ(p.Q_TON, {'TRUE' if 50<=t<70 else 'FALSE'});"
    f" ASSERT_EQ(p.Q_TOF, {'TRUE' if 10<=t<105 else 'FALSE'});"
    f" ASSERT_EQ(p.Q_TP, {'TRUE' if (10<=t<30 or 80<=t<100) else 'FALSE'});"
    f" ADVANCE_TIME(100000000);\n" for t in range(121)) + """END_TEST
"""),
    # 7.2 Treppenhaus: festgehaltener Taster verlängert nicht
    PROJECT("a07_treppenhaus", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0"), V("H1_Licht", loc="%QX0.0"), V("Nachlauf", "TOF"),
        ], [
            RUNG("Nur die Flanke startet den Nachlauf", PC("S1_Taster"), BLK("TOF", "Nachlauf", PT="T#2m"), OUT("H1_Licht"), fig="a07_treppenhaus"),
        ])
    ], tests=T + """
TEST 'Festgehaltener Taster: nach 2 min aus'
  p.S1_Taster := TRUE; p(); ADVANCE_TIME(20000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(118980000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(1100000000); p(); ASSERT_FALSE(p.H1_Licht);
  ADVANCE_TIME(60000000000); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
TEST 'Erneutes Druecken startet neu'
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(20000000000); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
"""),
    # 7.3 Anlaufwarnung
    PROJECT("a07_anlaufwarnung", [
        PROGRAM("main", [
            V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1", doc="Öffner"),
            V("K1_Band", loc="%QX0.0"), V("H4_Hupe", loc="%QX0.1"),
            V("Start_angefordert"), V("T_Warn", "TON"), V("Warnzeit_um"),
        ], [
            RUNG("Startanforderung speichern", PAR(NO("S1_Start"), NO("Start_angefordert")), NO("S0_Stopp"), OUT("Start_angefordert"), fig="a07_anlauf"),
            RUNG("Warnzeit", NO("Start_angefordert"), BLK("TON", "T_Warn", PT="T#3s"), OUT("Warnzeit_um"), fig="a07_anlauf"),
            RUNG("Hupe während der Warnzeit", NO("Start_angefordert"), NC("Warnzeit_um"), OUT("H4_Hupe"), fig="a07_anlauf"),
            RUNG("Band nach der Warnzeit", NO("Warnzeit_um"), OUT("K1_Band"), fig="a07_anlauf"),
        ])
    ], tests=T + """
TEST 'Erst 3 s Hupe, dann Band'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.H4_Hupe); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME(2900000000); p(); ASSERT_TRUE(p.H4_Hupe); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME(100000000); p(); ASSERT_FALSE(p.H4_Hupe); ASSERT_TRUE(p.K1_Band);
  p.S0_Stopp := FALSE; p(); p(); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.H4_Hupe);
END_TEST
"""),
    # 7.4 Blinker 200 ms an, 800 ms aus
    PROJECT("a07_blinker", [
        PROGRAM("main", [
            V("H2_Stoerung", loc="%QX0.0"), V("S1", loc="%IX0.0"),
            V("Takt"), V("Pause_um"), V("T_Hell", "TON"), V("T_Dunkel", "TON"),
        ], [
            RUNG("Hellphase: 200 ms", NC("Pause_um"), BLK("TON", "T_Hell", PT="T#200ms"), OUT("Takt"), fig="a07_blinker"),
            RUNG("Dunkelphase: 800 ms", NO("Takt"), BLK("TON", "T_Dunkel", PT="T#800ms"), OUT("Pause_um"), fig="a07_blinker"),
            RUNG("Leuchte", NO("S1"), NC("Takt"), OUT("H2_Stoerung"), fig="a07_blinker"),
        ])
    ], tests=T + """
TEST '10 s bei 20 ms Zyklus: zehn Perioden, Leuchte rund 20 % an'
VAR an : INT; ein_flanken : INT; alt : BOOL; END_VAR
  p.S1 := TRUE;
""" + "  p(); ADVANCE_TIME(20000000); IF p.H2_Stoerung THEN an := an + 1; END_IF; IF p.H2_Stoerung AND NOT alt THEN ein_flanken := ein_flanken + 1; END_IF; alt := p.H2_Stoerung;\n" * 500 + """  ASSERT_TRUE(ein_flanken >= 9 AND ein_flanken <= 10);
  ASSERT_TRUE(an >= 95 AND an <= 115);
END_TEST
"""),
    # 8.1 Kastenwechsel
    PROJECT("a08_kastenwechsel", [
        PROGRAM("main", [
            V("S1_Start", loc="%IX0.2"), V("S0_Stopp", loc="%IX0.3", doc="Öffner"),
            V("B1_Flasche", loc="%IX0.0"), V("S3_Neue_Charge", loc="%IX0.1"),
            V("K1_Band", loc="%QX0.1"), V("H3_Charge_voll", loc="%QX0.0"),
            V("Betrieb"), V("Flaschen", "CTU"), V("Stueck", "INT"),
        ], [
            RUNG("Betrieb mit Selbsthaltung", PAR(NO("S1_Start"), NO("Betrieb")), NO("S0_Stopp"), OUT("Betrieb")),
            RUNG("Flaschen zählen", NO("B1_Flasche"), BLK("CTU", "Flaschen", R="S3_Neue_Charge", PV="6", CV="Stueck"), OUT("H3_Charge_voll")),
            RUNG("Band läuft im Betrieb, solange der Kasten nicht voll ist", NO("Betrieb"), NC("H3_Charge_voll"), OUT("K1_Band"), fig="a08_kastenwechsel"),
        ])
    ], tests=T + """
TEST 'Band stoppt bei vollem Kasten und laeuft nach Neue Charge weiter'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.K1_Band);
""" + pulse("B1_Flasche", 6) + """  ASSERT_FALSE(p.K1_Band); ASSERT_TRUE(p.Betrieb);
  p.S3_Neue_Charge := TRUE; p(); p.S3_Neue_Charge := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_EQ(p.Stueck, 0);
END_TEST
"""),
    # 8.3 Parkhaus mit zwei Ebenen
    PROJECT("a08_parkhaus2", [
        PROGRAM("main", [
            V("B1_Ein_unten", loc="%IX0.0"), V("B2_Aus_unten", loc="%IX0.1"),
            V("B3_Ein_oben", loc="%IX0.2"), V("B4_Aus_oben", loc="%IX0.3"),
            V("S9_Korrektur_Null", loc="%IX0.4"),
            V("H1_Unten_besetzt", loc="%QX0.0"), V("H2_Oben_besetzt", loc="%QX0.1"), V("H3_Gesamt_besetzt", loc="%QX0.2"),
            V("Ebene_unten", "CTUD"), V("Ebene_oben", "CTUD"), V("Belegt_unten", "INT"), V("Belegt_oben", "INT"),
        ], [
            RUNG("Ebene unten", NO("B1_Ein_unten"), BLK("CTUD", "Ebene_unten", CD="B2_Aus_unten", R="S9_Korrektur_Null", PV="20", CV="Belegt_unten"), OUT("H1_Unten_besetzt"), fig="a08_parkhaus2"),
            RUNG("Ebene oben", NO("B3_Ein_oben"), BLK("CTUD", "Ebene_oben", CD="B4_Aus_oben", R="S9_Korrektur_Null", PV="20", CV="Belegt_oben"), OUT("H2_Oben_besetzt"), fig="a08_parkhaus2"),
            RUNG("Gesamt besetzt", NO("H1_Unten_besetzt"), NO("H2_Oben_besetzt"), OUT("H3_Gesamt_besetzt"), fig="a08_parkhaus2"),
        ])
    ], tests=T + """
TEST 'Gesamt besetzt nur bei zwei vollen Ebenen'
""" + pulse("B1_Ein_unten", 20) + """  ASSERT_TRUE(p.H1_Unten_besetzt); ASSERT_FALSE(p.H3_Gesamt_besetzt);
""" + pulse("B3_Ein_oben", 20) + """  ASSERT_TRUE(p.H3_Gesamt_besetzt);
""" + pulse("B4_Aus_oben", 1) + """  ASSERT_FALSE(p.H3_Gesamt_besetzt); ASSERT_EQ(p.Belegt_oben, 19);
END_TEST
"""),
    # 8.4 CTU mit PV = 0
    PROJECT("a08_pv_null", [
        PROGRAM("main", [
            V("B1", loc="%IX0.0"), V("Q", loc="%QX0.0"), V("Z", "CTU"), V("Stand", "INT"),
        ], [
            RUNG("PV = 0", NO("B1"), BLK("CTU", "Z", R="FALSE", PV="0", CV="Stand"), OUT("Q")),
        ])
    ], tests=T + """
TEST 'Q sofort TRUE, CV bleibt 0'
  p(); ASSERT_TRUE(p.Q); ASSERT_EQ(p.Stand, 0);
""" + pulse("B1", 3) + """  ASSERT_TRUE(p.Q); ASSERT_EQ(p.Stand, 0);
END_TEST
"""),
    # 9.1 / 8.2 Vorwarnung Deckelmagazin
    PROJECT("a09_vorwarnung", [
        PROGRAM("main", [
            V("B4_Deckel_entnommen", loc="%IX0.0"), V("S4_Magazin_gefuellt", loc="%IX0.1"),
            V("H4_Magazin_leer", loc="%QX0.0"), V("H5_Deckel_nachfuellen", loc="%QX0.1"),
            V("Deckel", "CTD"), V("Deckel_Rest", "INT"),
        ], [
            RUNG("Deckelvorrat herunterzählen", NO("B4_Deckel_entnommen"), BLK("CTD", "Deckel", LD="S4_Magazin_gefuellt", PV="50", CV="Deckel_Rest"), OUT("H4_Magazin_leer")),
            RUNG("Vorwarnung unter 10 Deckeln", BLK("LT", IN1="Deckel_Rest", IN2="10", OUT="H5_Deckel_nachfuellen"), fig="a09_vorwarnung"),
        ])
    ], tests=T + """
TEST 'Vorwarnung ab 9 Deckeln'
  p.S4_Magazin_gefuellt := TRUE; p(); p.S4_Magazin_gefuellt := FALSE; p();
  ASSERT_FALSE(p.H5_Deckel_nachfuellen);
""" + pulse("B4_Deckel_entnommen", 40) + """  ASSERT_EQ(p.Deckel_Rest, 10); ASSERT_FALSE(p.H5_Deckel_nachfuellen);
""" + pulse("B4_Deckel_entnommen", 1) + """  ASSERT_TRUE(p.H5_Deckel_nachfuellen); ASSERT_FALSE(p.H4_Magazin_leer);
END_TEST
"""),
    # 9.2 Temperatur -50 ... +150 °C
    PROJECT("a09_temperatur", [
        PROGRAM("main", [
            V("TT1_Roh", "UINT", loc="%IW0"),
            V("Roh_REAL", "REAL"), V("Ohne_Offset", "REAL"), V("Anteil", "REAL"), V("Ohne_Anfang", "REAL"),
            V("Temperatur", "REAL"),
            V("Roh_4mA", "REAL", init="13107.0", flag="constant"), V("Spanne", "REAL", init="52428.0", flag="constant"),
            V("Bereich", "REAL", init="200.0", flag="constant", doc="150 - (-50)"),
            V("Anfang", "REAL", init="-50.0", flag="constant"),
        ], [
            RUNG("Rohwert in REAL, 4-mA-Offset abziehen", BLK("TO_REAL", IN="TT1_Roh", OUT="Roh_REAL"), BLK("SUB", IN1="Roh_REAL", IN2="Roh_4mA", OUT="Ohne_Offset"), fig="a09_temperatur"),
            RUNG("Auf 200 K skalieren", BLK("DIV", IN1="Ohne_Offset", IN2="Spanne", OUT="Anteil"), BLK("MUL", IN1="Anteil", IN2="Bereich", OUT="Ohne_Anfang"), fig="a09_temperatur"),
            RUNG("Messbereichsanfang addieren", BLK("ADD", IN1="Ohne_Anfang", IN2="Anfang", OUT="Temperatur"), fig="a09_temperatur"),
        ])
    ], tests=T + """
TEST '4 mA = -50, 12 mA = +50, 20 mA = +150'
  p.TT1_Roh := 13107; p(); ASSERT_NEAR(p.Temperatur, -50.0, 0.01);
  p.TT1_Roh := 39321; p(); ASSERT_NEAR(p.Temperatur, 50.0, 0.01);
  p.TT1_Roh := 65535; p(); ASSERT_NEAR(p.Temperatur, 150.0, 0.01);
END_TEST
"""),
    # 9.3 Prozentwert falsch und richtig
    PROJECT("a09_prozent", [
        PROGRAM("main", [
            V("Roh", "UINT", loc="%IW0"), V("Roh_INT", "INT"), V("Zwischen", "INT"), V("Prozent_falsch", "INT"),
            V("Roh_REAL", "REAL"), V("Anteil", "REAL"), V("Prozent", "REAL"),
            V("Zwischen2", "INT"), V("Prozent_falsch2", "INT"),
        ], [
            RUNG("Falsch: ganzzahlig", BLK("TO_INT", IN="Roh", OUT="Roh_INT"), BLK("DIV", IN1="Roh_INT", IN2="65535", OUT="Zwischen"), BLK("MUL", IN1="Zwischen", IN2="100", OUT="Prozent_falsch")),
            RUNG("Auch falsch: Teiler passt, aber ganzzahlig", BLK("DIV", IN1="Roh_INT", IN2="32767", OUT="Zwischen2"), BLK("MUL", IN1="Zwischen2", IN2="100", OUT="Prozent_falsch2")),
            RUNG("Richtig: in REAL rechnen", BLK("TO_REAL", IN="Roh", OUT="Roh_REAL"), BLK("DIV", IN1="Roh_REAL", IN2="65535.0", OUT="Anteil"), BLK("MUL", IN1="Anteil", IN2="100.0", OUT="Prozent"), fig="a09_prozent"),
        ])
    ], tests=T + """
TEST '65535 wird als INT zu -1; ganzzahlige Division ergibt 0; TO_INT wird negativ'
  p.Roh := 30000; p();
  ASSERT_EQ(p.Zwischen, -30000); ASSERT_EQ(p.Prozent_falsch, 14656);
  ASSERT_EQ(p.Zwischen2, 0); ASSERT_EQ(p.Prozent_falsch2, 0);
  ASSERT_NEAR(p.Prozent, 45.78, 0.01);
  p.Roh := 50000; p();
  ASSERT_EQ(p.Roh_INT, -15536); ASSERT_EQ(p.Zwischen2, 0); ASSERT_NEAR(p.Prozent, 76.29, 0.01);
END_TEST
"""),
    # 9.4 Hysterese: breiteres Band = seltener schalten
    PROJECT("a09_hysterese", [
        PROGRAM("main", [
            V("Fuellstand", "INT"), V("Ein_ab", "INT", init="80"), V("Aus_unter", "INT", init="20"),
            V("Ueber_Ein"), V("Unter_Aus"), V("Pumpe", "RS"), V("K1_Pumpe", loc="%QX0.0"),
        ], [
            RUNG("Obere Schwelle", BLK("GE", IN1="Fuellstand", IN2="Ein_ab", OUT="Ueber_Ein")),
            RUNG("Untere Schwelle", BLK("LT", IN1="Fuellstand", IN2="Aus_unter", OUT="Unter_Aus")),
            RUNG("Zweipunkt", NO("Ueber_Ein"), BLK("RS", "Pumpe", R1="Unter_Aus"), OUT("K1_Pumpe")),
        ])
    ], tests=T + """
TEST 'Modellbehaelter: Zufluss +1, Pumpe -2 pro Zyklus'
VAR i : INT; n_schmal : INT; n_breit : INT; alt : BOOL; END_VAR
  p.Fuellstand := 50;
  FOR i := 1 TO 3000 DO
    p();
    IF p.K1_Pumpe <> alt THEN n_schmal := n_schmal + 1; END_IF; alt := p.K1_Pumpe;
    IF p.K1_Pumpe THEN p.Fuellstand := p.Fuellstand - 1; ELSE p.Fuellstand := p.Fuellstand + 1; END_IF;
  END_FOR;
  p.Ein_ab := 90; p.Aus_unter := 10;
  FOR i := 1 TO 3000 DO
    p();
    IF p.K1_Pumpe <> alt THEN n_breit := n_breit + 1; END_IF; alt := p.K1_Pumpe;
    IF p.K1_Pumpe THEN p.Fuellstand := p.Fuellstand - 1; ELSE p.Fuellstand := p.Fuellstand + 1; END_IF;
  END_FOR;
  ASSERT_TRUE(n_breit < n_schmal);
  ASSERT_TRUE(n_schmal >= 48 AND n_schmal <= 52);
  ASSERT_TRUE(n_breit >= 36 AND n_breit <= 40);
END_TEST
"""),
]
