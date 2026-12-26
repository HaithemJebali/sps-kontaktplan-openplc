
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Automatik: ein vollstaendiger Durchlauf'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  ASSERT_TRUE(p.X0); ASSERT_TRUE(p.H1_Grundstellung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ASSERT_TRUE(p.X1); ASSERT_FALSE(p.X0); ASSERT_TRUE(p.Y1_Ventil_A);
  p.B1_Leer := FALSE; p(); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.Y2_Ventil_B);
  p.B3_Voll := TRUE; p(); ASSERT_TRUE(p.X3); ASSERT_TRUE(p.M1_Ruehrer);
  p(); ADVANCE_TIME(9000000000); p(); ASSERT_TRUE(p.X3);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Y3_Ablass); ASSERT_FALSE(p.M1_Ruehrer);
  p.B3_Voll := FALSE; p.B2_Mitte := FALSE; p(); ASSERT_TRUE(p.X4);
  p.B1_Leer := TRUE; p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
TEST 'Immer genau ein Schritt aktiv, auch wenn mehrere Bedingungen erfuellt sind'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p.B2_Mitte := TRUE; p.B3_Voll := TRUE; p();
  p.S1_Start := TRUE; p();
  ASSERT_TRUE(p.X1); ASSERT_FALSE(p.X2); ASSERT_FALSE(p.X0);
  p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.X1);
  p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.X2);
END_TEST
TEST 'Stopp haelt an, Weiterlauf nach Freigabe'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p.B1_Leer := FALSE; p();
  ASSERT_TRUE(p.Y1_Ventil_A);
  p.S0_Stopp := FALSE; p(); ASSERT_FALSE(p.Y1_Ventil_A); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S0_Stopp := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Einzelschritt: jede Transition braucht den Weiter-Taster'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.S6_Einzelschritt := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); ASSERT_TRUE(p.X0);
  p.S7_Weiter := TRUE; p(); ASSERT_TRUE(p.X1);
  p.B2_Mitte := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S7_Weiter := FALSE; p(); p.S7_Weiter := TRUE; p(); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Handbetrieb: Kette in Grundstellung, Ablass tippen'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); ASSERT_TRUE(p.X1);
  p.S5_Auto := FALSE; p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.X1); ASSERT_FALSE(p.Y1_Ventil_A);
  p.S8_Hand_Ablass := TRUE; p(); ASSERT_TRUE(p.Y3_Ablass);
  p.S8_Hand_Ablass := FALSE; p(); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
