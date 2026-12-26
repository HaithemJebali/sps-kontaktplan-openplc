
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Band stoppt bei vollem Kasten und laeuft nach Neue Charge weiter'
  p.S0_Stopp := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.K1_Band);
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ASSERT_FALSE(p.K1_Band); ASSERT_TRUE(p.Betrieb);
  p.S3_Neue_Charge := TRUE; p(); p.S3_Neue_Charge := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_EQ(p.Stueck, 0);
END_TEST
