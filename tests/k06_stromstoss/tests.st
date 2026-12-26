
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Jeder Druck schaltet um, Halten aendert nichts'
VAR i : INT; END_VAR
  p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
  FOR i := 1 TO 20 DO p(); END_FOR;
  ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := FALSE; p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := FALSE; p(); p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
