from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000

MELDUNG = FB("Meldung", [
    V("Ursache", cls="input", doc="TRUE = Störursache steht an"),
    V("Quittieren", cls="input"),
    V("Takt", cls="input", doc="Blinktakt"),
    V("Anzeige", cls="output", doc="Leuchte: blinkt neu, leuchtet quittiert"),
    V("Aktiv", cls="output", doc="Meldung steht an oder ist unquittiert"),
    V("Neu", cls="output", doc="noch nicht quittiert"),
], [
    RUNG("Neue Meldung bei steigender Flanke der Ursache", PC("Ursache"), SET("Neu"), fig="k12_fb_meldung"),
    RUNG("Quittieren", PC("Quittieren"), RES("Neu"), fig="k12_fb_meldung"),
    RUNG("Meldung aktiv", PAR(NO("Ursache"), NO("Neu")), OUT("Aktiv"), fig="k12_fb_meldung"),
    RUNG("Anzeige: neu blinkt, quittiert leuchtet", PAR([NO("Neu"), NO("Takt")], [NC("Neu"), NO("Ursache")]), OUT("Anzeige"), fig="k12_fb_meldung"),
], doc="Störmeldung mit Neuwert-Blinken und Quittierung")

PROJECTS = [
    PROJECT("k12_meldungen", [
        MELDUNG,
        PROGRAM("main", [
            V("F1_Motorschutz_ok", loc="%IX0.0", doc="Öffner: TRUE = in Ordnung"),
            V("K0_NotHalt_ok", loc="%IX0.1", doc="Rückmeldung Sicherheitsschaltgerät: TRUE = freigegeben"),
            V("B5_Vorrat_ok", loc="%IX0.2", doc="Vorratsbehälter: TRUE = nicht leer"),
            V("S3_Quittieren", loc="%IX0.3"),
            V("H2_Sammelstoerung", loc="%QX0.0"), V("H21_Motorschutz", loc="%QX0.1"),
            V("H22_NotHalt", loc="%QX0.2"), V("H23_Vorrat", loc="%QX0.3"),
            V("Ursache_Motorschutz"), V("Ursache_NotHalt"), V("Ursache_Vorrat"),
            V("M_Motorschutz", "Meldung"), V("M_NotHalt", "Meldung"), V("M_Vorrat", "Meldung"),
            V("Aktiv_Motorschutz"), V("Aktiv_NotHalt"), V("Aktiv_Vorrat"),
            V("Stoerung", doc="Sammelstörung: Anlage muss stehen"),
            V("Erstwert", "INT", doc="Nummer der ersten Störung"), V("Erstwert_gesetzt"),
            V("Takt"), V("Pause_um"), V("T_Hell", "TON"), V("T_Dunkel", "TON"),
        ], [
            RUNG("Blinktakt: Hellphase", NC("Pause_um"), BLK("TON", "T_Hell", PT="T#500ms"), OUT("Takt")),
            RUNG("Blinktakt: Dunkelphase", NO("Takt"), BLK("TON", "T_Dunkel", PT="T#500ms"), OUT("Pause_um")),
            RUNG("Ursache Motorschutz", NC("F1_Motorschutz_ok"), OUT("Ursache_Motorschutz"), fig="k12_ursachen"),
            RUNG("Ursache Not-Halt", NC("K0_NotHalt_ok"), OUT("Ursache_NotHalt"), fig="k12_ursachen"),
            RUNG("Ursache Vorrat leer", NC("B5_Vorrat_ok"), OUT("Ursache_Vorrat"), fig="k12_ursachen"),
            RUNG("Meldung 1: Motorschutz", NO("Ursache_Motorschutz"),
                 BLK("Meldung", "M_Motorschutz", Quittieren="S3_Quittieren", Takt="Takt", Aktiv="Aktiv_Motorschutz"), OUT("H21_Motorschutz"), fig="k12_meldungen"),
            RUNG("Meldung 2: Not-Halt", NO("Ursache_NotHalt"),
                 BLK("Meldung", "M_NotHalt", Quittieren="S3_Quittieren", Takt="Takt", Aktiv="Aktiv_NotHalt"), OUT("H22_NotHalt"), fig="k12_meldungen"),
            RUNG("Meldung 3: Vorrat leer", NO("Ursache_Vorrat"),
                 BLK("Meldung", "M_Vorrat", Quittieren="S3_Quittieren", Takt="Takt", Aktiv="Aktiv_Vorrat"), OUT("H23_Vorrat"), fig="k12_meldungen"),
            RUNG("Sammelstörung", PAR(NO("Aktiv_Motorschutz"), NO("Aktiv_NotHalt"), NO("Aktiv_Vorrat")), PAR(OUT("Stoerung"), OUT("H2_Sammelstoerung")), fig="k12_sammel"),
            RUNG("Erstwert 1", PC("Ursache_Motorschutz"), NC("Erstwert_gesetzt"), BLK("MOVE", IN="1", OUT="Erstwert"), SET("Erstwert_gesetzt"), fig="k12_erstwert"),
            RUNG("Erstwert 2", PC("Ursache_NotHalt"), NC("Erstwert_gesetzt"), BLK("MOVE", IN="2", OUT="Erstwert"), SET("Erstwert_gesetzt"), fig="k12_erstwert"),
            RUNG("Erstwert 3", PC("Ursache_Vorrat"), NC("Erstwert_gesetzt"), BLK("MOVE", IN="3", OUT="Erstwert"), SET("Erstwert_gesetzt"), fig="k12_erstwert"),
            RUNG("Erstwert löschen, wenn alles quittiert", NC("Stoerung"), NO("Erstwert_gesetzt"), BLK("MOVE", IN="0", OUT="Erstwert"), RES("Erstwert_gesetzt"), fig="k12_erstwert"),
        ]),
    ], tests=T + """
TEST 'Neue Meldung blinkt, quittiert leuchtet sie, ohne Ursache erlischt sie'
VAR an : INT; aus : INT; END_VAR
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  ASSERT_FALSE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := FALSE; p();
  ASSERT_TRUE(p.H2_Sammelstoerung);
""" + "".join("  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;\n" for _ in range(20)) + """  ASSERT_GT(an, 5); ASSERT_GT(aus, 5);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_TRUE(p.H21_Motorschutz); ADVANCE_TIME(600000000); p(); ASSERT_TRUE(p.H21_Motorschutz);
  ASSERT_TRUE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_FALSE(p.H21_Motorschutz); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
TEST 'Kurze Stoerung bleibt bis zur Quittierung stehen'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.B5_Vorrat_ok := FALSE; p(); p.B5_Vorrat_ok := TRUE; p();
  ASSERT_TRUE(p.H2_Sammelstoerung);
  p.S3_Quittieren := TRUE; p();
  ASSERT_FALSE(p.H2_Sammelstoerung); ASSERT_FALSE(p.H23_Vorrat);
END_TEST
TEST 'Erstwert merkt sich die erste von mehreren Stoerungen'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.K0_NotHalt_ok := FALSE; p();
  p.F1_Motorschutz_ok := FALSE; p();
  ASSERT_EQ(p.Erstwert, 2);
  p.K0_NotHalt_ok := TRUE; p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_EQ(p.Erstwert, 2);
  p.S3_Quittieren := TRUE; p(); p();
  ASSERT_EQ(p.Erstwert, 0);
END_TEST
TEST 'Klemmender Quittiertaster: neue Stoerung blinkt trotzdem'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE;
  p.S3_Quittieren := TRUE; p(); p();
  p.F1_Motorschutz_ok := FALSE; p(); p();
  ASSERT_TRUE(p.M_Motorschutz.Neu);
END_TEST
"""),
]
