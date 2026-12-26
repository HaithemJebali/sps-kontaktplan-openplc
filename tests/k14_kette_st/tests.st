
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'ST-Kette: ein Durchlauf wie in Kapitel 11'
  p.S0_Stopp := TRUE; p.B1_Leer := TRUE; p();
  ASSERT_EQ(p.Schritt, 0);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_EQ(p.Schritt, 1); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B1_Leer := FALSE; p.B2_Mitte := TRUE; p(); ASSERT_EQ(p.Schritt, 2); ASSERT_TRUE(p.Y2_Ventil_B); ASSERT_FALSE(p.Y1_Ventil_A);
  p.B3_Voll := TRUE; p(); ASSERT_EQ(p.Schritt, 3); ASSERT_TRUE(p.M1_Ruehrer);
  p(); ADVANCE_TIME(10000000000); p(); p(); ASSERT_EQ(p.Schritt, 4); ASSERT_TRUE(p.Y3_Ablass);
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
