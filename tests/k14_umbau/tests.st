
SETUP
VAR
  p : main;
END_VAR
END_SETUP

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
