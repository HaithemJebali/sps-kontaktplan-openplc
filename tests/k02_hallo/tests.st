
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Lampe folgt dem Taster'
  p(); ASSERT_FALSE(p.H1_Lampe);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Lampe);
  p.S1_Taster := FALSE; p(); ASSERT_FALSE(p.H1_Lampe);
END_TEST
