
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Rampe: 1500 1/min in 3 s, zurueck auf 0'
VAR i : INT; END_VAR
  p.S1_Ein := TRUE;
  FOR i := 1 TO 75 DO p(); END_FOR;
  ASSERT_NEAR(p.Drehzahl_Rampe, 750.0, 0.5); ASSERT_FALSE(p.Hochgelaufen);
  FOR i := 1 TO 75 DO p(); END_FOR;
  ASSERT_NEAR(p.Drehzahl_Rampe, 1500.0, 0.5);
  p(); ASSERT_TRUE(p.Hochgelaufen);
  p.S1_Ein := FALSE;
  FOR i := 1 TO 150 DO p(); END_FOR;
  p(); ASSERT_NEAR(p.Drehzahl_Rampe, 0.0, 0.5);
END_TEST
