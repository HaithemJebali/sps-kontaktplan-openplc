
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Band 20 s ohne Flasche: Meldung 4'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.Q1_Band := TRUE; p();
  ADVANCE_TIME(19900000000); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  ADVANCE_TIME(100000000); p(); p();
  ASSERT_TRUE(p.Aktiv_Laufzeit); ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_EQ(p.Erstwert, 4);
END_TEST
TEST 'Flasche kommt rechtzeitig: keine Meldung'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.Q1_Band := TRUE; p();
  ADVANCE_TIME(15000000000); p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ADVANCE_TIME(15000000000); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
