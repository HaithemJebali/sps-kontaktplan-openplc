
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'EIN startet, Motor haelt sich selbst'
  p.S0_Aus := TRUE;
  p.S1_Ein := TRUE; p();
  ASSERT_TRUE(p.K1_Motor);
  p.S1_Ein := FALSE; p();
  ASSERT_TRUE(p.K1_Motor);
END_TEST

TEST 'AUS (Oeffner) unterbricht'
  p.S0_Aus := TRUE; p.S1_Ein := TRUE; p();
  p.S1_Ein := FALSE; p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.K1_Motor);
  p.S0_Aus := TRUE; p();
  ASSERT_FALSE(p.K1_Motor);
END_TEST
