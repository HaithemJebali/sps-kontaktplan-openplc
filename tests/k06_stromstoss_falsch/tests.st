
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Ohne Flanke wechselt das Licht in jedem Zyklus'
  p.S1_Taster := TRUE;
  p(); ASSERT_TRUE(p.H1_Licht);
  p(); ASSERT_FALSE(p.H1_Licht);
  p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
