from kop import *

T = """
SETUP
VAR
  p : main;
END_VAR
END_SETUP
"""
MS = 1000000

RAMPE = FB("Rampe", [
    V("Ziel", "REAL", cls="input", doc="Sollwert, dem der Ausgang folgt"),
    V("Steigung", "REAL", cls="input", init="10.0", doc="maximale Änderung pro Sekunde"),
    V("Zyklus_s", "REAL", cls="input", init="0.02", doc="Zykluszeit der Task in Sekunden"),
    V("Wert", "REAL", cls="output", doc="begrenzter Sollwert"),
    V("Erreicht", "BOOL", cls="output", doc="Wert = Ziel"),
    V("Schritt", "REAL"), V("Abstand", "REAL"),
], st="""  (* Sollwertrampe: Wert folgt Ziel mit hoechstens Steigung pro Sekunde *)
  Schritt := Steigung * Zyklus_s;
  Abstand := Ziel - Wert;
  IF Abstand > Schritt THEN
    Wert := Wert + Schritt;
  ELSIF Abstand < -Schritt THEN
    Wert := Wert - Schritt;
  ELSE
    Wert := Ziel;
  END_IF;
  Erreicht := (Wert = Ziel);""", doc="Sollwertrampe für Drehzahl oder Temperatur")

KETTE = FB("Mischer", [
    V("Start", cls="input"), V("Stopp_ok", cls="input", doc="Stopp nicht betätigt"),
    V("Leer", cls="input"), V("Mitte", cls="input"), V("Voll", cls="input"),
    V("Ventil_A", cls="output"), V("Ventil_B", cls="output"),
    V("Ruehrer", cls="output"), V("Ablass", cls="output"),
    V("Schritt", "INT", cls="output", doc="aktiver Schritt 0…4"),
    V("Ruehrzeit", "TON"),
], st="""  (* Schrittkette des Mischbehaelters aus Kapitel 11, Schritt als Zahl *)
  Ruehrzeit(IN := (Schritt = 3), PT := T#10s);
  IF Stopp_ok THEN
    CASE Schritt OF
      0: IF Start AND Leer THEN Schritt := 1; END_IF;
      1: IF Mitte THEN Schritt := 2; END_IF;
      2: IF Voll THEN Schritt := 3; END_IF;
      3: IF Ruehrzeit.Q THEN Schritt := 4; END_IF;
      4: IF Leer THEN Schritt := 0; END_IF;
    END_CASE;
  END_IF;
  Ventil_A := (Schritt = 1) AND Stopp_ok;
  Ventil_B := (Schritt = 2) AND Stopp_ok;
  Ruehrer := (Schritt = 3) AND Stopp_ok;
  Ablass := (Schritt = 4) AND Stopp_ok;""", doc="Schrittkette in ST mit CASE")

PROJECTS = [
    PROJECT("k14_umbau", [
        PROGRAM("main", [
            V("S5_Auto", loc="%IX0.0", doc="TRUE = Automatik"),
            V("B2_Hoch", loc="%IX0.1", doc="Niveau hoch"),
            V("S8_Hand_Pumpe", loc="%IX0.2", doc="Tipptaster Pumpe"),
            V("B1_Trocken", loc="%IX0.3", doc="Trockenlaufschutz: TRUE = kein Wasser"),
            V("F2_Pumpe_ok", loc="%IX0.4", doc="Motorschutz Pumpe, TRUE = in Ordnung"),
            V("K1_Pumpe_alt", loc="%QX0.0"), V("K1_Pumpe", loc="%QX0.1"),
            V("Pumpe_Anforderung", doc="Automatik oder Hand wollen die Pumpe"),
            V("Pumpe_Freigabe", doc="Pumpe darf laufen"),
        ], [
            RUNG("Vorher: alles in einem Netzwerk",
                 PAR([NO("S5_Auto"), NO("B2_Hoch"), NC("B1_Trocken"), NO("F2_Pumpe_ok")],
                     [NC("S5_Auto"), NO("S8_Hand_Pumpe"), NC("B1_Trocken"), NO("F2_Pumpe_ok")]),
                 OUT("K1_Pumpe_alt"), fig="k14_vorher"),
            RUNG("Anforderung: Automatik bei hohem Niveau oder Tippen in Hand",
                 PAR([NO("S5_Auto"), NO("B2_Hoch")], [NC("S5_Auto"), NO("S8_Hand_Pumpe")]), OUT("Pumpe_Anforderung"), fig="k14_nachher"),
            RUNG("Freigabe: Wasser vorhanden, Motorschutz in Ordnung",
                 NC("B1_Trocken"), NO("F2_Pumpe_ok"), OUT("Pumpe_Freigabe"), fig="k14_nachher"),
            RUNG("Pumpe", NO("Pumpe_Anforderung"), NO("Pumpe_Freigabe"), OUT("K1_Pumpe"), fig="k14_nachher"),
        ])
    ], tests=T + """
TEST 'Umbau aendert nichts: alle 32 Eingangskombinationen'
VAR i : INT; END_VAR
  FOR i := 0 TO 31 DO
    p.S5_Auto := (i MOD 2) = 1;
    p.B2_Hoch := ((i / 2) MOD 2) = 1;
    p.S8_Hand_Pumpe := ((i / 4) MOD 2) = 1;
    p.B1_Trocken := ((i / 8) MOD 2) = 1;
    p.F2_Pumpe_ok := ((i / 16) MOD 2) = 1;
    p();
    ASSERT_TRUE(p.K1_Pumpe = p.K1_Pumpe_alt);
  END_FOR;
END_TEST
TEST 'Stichprobe: Automatik mit Wasser und hohem Niveau'
  p.S5_Auto := TRUE; p.B2_Hoch := TRUE; p.F2_Pumpe_ok := TRUE; p();
  ASSERT_TRUE(p.K1_Pumpe);
  p.B1_Trocken := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
"""),
    PROJECT("k14_doppelt", [
        PROGRAM("main", [
            V("S5_Auto", loc="%IX0.0", doc="TRUE = Automatik"),
            V("S7_Lampentest", loc="%IX0.1"),
            V("H1_Auto", loc="%QX0.0", doc="falsch: zweimal geschrieben"),
            V("H1_Auto_richtig", loc="%QX0.1"),
        ], [
            RUNG("Leuchte Automatik", NO("S5_Auto"), OUT("H1_Auto"), fig="k14_doppelt"),
            RUNG("Lampentest – überschreibt Netzwerk 1!", NO("S7_Lampentest"), OUT("H1_Auto"), fig="k14_doppelt"),
            RUNG("Richtig: eine Spule, beide Bedingungen parallel", PAR(NO("S5_Auto"), NO("S7_Lampentest")), OUT("H1_Auto_richtig"), fig="k14_doppelt_richtig"),
        ])
    ], tests=T + """
TEST 'Doppelte Spule: das letzte Netzwerk gewinnt'
  p.S5_Auto := TRUE; p.S7_Lampentest := FALSE; p();
  ASSERT_FALSE(p.H1_Auto);
  ASSERT_TRUE(p.H1_Auto_richtig);
  p.S5_Auto := FALSE; p.S7_Lampentest := TRUE; p();
  ASSERT_TRUE(p.H1_Auto); ASSERT_TRUE(p.H1_Auto_richtig);
END_TEST
"""),
    PROJECT("k14_rampe", [
        RAMPE,
        PROGRAM("main", [
            V("S1_Ein", loc="%IX0.0", doc="Antrieb ein"),
            V("Drehzahl_Soll", "REAL", init="1500.0", doc="Enddrehzahl in 1/min"),
            V("Drehzahl_Ziel", "REAL"), V("Drehzahl_Rampe", "REAL", doc="an den Umrichter"),
            V("R1", "Rampe"), V("Hochgelaufen"),
        ], [
            RUNG("Ziel: Solldrehzahl, solange ein", NO("S1_Ein"), BLK("MOVE", IN="Drehzahl_Soll", OUT="Drehzahl_Ziel"), fig="k14_rampe_aufruf"),
            RUNG("Ziel: null, solange aus", NC("S1_Ein"), BLK("MOVE", IN="0.0", OUT="Drehzahl_Ziel"), fig="k14_rampe_aufruf"),
            RUNG("Rampe: 500 1/min pro Sekunde", BLK("Rampe", "R1", Ziel="Drehzahl_Ziel", Steigung="500.0", Zyklus_s="0.02", Wert="Drehzahl_Rampe", Erreicht="Hochgelaufen"), fig="k14_rampe_aufruf"),
        ])
    ], tests=T + f"""
TEST 'Rampe: 1500 1/min in 3 s, zurueck auf 0'
VAR i : INT; END_VAR
  p.S1_Ein := TRUE;
  FOR i := 1 TO 75 DO p(); END_FOR;
  ASSERT_NEAR(p.Drehzahl_Rampe, 750.0, 0.5); ASSERT_FALSE(p.Hochgelaufen);
  FOR i := 1 TO 75 DO p(); END_FOR;
  ASSERT_NEAR(p.Drehzahl_Rampe, 1500.0, 0.5);
  p(); ASSERT_TRUE(p.Hochgelaufen);
  p.S1_Ein := FALSE;
  FOR i := 1 TO 150 DO p(); END_FOR;
  p(); ASSERT_NEAR(p.Drehzahl_Rampe, 0.0, 0.5);
END_TEST
"""),
    PROJECT("k14_kette_st", [
        KETTE,
        PROGRAM("main", [
            V("S1_Start", loc="%IX0.0"), V("S0_Stopp", loc="%IX0.1", doc="Öffner"),
            V("B1_Leer", loc="%IX0.5"), V("B2_Mitte", loc="%IX0.6"), V("B3_Voll", loc="%IX0.7"),
            V("Y1_Ventil_A", loc="%QX0.0"), V("Y2_Ventil_B", loc="%QX0.1"),
            V("M1_Ruehrer", loc="%QX0.2"), V("Y3_Ablass", loc="%QX0.3"),
            V("Kette", "Mischer"), V("Schritt", "INT"),
        ], [
            RUNG("Schrittkette als Baustein in ST", NO("S1_Start"),
                 BLK("Mischer", "Kette", Stopp_ok="S0_Stopp", Leer="B1_Leer", Mitte="B2_Mitte", Voll="B3_Voll",
                     Ventil_B="Y2_Ventil_B", Ruehrer="M1_Ruehrer", Ablass="Y3_Ablass", Schritt="Schritt"),
                 OUT("Y1_Ventil_A"), fig="k14_kette_aufruf"),
        ])
    ], tests=T + f"""
TEST 'ST-Kette: ein Durchlauf wie in Kapitel 11'
  p.S0_Stopp := TRUE; p.B1_Leer := TRUE; p();
  ASSERT_EQ(p.Schritt, 0);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_EQ(p.Schritt, 1); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B1_Leer := FALSE; p.B2_Mitte := TRUE; p(); ASSERT_EQ(p.Schritt, 2); ASSERT_TRUE(p.Y2_Ventil_B); ASSERT_FALSE(p.Y1_Ventil_A);
  p.B3_Voll := TRUE; p(); ASSERT_EQ(p.Schritt, 3); ASSERT_TRUE(p.M1_Ruehrer);
  p(); ADVANCE_TIME({10000*MS}); p(); p(); ASSERT_EQ(p.Schritt, 4); ASSERT_TRUE(p.Y3_Ablass);
  p.S0_Stopp := FALSE; p(); ASSERT_FALSE(p.Y3_Ablass); ASSERT_EQ(p.Schritt, 4);
  p.S0_Stopp := TRUE; p.B3_Voll := FALSE; p.B2_Mitte := FALSE; p.B1_Leer := TRUE; p();
  ASSERT_EQ(p.Schritt, 0); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
TEST 'ST-Kette: pro Zyklus hoechstens ein Schritt'
  p.S0_Stopp := TRUE; p.B1_Leer := TRUE; p.B2_Mitte := TRUE; p.B3_Voll := TRUE; p.S1_Start := TRUE;
  p(); ASSERT_EQ(p.Schritt, 1);
  p(); ASSERT_EQ(p.Schritt, 2);
  p(); ASSERT_EQ(p.Schritt, 3);
END_TEST
"""),
]
