from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""

PROJECTS = [
    PROJECT("k02_hallo", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0", doc="Taster (Schließer)"),
            V("H1_Lampe", loc="%QX0.0", doc="Meldeleuchte"),
        ], [
            RUNG("Lampe leuchtet, solange der Taster gedrückt ist", NO("S1_Taster"), OUT("H1_Lampe"), fig="k02_hallo"),
        ])
    ], tests=T + """
TEST 'Lampe folgt dem Taster'
  p(); ASSERT_FALSE(p.H1_Lampe);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Lampe);
  p.S1_Taster := FALSE; p(); ASSERT_FALSE(p.H1_Lampe);
END_TEST
"""),
    # Lösung Übung 2.3: zweite Lampe, die leuchtet, solange der Taster NICHT gedrückt ist
    PROJECT("k02_uebung", [
        PROGRAM("main", [
            V("S1_Taster", loc="%IX0.0"), V("H1_Lampe", loc="%QX0.0"), V("H2_Bereit", loc="%QX0.1"),
        ], [
            RUNG("Lampe H1", NO("S1_Taster"), OUT("H1_Lampe")),
            RUNG("Lampe H2 leuchtet, solange S1 nicht gedrückt ist", NC("S1_Taster"), OUT("H2_Bereit"), fig="k02_loesung"),
        ])
    ], tests=T + """
TEST 'H2 ist das Gegenteil von H1'
  p(); ASSERT_FALSE(p.H1_Lampe); ASSERT_TRUE(p.H2_Bereit);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Lampe); ASSERT_FALSE(p.H2_Bereit);
END_TEST
"""),
]
