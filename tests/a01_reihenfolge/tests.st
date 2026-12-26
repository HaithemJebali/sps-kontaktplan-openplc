
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Reaktion erst im naechsten Zyklus'
  p.S1 := TRUE; p();
  ASSERT_TRUE(p.Freigabe); ASSERT_FALSE(p.H1);
  p(); ASSERT_TRUE(p.H1);
END_TEST
