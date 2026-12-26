
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Licht geht nach Leuchtdauer aus, Tastendruck verlaengert'
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); p.S1_Taster := FALSE; p();
  ADVANCE_TIME(100000000000); p(); ASSERT_TRUE(p.H1_Licht);
  ADVANCE_TIME(20000000000); p(); ASSERT_FALSE(p.H1_Licht);
END_TEST
