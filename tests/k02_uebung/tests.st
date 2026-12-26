
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'H2 ist das Gegenteil von H1'
  p(); ASSERT_FALSE(p.H1_Lampe); ASSERT_TRUE(p.H2_Bereit);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Lampe); ASSERT_FALSE(p.H2_Bereit);
END_TEST
