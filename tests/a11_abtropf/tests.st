
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Nach dem Entleeren 3 s nachlaufen'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  p.B1_Leer := FALSE; p.B2_Mitte := TRUE; p(); p.B3_Voll := TRUE; p();
  ASSERT_TRUE(p.X3);
  p(); ADVANCE_TIME(10000000000); p(); p(); ASSERT_TRUE(p.X4);
  p.B3_Voll := FALSE; p.B2_Mitte := FALSE; p.B1_Leer := TRUE; p();
  ASSERT_TRUE(p.X5); ASSERT_TRUE(p.Y3_Ablass); ASSERT_FALSE(p.X0);
  ADVANCE_TIME(2900000000); p(); ASSERT_TRUE(p.X5);
  ADVANCE_TIME(100000000); p(); p(); ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Y3_Ablass);
END_TEST
