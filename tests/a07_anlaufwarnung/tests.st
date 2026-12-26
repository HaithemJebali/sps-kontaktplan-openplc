
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Erst 3 s Hupe, dann Band'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.H4_Hupe); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME(2900000000); p(); ASSERT_TRUE(p.H4_Hupe); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME(100000000); p(); ASSERT_FALSE(p.H4_Hupe); ASSERT_TRUE(p.K1_Band);
  p.S0_Stopp := FALSE; p(); p(); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.H4_Hupe);
END_TEST
