
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Setzen und Ruecksetzen'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p(); p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
  p.S0_Aus := FALSE; p(); ASSERT_FALSE(p.K1_Motor); ASSERT_FALSE(p.K2_Motor);
END_TEST
TEST 'Die Reihenfolge entscheidet den Vorrang'
  p.S1_Ein := TRUE; p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.K1_Motor); ASSERT_TRUE(p.K2_Motor);
END_TEST
