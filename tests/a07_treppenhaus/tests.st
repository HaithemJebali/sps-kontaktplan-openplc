
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Festgehaltener Taster: nach 2 min aus'
  p.S1_Taster := TRUE; p(); ADVANCE_TIME(20000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(118980000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(1100000000); p(); ASSERT_FALSE(p.H1_Licht);
  ADVANCE_TIME(60000000000); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
TEST 'Erneutes Druecken startet neu'
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(20000000000); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
