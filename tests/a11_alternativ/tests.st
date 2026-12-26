
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Mit Rezept B: von X1 direkt nach X3'
  p.S9_Rezept_B := TRUE;
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B3_Voll := TRUE; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.X2); ASSERT_FALSE(p.X1);
END_TEST
TEST 'Ohne Rezept B: wie bisher'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
