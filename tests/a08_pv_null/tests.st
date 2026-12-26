
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Q sofort TRUE, CV bleibt 0'
  p(); ASSERT_TRUE(p.Q); ASSERT_EQ(p.Stand, 0);
  p.B1 := TRUE; p(); p.B1 := FALSE; p();
  p.B1 := TRUE; p(); p.B1 := FALSE; p();
  p.B1 := TRUE; p(); p.B1 := FALSE; p();
  ASSERT_TRUE(p.Q); ASSERT_EQ(p.Stand, 0);
END_TEST
