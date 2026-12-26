
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Schritt 1 dauert zu lange: Kette haelt, Quittieren setzt fort'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  ASSERT_TRUE(p.Y1_Ventil_A);
  ADVANCE_TIME(59900000000); p(); ASSERT_FALSE(p.H9_Laufzeit);
  ADVANCE_TIME(100000000); p(); p();
  ASSERT_TRUE(p.H9_Laufzeit); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H9_Laufzeit);
  p(); ASSERT_TRUE(p.X2);
END_TEST
