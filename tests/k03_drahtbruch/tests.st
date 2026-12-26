
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Oeffner im Feld: Schliesserkontakt im Programm'
  p.S1_Ein := TRUE; p.S0_Aus := TRUE; p();
  ASSERT_TRUE(p.H1_Richtig); ASSERT_FALSE(p.H2_Falsch);
  p.S0_Aus := FALSE; p();
  ASSERT_FALSE(p.H1_Richtig); ASSERT_TRUE(p.H2_Falsch);
END_TEST
