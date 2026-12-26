
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Flasche kommt rechtzeitig'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ADVANCE_TIME(8000000000); p(); ASSERT_TRUE(p.K1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_FALSE(p.K1_Band);
  ADVANCE_TIME(5000000000); p(); p(); ASSERT_FALSE(p.H2_Stoerung);
END_TEST
TEST 'Flasche bleibt aus: Stoerung, Band steht'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE;
  ADVANCE_TIME(10000000000); p(); p();
  ASSERT_TRUE(p.H2_Stoerung); ASSERT_FALSE(p.K1_Band);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H2_Stoerung); ASSERT_FALSE(p.K1_Band);
END_TEST
